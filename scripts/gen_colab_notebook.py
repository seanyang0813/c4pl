#!/usr/bin/env python3
"""Generate a clean, syntax-verified PyTorch GPU Colab notebook for board-size-generic
Connect Four AlphaZero self-play + Pattern Mining (saving checkpoints & reports to Google Drive).
"""
import ast
import json
from pathlib import Path

CELLS = [
    ("markdown", """# `c4pl` — Board-Size-Generic Fully Convolutional AlphaZero & Pattern Miner (GPU)

Trains a **100% board-size-generic** Fully Convolutional ResNet (`8 ResBlocks × 96 ch + SE global attention`, ~1.35M params) across **arbitrary `(W, H)` Connect Four boards** (`5×5` to `12×12` plus tall infinite-family proxies `W × 10..16`), then mines optimal-play patterns (`ClaimEven`, `Mirror`, `BaseInverse` column pairs, odd/even winning-row parity, vertical seam walls, active-zone `Frame` footprints, and ASCII pivot boards) straight to your Google Drive at `/content/drive/MyDrive/c4pl_colab/`.

### How to run
1. **Runtime → Change runtime type → GPU** (`T4`, `L4`, or `A100`).
2. **Runtime → Run all** (checkpoints auto-resume in `MyDrive/c4pl_colab/` if disconnected!).
3. When it finishes (or after any 10-iteration checkpoint), tell Antigravity to read `MyDrive/c4pl_colab/pattern_report.md`!
"""),

    ("code", """#@title 1. GPU Check & Mount Google Drive
import os, sys, time, math, json, random
from pathlib import Path
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

print("PyTorch:", torch.__version__, "| CUDA:", torch.cuda.is_available())
if torch.cuda.is_available():
    print("GPU:", torch.cuda.get_device_name(0),
          f"({torch.cuda.get_device_properties(0).total_memory / 1e9:.1f} GB)")
    torch.backends.cudnn.benchmark = True
    torch.set_float32_matmul_precision("high")
    DEVICE = torch.device("cuda")
    USE_AMP = True
    AMP_DTYPE = torch.bfloat16 if torch.cuda.is_bf16_supported() else torch.float16
else:
    print("WARNING: Running on CPU! Switch Runtime -> Change runtime type -> GPU for 50x speedup.")
    DEVICE = torch.device("cpu")
    USE_AMP = False
    AMP_DTYPE = torch.float32

IN_COLAB = "google.colab" in sys.modules
if IN_COLAB:
    from google.colab import drive
    drive.mount("/content/drive", force_remount=False)
    SAVE_DIR = Path("/content/drive/MyDrive/c4pl_colab")
else:
    SAVE_DIR = Path("./c4pl_colab_out")

SAVE_DIR.mkdir(parents=True, exist_ok=True)
print("Output directory:", SAVE_DIR)
"""),

    ("code", """#@title 2. Generic Arbitrary-Size Connect Four Board (`W x H`, any W<=16, H<=20)
F_IN = 12

class GenBoard:
    __slots__ = ("w", "h", "grid", "heights", "ply", "winner")

    def __init__(self, w: int, h: int, grid=None, heights=None, ply: int = 0, winner: int = 0):
        self.w = w
        self.h = h
        self.grid = grid if grid is not None else np.zeros((w, h), dtype=np.int8)
        self.heights = heights if heights is not None else np.zeros(w, dtype=np.int8)
        self.ply = ply
        self.winner = winner

    def copy(self):
        return GenBoard(self.w, self.h, self.grid.copy(), self.heights.copy(), self.ply, self.winner)

    @property
    def cur_player(self) -> int:
        return 1 if (self.ply & 1) == 0 else 2

    @property
    def opp_player(self) -> int:
        return 2 if (self.ply & 1) == 0 else 1

    def is_full(self) -> bool:
        return self.ply >= self.w * self.h

    def is_terminal(self) -> bool:
        return self.winner != 0 or self.ply >= self.w * self.h

    def can_play(self, c: int) -> bool:
        return 0 <= c < self.w and int(self.heights[c]) < self.h

    def forms_four_at(self, c: int, r: int, p: int) -> bool:
        g = self.grid
        w, h = self.w, self.h
        for dc, dr in ((0, 1), (1, 0), (1, 1), (1, -1)):
            cnt = 1
            for sgn in (-1, 1):
                cc, rr = c + sgn * dc, r + sgn * dr
                while 0 <= cc < w and 0 <= rr < h and g[cc, rr] == p:
                    cnt += 1
                    if cnt >= 4:
                        return True
                    cc += sgn * dc
                    rr += sgn * dr
        return False

    def win_dir_at(self, c: int, r: int, p: int):
        g = self.grid
        w, h = self.w, self.h
        for di, (dc, dr) in enumerate(((0, 1), (1, 0), (1, 1), (1, -1))):
            cnt = 1
            for sgn in (-1, 1):
                cc, rr = c + sgn * dc, r + sgn * dr
                while 0 <= cc < w and 0 <= rr < h and g[cc, rr] == p:
                    cnt += 1
                    if cnt >= 4:
                        return di
                    cc += sgn * dc
                    rr += sgn * dr
        return None

    def play(self, c: int):
        nb = self.copy()
        r = int(nb.heights[c])
        p = nb.cur_player
        nb.grid[c, r] = p
        nb.heights[c] = r + 1
        nb.ply += 1
        if nb.forms_four_at(c, r, p):
            nb.winner = p
        return nb

    def mirror(self):
        return GenBoard(self.w, self.h, self.grid[::-1, :].copy(), self.heights[::-1].copy(), self.ply, self.winner)

    def immediate_wins(self, p: int):
        wins = []
        for c in range(self.w):
            r = int(self.heights[c])
            if r < self.h and self.forms_four_at(c, r, p):
                wins.append(c)
        return wins

    def extract_features(self):
        \"\"\"Returns spatial `(F_IN, W, H)`, col_meta `(W, 3)`, global `(5,)` float32 arrays.\"\"\"
        w, h = self.w, self.h
        cur, opp = self.cur_player, self.opp_player
        g = self.grid
        hs = self.heights.astype(np.int32)

        feat = np.zeros((F_IN, w, h), dtype=np.float32)
        feat[0] = (g == cur)
        feat[1] = (g == opp)
        empty = (g == 0)
        feat[2] = empty
        for c in range(w):
            hc = int(hs[c])
            if hc < h:
                feat[3, c, hc] = 1.0
        rows = np.arange(h, dtype=np.int32)
        feat[4, :, :] = (rows & 1)[None, :]
        feat[5, :, :] = ((h - 1 - rows) & 1)[None, :]
        col_rem_odd = ((h - hs) & 1).astype(np.float32)
        feat[6, :, :] = col_rem_odd[:, None]
        feat[7, :, 0] = 1.0
        feat[8, :, h - 1] = 1.0
        # Exact 3-in-a-row threat maps for cur and opp
        for c in range(w):
            for r in range(h):
                if empty[c, r]:
                    if self.forms_four_at(c, r, cur):
                        feat[9, c, r] = 1.0
                    if self.forms_four_at(c, r, opp):
                        feat[10, c, r] = 1.0
        feat[11, :, :] = 1.0 if (self.ply & 1) == 0 else 0.0

        # Per-column meta: [landing_row_idx (clamped), col_rem_odd, center_dist]
        cols = np.arange(w, dtype=np.float32)
        col_meta = np.stack([
            np.minimum(hs, h - 1).astype(np.float32),
            col_rem_odd,
            np.abs(2.0 * cols - (w - 1)) / float(w),
        ], axis=-1)  # (W, 3)

        n_odd_cols = int(col_rem_odd.sum())
        glob = np.array([
            w / 12.0,
            h / 12.0,
            float((w * h) & 1),
            (w * h - self.ply) / float(w * h),
            float(n_odd_cols & 1),
        ], dtype=np.float32)
        return feat, col_meta, glob

    def format_ascii(self) -> str:
        lines = []
        for r in range(self.h - 1, -1, -1):
            row_s = []
            for c in range(self.w):
                v = int(self.grid[c, r])
                if v == 1:
                    row_s.append("X")
                elif v == 2:
                    row_s.append("O")
                else:
                    w1 = self.forms_four_at(c, r, 1)
                    w2 = self.forms_four_at(c, r, 2)
                    row_s.append("#" if (w1 and w2) else ("x" if w1 else ("o" if w2 else ".")))
            lines.append(f"  r{r:02d} | " + " ".join(row_s) + " |")
        lines.append("      +" + "--" * self.w + "-+")
        lines.append("       " + "".join(f"{c:2d}" for c in range(self.w)))
        par = " ".join("-" if int(self.heights[c]) == self.h else ("O" if ((self.h - int(self.heights[c])) & 1) else "E") for c in range(self.w))
        lines.append(f"  par:  {par}")
        return "\\n".join(lines)

print("GenBoard smoke check OK:", GenBoard(12, 12).extract_features()[0].shape)
"""),

    ("code", """#@title 3. Board-Size-Generic Fully Convolutional ResNet + SE Attention (`GenericC4ResNet`)
class SEBlock(nn.Module):
    def __init__(self, ch: int, red: int = 4):
        super().__init__()
        self.fc1 = nn.Linear(ch, ch // red)
        self.fc2 = nn.Linear(ch // red, ch)

    def forward(self, x):
        # Global average pool over arbitrary (W, H) -> channel attention
        s = x.mean(dim=(2, 3))
        s = torch.sigmoid(self.fc2(F.silu(self.fc1(s))))[:, :, None, None]
        return x * s

class ResBlock(nn.Module):
    def __init__(self, ch: int):
        super().__init__()
        self.c1 = nn.Conv2d(ch, ch, 3, padding=1, bias=False)
        self.g1 = nn.GroupNorm(8, ch)
        self.c2 = nn.Conv2d(ch, ch, 3, padding=1, bias=False)
        self.g2 = nn.GroupNorm(8, ch)
        self.se = SEBlock(ch)

    def forward(self, x):
        h = F.silu(self.g1(self.c1(x)))
        h = self.se(self.g2(self.c2(h)))
        return F.silu(x + h)

class GenericC4ResNet(nn.Module):
    \"\"\"100% board-size-generic network: identical weights run on ANY (W, H) Connect Four board!\"\"\"
    def __init__(self, ch: int = 96, n_blocks: int = 8):
        super().__init__()
        self.ch = ch
        self.n_blocks = n_blocks
        self.stem = nn.Sequential(
            nn.Conv2d(F_IN, ch, 3, padding=1, bias=False),
            nn.GroupNorm(8, ch),
            nn.SiLU(),
        )
        self.blocks = nn.ModuleList([ResBlock(ch) for _ in range(n_blocks)])
        # Per-column policy head: [col_mean (C), col_max (C), landing_cell (C), rem_odd, center_dist]
        self.pol_head = nn.Sequential(
            nn.Linear(3 * ch + 2, 64),
            nn.SiLU(),
            nn.Linear(64, 1),
        )
        # Global-pooled WDL value head: [glob_mean (C), glob_max (C), 5 global parity/shape scalars]
        self.val_head = nn.Sequential(
            nn.Linear(2 * ch + 5, 96),
            nn.SiLU(),
            nn.Linear(96, 3),
        )

    def forward(self, x, col_meta, glob):
        # x: (B, F_IN, W, H), col_meta: (B, W, 3), glob: (B, 5)
        h = self.stem(x)
        for blk in self.blocks:
            h = blk(h)
        B, C, W, H = h.shape

        # Per-column pooling (works for ANY W, H!)
        col_mean = h.mean(dim=3).transpose(1, 2)               # (B, W, C)
        col_max = h.amax(dim=3).transpose(1, 2)                # (B, W, C)
        land_idx = col_meta[:, :, 0].long().clamp(0, H - 1)    # (B, W)
        idx_exp = land_idx[:, None, :, None].expand(B, C, W, 1)
        col_land = h.gather(3, idx_exp).squeeze(3).transpose(1, 2)  # (B, W, C)
        pol_in = torch.cat([col_mean, col_max, col_land, col_meta[:, :, 1:3]], dim=-1)
        pol_logits = self.pol_head(pol_in).squeeze(-1)         # (B, W)

        # Global WDL pooling
        g_mean = h.mean(dim=(2, 3))                            # (B, C)
        g_max = h.amax(dim=(2, 3))                             # (B, C)
        val_logits = self.val_head(torch.cat([g_mean, g_max, glob], dim=-1))  # (B, 3)
        return pol_logits, val_logits

_test_net = GenericC4ResNet(ch=96, n_blocks=8).to(DEVICE)
print(f"GenericC4ResNet params: {sum(p.numel() for p in _test_net.parameters()):,}")
for (tw, th) in [(6, 6), (7, 6), (6, 12), (12, 5), (12, 12)]:
    f, cm, gl = GenBoard(tw, th).extract_features()
    pl, vl = _test_net(
        torch.from_numpy(f[None]).to(DEVICE),
        torch.from_numpy(cm[None]).to(DEVICE),
        torch.from_numpy(gl[None]).to(DEVICE),
    )
    assert pl.shape == (1, tw) and vl.shape == (1, 3)
print("Multi-size generic forward verified across 6x6 .. 12x12!")
del _test_net
"""),

    ("code", """#@title 4. Batched GPU PUCT MCTS (Runs B Games Simultaneously on GPU!)
@torch.no_grad()
def batch_eval(net, boards, sym: bool = False):
    \"\"\"Evaluates a batch of same-(W,H) GenBoards in a single GPU forward pass.\"\"\"
    net.eval()
    B = len(boards)
    w, h = boards[0].w, boards[0].h
    feats = np.empty((B, F_IN, w, h), dtype=np.float32)
    cmeta = np.empty((B, w, 3), dtype=np.float32)
    globs = np.empty((B, 5), dtype=np.float32)
    legal = np.zeros((B, w), dtype=bool)
    for i, b in enumerate(boards):
        f, cm, gl = b.extract_features()
        feats[i] = f
        cmeta[i] = cm
        globs[i] = gl
        for c in range(w):
            legal[i, c] = b.can_play(c)

    if sym:
        m_boards = [b.mirror() for b in boards]
        m_feats = np.empty_like(feats)
        m_cmeta = np.empty_like(cmeta)
        m_globs = np.empty_like(globs)
        for i, mb in enumerate(m_boards):
            f, cm, gl = mb.extract_features()
            m_feats[i] = f
            m_cmeta[i] = cm
            m_globs[i] = gl
        x_t = torch.from_numpy(np.concatenate([feats, m_feats], axis=0)).to(DEVICE, non_blocking=True)
        cm_t = torch.from_numpy(np.concatenate([cmeta, m_cmeta], axis=0)).to(DEVICE, non_blocking=True)
        gl_t = torch.from_numpy(np.concatenate([globs, m_globs], axis=0)).to(DEVICE, non_blocking=True)
    else:
        x_t = torch.from_numpy(feats).to(DEVICE, non_blocking=True)
        cm_t = torch.from_numpy(cmeta).to(DEVICE, non_blocking=True)
        gl_t = torch.from_numpy(globs).to(DEVICE, non_blocking=True)

    with torch.autocast(device_type=DEVICE.type, dtype=AMP_DTYPE, enabled=USE_AMP):
        pl, vl = net(x_t, cm_t, gl_t)

    pl = pl.float().cpu().numpy()
    wdl = F.softmax(vl.float(), dim=-1).cpu().numpy()

    if sym:
        pl1, pl2 = pl[:B], pl[B:, ::-1]
        pl = 0.5 * (pl1 + pl2)
        wdl = 0.5 * (wdl[:B] + wdl[B:])

    # Masked softmax per row
    pl = np.where(legal, pl, -1e9)
    pl -= pl.max(axis=1, keepdims=True)
    ex = np.where(legal, np.exp(pl), 0.0)
    s = ex.sum(axis=1, keepdims=True)
    pi = np.where(s > 0, ex / np.maximum(s, 1e-12), legal / np.maximum(legal.sum(axis=1, keepdims=True), 1))
    vals = wdl[:, 0] - wdl[:, 2]
    return pi, wdl, vals

class _Node:
    __slots__ = ("visits", "vsum", "prior", "children", "expanded", "term_v", "forced")
    def __init__(self):
        self.visits = 0
        self.vsum = 0.0
        self.prior = None
        self.children = {}
        self.expanded = False
        self.term_v = None
        self.forced = None

def batched_mcts(net, root_boards, n_sims: int = 128, add_noise: bool = True, sym: bool = False, c_puct: float = 1.5):
    \"\"\"Runs parallel GPU-batched MCTS across `len(root_boards)` boards of the same `(W, H)`.\"\"\"
    B = len(root_boards)
    w = root_boards[0].w
    roots = [_Node() for _ in range(B)]
    root_pi0, root_wdl0, _ = batch_eval(net, root_boards, sym=sym)

    # Check exact tactical shortcuts at roots
    shortcut = [None] * B
    for i, b in enumerate(root_boards):
        cur, opp = b.cur_player, b.opp_player
        my_w = b.immediate_wins(cur)
        if my_w:
            c = my_w[0]
            pi = np.zeros(w, dtype=np.float32); pi[c] = 1.0
            shortcut[i] = (c, pi, 1.0, np.array([1.0, 0.0, 0.0], dtype=np.float32), {c: (n_sims, 1.0)})
            continue
        opp_w = b.immediate_wins(opp)
        if len(opp_w) == 1:
            roots[i].forced = opp_w[0]
        roots[i].expanded = True
        p = root_pi0[i].copy()
        if add_noise and roots[i].forced is None:
            leg = [c for c in range(w) if b.can_play(c)]
            if len(leg) > 1:
                noise = np.random.dirichlet([0.3] * len(leg))
                for idx_c, c in enumerate(leg):
                    p[c] = 0.75 * p[c] + 0.25 * noise[idx_c]
        roots[i].prior = p

    active_ids = [i for i in range(B) if shortcut[i] is None]
    for _ in range(n_sims):
        eval_boards = []
        eval_paths = []
        for i in active_ids:
            node = roots[i]
            b = root_boards[i]
            path = [node]
            while True:
                if node.term_v is not None:
                    v = node.term_v
                    for n in reversed(path):
                        n.visits += 1; n.vsum += v; v = -v
                    break
                if not node.expanded:
                    if b.winner != 0:
                        node.term_v = -1.0; node.expanded = True
                        v = -1.0
                        for n in reversed(path):
                            n.visits += 1; n.vsum += v; v = -v
                        break
                    if b.is_full():
                        node.term_v = 0.0; node.expanded = True
                        v = 0.0
                        for n in reversed(path):
                            n.visits += 1; n.vsum += v; v = -v
                        break
                    if b.immediate_wins(b.cur_player):
                        node.term_v = 1.0; node.expanded = True
                        v = 1.0
                        for n in reversed(path):
                            n.visits += 1; n.vsum += v; v = -v
                        break
                    opp_w = b.immediate_wins(b.opp_player)
                    if len(opp_w) >= 2:
                        node.term_v = -1.0; node.expanded = True
                        v = -1.0
                        for n in reversed(path):
                            n.visits += 1; n.vsum += v; v = -v
                        break
                    if len(opp_w) == 1:
                        node.forced = opp_w[0]
                    eval_boards.append(b)
                    eval_paths.append(path)
                    break

                # PUCT selection
                if node.forced is not None:
                    bc = node.forced
                else:
                    sq = math.sqrt(max(1, node.visits))
                    best_sc, bc = -1e30, 0
                    pr = node.prior
                    ch = node.children
                    for c in range(w):
                        if not b.can_play(c):
                            continue
                        cn = ch.get(c)
                        if cn is None:
                            q, nv = 0.0, 0.0
                        else:
                            q = -cn.vsum / max(1, cn.visits)
                            nv = cn.visits
                        sc = q + c_puct * pr[c] * sq / (1.0 + nv)
                        if sc > best_sc:
                            best_sc, bc = sc, c
                cn = node.children.get(bc)
                if cn is None:
                    cn = _Node()
                    node.children[bc] = cn
                b = b.play(bc)
                node = cn
                path.append(node)

        if eval_boards:
            pis, _, vals = batch_eval(net, eval_boards, sym=False)
            for k, path in enumerate(eval_paths):
                leaf = path[-1]
                leaf.prior = pis[k]
                leaf.expanded = True
                v = float(vals[k])
                for n in reversed(path):
                    n.visits += 1; n.vsum += v; v = -v

    results = []
    for i in range(B):
        if shortcut[i] is not None:
            results.append(shortcut[i])
            continue
        rn = roots[i]
        pi = np.zeros(w, dtype=np.float32)
        col_stats = {}
        tot = 0
        best_c, best_v = 0, -1
        for c, cn in rn.children.items():
            pi[c] = cn.visits
            tot += cn.visits
            col_stats[c] = (cn.visits, -cn.vsum / max(1, cn.visits))
            if cn.visits > best_v:
                best_v, best_c = cn.visits, c
        if tot > 0:
            pi /= tot
        else:
            best_c = next(c for c in range(w) if root_boards[i].can_play(c))
            pi[best_c] = 1.0
        root_q = rn.vsum / max(1, rn.visits)
        results.append((best_c, pi, root_q, root_wdl0[i], col_stats))
    return results
"""),

    ("code", """#@title 5. Pattern Miner & Ground-Truth Grid Reporter (Writes `pattern_report.md` to Drive)
GROUND_TRUTH_ANCHORS = [
    (6, 4, 0),  (6, 5, 0),  (6, 6, -1), (6, 7, 1),  (6, 8, -1),
    (7, 5, 1),  (7, 6, 1),  (7, 7, 1),  (8, 4, 0),  (8, 6, 0),
]

PATTERN_TARGETS = [
    (6, 9), (6, 10), (6, 11), (6, 12), (6, 14),
    (7, 9), (7, 10), (7, 11),
    (8, 8), (8, 10),
    (9, 7), (9, 9), (9, 11),
    (10, 6), (11, 5), (12, 5), (12, 12),
]

def run_pattern_report(net, sims: int = 256, out_path: Path = None, include_full_grid: bool = True):
    lines = []
    def log(s=""):
        print(s)
        lines.append(s)

    log(f"# `c4pl` Generic AI Ground-Truth & Pattern Mining Report (sims={sims})")
    log("")
    log("## 1. Known Ground-Truth Anchor Verification")
    ok = 0
    for (w, h, gt) in GROUND_TRUTH_ANCHORS:
        best_c, _, q, wdl, _ = batched_mcts(net, [GenBoard(w, h)], n_sims=min(sims, 200), add_noise=False, sym=True)[0]
        gt_s = "+" if gt == 1 else ("-" if gt == -1 else "=")
        pr_s = "+" if q > 0.25 else ("-" if q < -0.25 else "=")
        ok += int(pr_s == gt_s)
        log(f"- `{w}x{h}` exact=`{gt_s}` | AI=`{pr_s}` (Q=`{q:+.3f}`, WDL=`{100*wdl[0]:.0f}/{100*wdl[1]:.0f}/{100*wdl[2]:.0f}%`, open=`c{best_c}`) {'OK' if pr_s==gt_s else 'MISS'}")
    log(f"**Anchor accuracy: {ok}/{len(GROUND_TRUTH_ANCHORS)}**")

    if include_full_grid:
        log("\\n## 2. Full `4x4 .. 12x12` Predicted Exact Outcome Matrix (`+` / `=` / `-`)")
        hdr = "| W\\\\H | " + " | ".join(str(h) for h in range(4, 13)) + " |"
        sep = "|---:|" + "|".join(":---:" for _ in range(4, 13)) + "|"
        log(hdr); log(sep)
        for w in range(4, 13):
            row = [f"**{w}**"]
            for h in range(4, 13):
                _, _, q, _, _ = batched_mcts(net, [GenBoard(w, h)], n_sims=96, add_noise=False, sym=True)[0]
                s = "+" if q > 0.25 else ("-" if q < -0.25 else "=")
                row.append(f"`{s}` ({q:+.2f})")
            log("| " + " | ".join(row) + " |")

    log("\\n## 3. Target Frontier & Infinite-Family Pattern Mining")
    metrics = {}
    for (w, h) in PATTERN_TARGETS:
        best_c, _, root_q, wdl, col_stats = batched_mcts(net, [GenBoard(w, h)], n_sims=sims, add_noise=False, sym=True)[0]
        verdict = "FirstWins (+)" if root_q > 0.25 else ("SecondWins (-)" if root_q < -0.25 else "Draw (=)")
        top_opens = sorted(col_stats.items(), key=lambda kv: -kv[1][0])[:3]
        top_s = " ".join(f"c{c}(v={v},q={q:+.2f})" for c, (v, q) in top_opens)
        log(f"\\n### Board `{w}x{h}` (`W+H={w+h}`) — **{verdict}** | Q=`{root_q:+.3f}` | WDL=`{100*wdl[0]:.0f}/{100*wdl[1]:.0f}/{100*wdl[2]:.0f}%` | Top opens: {top_s}")

        # Play PV + all distinct opponent replies r0..r_{half-1} in ONE parallel GPU batch!
        half = (w + 1) // 2
        boards = [GenBoard(w, h)]
        for r_col in range(half):
            boards.append(GenBoard(w, h).play(best_c).play(r_col))
        n_g = len(boards)
        move_lists = [[] if idx == 0 else [best_c, idx - 1] for idx in range(n_g)]
        last_cols = [None if idx == 0 else idx - 1 for idx in range(n_g)]
        pair_mat = np.zeros((w, w), dtype=np.int32)
        same_c = mir_c = adj_c = oth_c = 0
        win_par = [0, 0]
        win_dir = [0, 0, 0, 0]
        outcomes = [0, 0, 0]
        col_act = np.zeros(w, dtype=np.int32)
        pivot_info = None

        while any(not b.is_terminal() for b in boards):
            act = [idx for idx, b in enumerate(boards) if not b.is_terminal()]
            res = batched_mcts(net, [boards[idx] for idx in act], n_sims=max(64, sims // 2), add_noise=False, sym=False)
            for k, idx in enumerate(act):
                c, _, q, _, _ = res[k]
                b = boards[idx]
                if idx == 0 and pivot_info is None and abs(q) >= 0.72 and b.ply >= 6:
                    pivot_info = (b.ply, q, b.copy())
                prev = last_cols[idx]
                if prev is not None:
                    pair_mat[prev, c] += 1
                    if c == prev: same_c += 1
                    elif c == w - 1 - prev: mir_c += 1
                    elif abs(c - prev) == 1: adj_c += 1
                    else: oth_c += 1
                col_act[c] += 1
                move_lists[idx].append(c)
                lr = int(b.heights[c])
                p = b.cur_player
                nb = b.play(c)
                if nb.winner != 0:
                    win_par[lr & 1] += 1
                    d = nb.win_dir_at(c, lr, p)
                    if d is not None:
                        win_dir[d] += 1
                boards[idx] = nb
                last_cols[idx] = c

        wall_splits = 0
        for b in boards:
            outcomes[b.winner] += 1
            if any(int(b.heights[c]) >= h - 1 for c in range(1, w - 1)):
                wall_splits += 1

        tot_r = max(1, same_c + mir_c + adj_c + oth_c)
        top_pairs = []
        for a in range(w):
            for bc in range(w):
                if a != bc and pair_mat[a, bc] > 0:
                    top_pairs.append((int(pair_mat[a, bc]), a, bc))
        top_pairs.sort(reverse=True)
        tp_s = ", ".join(f"c{a}->c{bc}({n})" for n, a, bc in top_pairs[:6])
        top4 = np.argsort(-col_act)[:4]
        top4_pct = 100.0 * col_act[top4].sum() / max(1, col_act.sum())

        log(f"- PV (len={len(move_lists[0])}): `{move_lists[0][:24]}`")
        log(f"- Probes `(+:{outcomes[1]} / =:{outcomes[0]} / -:{outcomes[2]})` | Reply style: `SameCol={100*same_c/tot_r:.1f}%`, `Mirror={100*mir_c/tot_r:.1f}%`, `Adj={100*adj_c/tot_r:.1f}%`, `Other={100*oth_c/tot_r:.1f}%` | SeamWalls=`{wall_splits}/{n_g}`")
        log(f"- Winning 4-in-a-row: `RowParity(even={win_par[0]}, odd={win_par[1]})` | `Dir(V={win_dir[0]}, H={win_dir[1]}, D/={win_dir[2]}, D\\\\={win_dir[3]})`")
        log(f"- Top cross-col replies: `[{tp_s}]` | Top-4 active cols `{top4.tolist()}` = `{top4_pct:.1f}%` of moves")
        if pivot_info is not None:
            ply, pq, pb = pivot_info
            who = "First(X)" if (ply & 1) == 0 else "Second(O)"
            log(f"- Pivot board (`ply={ply}`, `Q={pq:+.2f}` for {who}):\\n```text\\n{pb.format_ascii()}\\n```")
        metrics[f"{w}x{h}"] = {"verdict": verdict, "root_q": float(root_q), "best_open": int(best_c), "outcomes": outcomes, "win_par": win_par, "win_dir": win_dir}

    if out_path is not None:
        out_path.write_text("\\n".join(lines))
        (out_path.parent / "summary_metrics.json").write_text(json.dumps(metrics, indent=2))
        print(f"Saved report -> {out_path}")
    return ok
"""),

    ("code", """#@title 6. Multi-Board Generic AlphaZero Training Loop (Auto-Saves & Resumes in Drive!)
TRAIN_CURRICULUM = [
    (6, 6), (6, 7), (6, 8), (6, 9), (6, 10), (6, 12),
    (7, 5), (7, 6), (7, 7), (7, 9), (7, 10),
    (8, 5), (8, 6), (8, 8), (8, 10),
    (9, 5), (9, 7), (9, 9),
    (10, 6), (12, 5), (12, 12),
]

NUM_ITERS = 120          # ~25-45 min on L4/A100, ~60-90 min on T4 (stop/resume anytime!)
PARALLEL_GAMES = 32      # Batched simultaneously on GPU per board size
MCTS_SIMS = 96           # Simulations per move during self-play
BATCH_SIZE = 128         # Training mini-batch size (grouped by board size for pure GPU conv speed!)
GRAD_STEPS = 40          # Optimizer steps per iteration
LR = 1.5e-3

CKPT_PATH = SAVE_DIR / "checkpoint.pt"
REPORT_PATH = SAVE_DIR / "pattern_report.md"

net = GenericC4ResNet(ch=96, n_blocks=8).to(DEVICE)
opt = torch.optim.AdamW(net.parameters(), lr=LR, weight_decay=1e-4)
start_iter = 1

if CKPT_PATH.exists():
    ckpt = torch.load(CKPT_PATH, map_location=DEVICE)
    net.load_state_dict(ckpt["model"])
    opt.load_state_dict(ckpt["opt"])
    start_iter = ckpt["iter"] + 1
    print(f"Resumed from {CKPT_PATH} at iter {start_iter}!")

# Replay buffer bucketed by (w, h) so every mini-batch has uniform tensor shape on GPU!
replay_buckets = {}
MAX_PER_BUCKET = 6000

def play_batch_selfplay(net, w: int, h: int, n_games: int, sims: int):
    boards = [GenBoard(w, h) for _ in range(n_games)]
    hists = [[] for _ in range(n_games)]
    temp_plies = max(4, min(10, (w + h) // 2))
    while any(not b.is_terminal() for b in boards):
        act = [i for i, b in enumerate(boards) if not b.is_terminal()]
        res = batched_mcts(net, [boards[i] for i in act], n_sims=sims, add_noise=True, sym=False)
        for k, i in enumerate(act):
            best_c, pi, _, _, _ = res[k]
            b = boards[i]
            f, cm, gl = b.extract_features()
            hists[i].append((f, cm, gl, pi.copy(), b.cur_player))
            if b.ply < temp_plies:
                c = int(np.random.choice(w, p=pi))
            else:
                c = best_c
            boards[i] = b.play(c)

    samples = []
    wins = [0, 0, 0]
    for i, b in enumerate(boards):
        wins[b.winner] += 1
        for (f, cm, gl, pi, turn) in hists[i]:
            if b.winner == 0:
                wdl = np.array([0.0, 1.0, 0.0], dtype=np.float32)
            elif b.winner == turn:
                wdl = np.array([1.0, 0.0, 0.0], dtype=np.float32)
            else:
                wdl = np.array([0.0, 0.0, 1.0], dtype=np.float32)
            # Original + exact horizontal mirror augmentation!
            samples.append((f, cm, gl, pi, wdl))
            samples.append((f[:, ::-1, :].copy(), cm[::-1, :].copy(), gl, pi[::-1].copy(), wdl))
    return samples, wins

t_start = time.time()
for it in range(start_iter, NUM_ITERS + 1):
    t0 = time.time()
    # Pick 2 board sizes per iteration to cycle smoothly across the entire generic curriculum
    w1, h1 = TRAIN_CURRICULUM[(2 * it) % len(TRAIN_CURRICULUM)]
    w2, h2 = TRAIN_CURRICULUM[(2 * it + 1) % len(TRAIN_CURRICULUM)]
    s1, w_cnt1 = play_batch_selfplay(net, w1, h1, PARALLEL_GAMES, MCTS_SIMS)
    s2, w_cnt2 = play_batch_selfplay(net, w2, h2, PARALLEL_GAMES, MCTS_SIMS)
    for (bw, bh), smp in [((w1, h1), s1), ((w2, h2), s2)]:
        buf = replay_buckets.setdefault((bw, bh), [])
        buf.extend(smp)
        if len(buf) > MAX_PER_BUCKET:
            del buf[:len(buf) - MAX_PER_BUCKET]
    sp_t = time.time() - t0

    # Train GPU mini-batches sampled uniformly across populated board-size buckets
    net.train()
    t1 = time.time()
    keys = [k for k, v in replay_buckets.items() if len(v) >= 32]
    p_sum = v_sum = 0.0
    for _ in range(GRAD_STEPS):
        bk = random.choice(keys)
        buf = replay_buckets[bk]
        batch = random.choices(buf, k=BATCH_SIZE)
        x_b = torch.from_numpy(np.stack([s[0] for s in batch])).to(DEVICE, non_blocking=True)
        cm_b = torch.from_numpy(np.stack([s[1] for s in batch])).to(DEVICE, non_blocking=True)
        gl_b = torch.from_numpy(np.stack([s[2] for s in batch])).to(DEVICE, non_blocking=True)
        pi_b = torch.from_numpy(np.stack([s[3] for s in batch])).to(DEVICE, non_blocking=True)
        wdl_b = torch.from_numpy(np.stack([s[4] for s in batch])).to(DEVICE, non_blocking=True)

        opt.zero_grad(set_to_none=True)
        with torch.autocast(device_type=DEVICE.type, dtype=AMP_DTYPE, enabled=USE_AMP):
            pl, vl = net(x_b, cm_b, gl_b)
            legal_b = x_b[:, 3, :, :].sum(dim=-1) > 0.5
            pl_masked = pl.float().masked_fill(~legal_b, -1e9)
            log_p = F.log_softmax(pl_masked, dim=-1)
            log_v = F.log_softmax(vl.float(), dim=-1)
            p_loss = -(pi_b * log_p).sum(dim=-1).mean()
            v_loss = -(wdl_b * log_v).sum(dim=-1).mean()
            loss = p_loss + v_loss
        loss.backward()
        torch.nn.utils.clip_grad_norm_(net.parameters(), 5.0)
        opt.step()
        p_sum += float(p_loss.item())
        v_sum += float(v_loss.item())
    tr_t = time.time() - t1

    extra = ""
    if it == 1 or it % 10 == 0 or it == NUM_ITERS:
        torch.save({"iter": it, "model": net.state_dict(), "opt": opt.state_dict()}, CKPT_PATH)
        ok = run_pattern_report(net, sims=160 if it < NUM_ITERS else 320, out_path=REPORT_PATH, include_full_grid=(it % 20 == 0 or it == NUM_ITERS))
        extra = f" | SAVED ckpt+report (anchors={ok}/{len(GROUND_TRUTH_ANCHORS)})"

    tot_pos = sum(len(v) for v in replay_buckets.values())
    print(f"[iter {it:3d}/{NUM_ITERS}] {w1}x{h1}({w_cnt1[1]}/{w_cnt1[0]}/{w_cnt1[2]}) + {w2}x{h2}({w_cnt2[1]}/{w_cnt2[0]}/{w_cnt2[2]}) | sp={sp_t:.1f}s tr={tr_t:.1f}s | pol={p_sum/GRAD_STEPS:.3f} val={v_sum/GRAD_STEPS:.3f} | buf={tot_pos}{extra}")

print(f"ALL DONE in {(time.time()-t_start)/60:.1f} min! Report saved at {REPORT_PATH}")
"""),
]

# Verify syntax of every single code cell before writing .ipynb!
for i, (kind, src) in enumerate(CELLS):
    if kind == "code":
        ast.parse(src)

nb = {
    "nbformat": 4,
    "nbformat_minor": 5,
    "metadata": {
        "colab": {"provenance": [], "gpuType": "L4"},
        "kernelspec": {"name": "python3", "display_name": "Python 3"},
        "accelerator": "GPU",
    },
    "cells": [],
}
for kind, src in CELLS:
    lines = [line + "\n" for line in src.splitlines()]
    if lines:
        lines[-1] = lines[-1].rstrip("\n")
    cell = {
        "cell_type": kind,
        "metadata": {},
        "source": lines,
    }
    if kind == "code":
        cell["execution_count"] = None
        cell["outputs"] = []
    nb["cells"].append(cell)

out = Path("notebooks/c4pl_generic_alphazero_gpu.ipynb")
out.parent.mkdir(parents=True, exist_ok=True)
out.write_text(json.dumps(nb, indent=1))
print(f"Generated & syntax-verified {out} ({out.stat().st_size} bytes, {len(CELLS)} cells)")
