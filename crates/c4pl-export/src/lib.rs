//! Hybrid Lean 4 exporter (`C4Expr` -> Lean 4 source files verified by `LeanC4PL.typecheck_sound`).
//! Supports emitting standalone theorems, differential test harnesses, and chunked `DagTree` proofs
//! using `LeanC4PL.checkDagTree_split` so official Lean 4 kernel checking stays fast.

use c4pl_core::syntax::*;
use std::fmt::Write;

pub fn emit_threat_mask(tm: ThreatMask) -> String {
    format!("⟨{}, {}, {}, {}⟩", tm.v, tm.h, tm.u, tm.d)
}

pub fn emit_polarity(k: Polarity) -> &'static str {
    match k {
        Polarity::Nu => ".nu",
        Polarity::Mu => ".mu",
    }
}

pub fn emit_tempo(t: TempoKind) -> &'static str {
    match t {
        TempoKind::Linear { tin: false, tout: false } => ".linear false false",
        TempoKind::Linear { tin: false, tout: true } => ".linear false true",
        TempoKind::Linear { tin: true, tout: false } => ".linear true false",
        TempoKind::Linear { tin: true, tout: true } => ".linear true true",
        TempoKind::Swap => ".swap",
    }
}

pub fn emit_goal(g: &Goal) -> String {
    format!(
        "{{ w := {}, h := {}, mine0 := {}, opp0 := {}, next0 := {}, footprint := {}, threats := {}, tempo := {}, kappa := {} }}",
        g.w,
        g.h,
        g.mine0,
        g.opp0,
        g.next0,
        g.footprint,
        emit_threat_mask(g.threats),
        emit_tempo(g.tempo),
        emit_polarity(g.kappa)
    )
}

pub fn emit_static_tag(tag: StaticTag) -> String {
    match tag {
        StaticTag::TooLate => ".tooLate".to_string(),
        StaticTag::SafePairs(p) => format!(".safePairs {}", p),
        StaticTag::Steady(c) => format!(".steady {}", c),
    }
}

pub fn emit_duel_exit(ex: DuelExit) -> String {
    match ex {
        DuelExit::OnTop => ".onTop".to_string(),
        DuelExit::Pair(c1, c2) => format!(".pair {} {}", c1, c2),
        DuelExit::Switch(c1, c2) => format!(".switch {} {}", c1, c2),
        DuelExit::Win => ".win".to_string(),
    }
}

pub fn emit_duel_branch(br: DuelBranch) -> String {
    match br {
        DuelBranch::WinTop => ".winTop".to_string(),
        DuelBranch::ReplyWin(d) => format!(".replyWin {}", d),
        DuelBranch::Reply(d, j) => format!(".reply {} {}", d, j),
        DuelBranch::Spill(j) => format!(".spill {}", j),
    }
}

pub fn emit_duel_state(st: &DuelState) -> String {
    let exit_s = match st.exit {
        None => "none".to_string(),
        Some(ex) => format!("some ({})", emit_duel_exit(ex)),
    };
    let ho_s = match st.handoff {
        None => "none".to_string(),
        Some((d, None)) => format!("some ({}, none)", d),
        Some((d, Some(j))) => format!("some ({}, some {})", d, j),
    };
    let moves_s: Vec<String> = st
        .moves
        .iter()
        .map(|(c, br)| format!("({}, {})", c, emit_duel_branch(*br)))
        .collect();
    format!(
        "{{ ob := {}, pb := {}, nx := {}, tempo := {}, kappa := {}, exit? := {}, handoff? := {}, moves := [{}] }}",
        st.ob,
        st.pb,
        st.nx,
        emit_tempo(st.tempo),
        emit_polarity(st.kappa),
        exit_s,
        ho_s,
        moves_s.join(", ")
    )
}

pub fn emit_duel_table(t: &DuelTable) -> String {
    let cols_s: Vec<String> = t.cols.iter().map(|c| c.to_string()).collect();
    let states_s: Vec<String> = t.states.iter().map(emit_duel_state).collect();
    format!(
        "{{ cols := [{}], states := #[{}] }}",
        cols_s.join(", "),
        states_s.join(", ")
    )
}

pub fn emit_dag_reply(rep: &DagReply) -> String {
    match rep {
        DagReply::ToTable(d) => format!(".toTable {}", d),
        DagReply::ToMirror(d) => format!(".toMirror {}", d),
        DagReply::ToExpr(d, e) => format!(".toExpr {} ({})", d, emit_expr(e)),
    }
}

pub fn emit_dag_tree(tree: &DagTree) -> String {
    let mut out = String::new();
    emit_dag_tree_into(tree, &mut out);
    out
}

fn emit_dag_tree_into(tree: &DagTree, out: &mut String) {
    match tree {
        DagTree::Entry { mine, opp, next, replies } => {
            write!(out, "DagTree.entry {} {} {} [", mine, opp, next).unwrap();
            for (i, (c, rep)) in replies.iter().enumerate() {
                if i > 0 {
                    out.push_str(", ");
                }
                write!(out, "({}, {})", c, emit_dag_reply(rep)).unwrap();
            }
            out.push(']');
        }
        DagTree::Split { left, key, right } => {
            out.push_str("DagTree.split (");
            emit_dag_tree_into(left, out);
            write!(out, ") {} (", key).unwrap();
            emit_dag_tree_into(right, out);
            out.push(')');
        }
    }
}

pub fn emit_expr(e: &C4Expr) -> String {
    match e {
        C4Expr::ClaimEven(c) => format!("C4Expr.claimEven {}", c),
        C4Expr::Pair(c1, c2) => format!("C4Expr.pair {} {}", c1, c2),
        C4Expr::Switch(c1, c2) => format!("C4Expr.switch {} {}", c1, c2),
        C4Expr::StaticThreat(tag) => format!("C4Expr.staticThreat ({})", emit_static_tag(*tag)),
        C4Expr::Duel(t) => format!("C4Expr.duel ({})", emit_duel_table(t)),
        C4Expr::Frame(g1, e1, g2, e2) => format!(
            "C4Expr.frame ({}) ({}) ({}) ({})",
            emit_goal(g1),
            emit_expr(e1),
            emit_goal(g2),
            emit_expr(e2)
        ),
        C4Expr::Handoff(g1, e1, g2, e2) => format!(
            "C4Expr.handoff ({}) ({}) ({}) ({})",
            emit_goal(g1),
            emit_expr(e1),
            emit_goal(g2),
            emit_expr(e2)
        ),
        C4Expr::Exchange(g1, e1, g2, e2) => format!(
            "C4Expr.exchange ({}) ({}) ({}) ({})",
            emit_goal(g1),
            emit_expr(e1),
            emit_goal(g2),
            emit_expr(e2)
        ),
        C4Expr::CaseOpp(branches) => {
            let bs: Vec<String> = branches
                .iter()
                .map(|(c, d, sub)| format!("({}, {}, {})", c, d, emit_expr(sub)))
                .collect();
            format!("C4Expr.caseOpp [{}]", bs.join(", "))
        }
        C4Expr::Dag(tree) => format!("C4Expr.dag ({})", emit_dag_tree(tree)),
        C4Expr::Weaken(g_in, sub) => {
            format!("C4Expr.weaken ({}) ({})", emit_goal(g_in), emit_expr(sub))
        }
        C4Expr::Mirror(sub) => format!("C4Expr.mirror ({})", emit_expr(sub)),
        C4Expr::Shift(k, sub) => format!("C4Expr.shift {} ({})", k, emit_expr(sub)),
    }
}

/// Emit a complete Lean 4 proof module for a `DagTree`-based board proof, splitting the
/// `checkDagTree` verification into balanced chunks of at most `chunk_size` entries so
/// official Lean 4 kernel reduction stays well within default heartbeat limits.
pub fn emit_dag_board_proof(
    namespace: &str,
    thm_name: &str,
    w: u32,
    h: u32,
    open_col: Option<u32>,
    kappa: Polarity,
    tree: &DagTree,
    chunk_size: usize,
) -> String {
    let mut out = String::new();
    writeln!(out, "import LeanC4PL.Soundness").unwrap();
    writeln!(out, "").unwrap();
    writeln!(out, "set_option maxRecDepth 200000").unwrap();
    writeln!(out, "").unwrap();
    writeln!(out, "namespace {}", namespace).unwrap();
    writeln!(out, "open Connect4 LeanC4PL").unwrap();
    writeln!(out, "").unwrap();

    // Recursively name every entry and split node as `private noncomputable def` (skipping IR
    // compilation and keeping AST nesting depth O(1)), and check chunks of size <= chunk_size.
    let mut defs: Vec<String> = Vec::new();
    let mut lemmas: Vec<String> = Vec::new();
    let mut counter = 0usize;

    fn emit_tree_defs(
        tree: &DagTree,
        counter: &mut usize,
        defs: &mut Vec<String>,
    ) -> String {
        match tree {
            DagTree::Entry { .. } => {
                let id = *counter;
                *counter += 1;
                let tname = format!("ent_{}", id);
                defs.push(format!(
                    "private noncomputable def {} : DagTree :=\n  {}",
                    tname,
                    emit_dag_tree(tree)
                ));
                tname
            }
            DagTree::Split { left, key, right } => {
                let lt = emit_tree_defs(left, counter, defs);
                let rt = emit_tree_defs(right, counter, defs);
                let id = *counter;
                *counter += 1;
                let tname = format!("sub_{}", id);
                defs.push(format!(
                    "private noncomputable def {} : DagTree := DagTree.split {} {} {}",
                    tname, lt, key, rt
                ));
                tname
            }
        }
    }

    fn collect(
        tree: &DagTree,
        chunk_size: usize,
        w: u32,
        h: u32,
        kappa: Polarity,
        counter: &mut usize,
        defs: &mut Vec<String>,
        lemmas: &mut Vec<String>,
    ) -> (String, String) {
        let sz = tree.entry_count();
        if sz <= chunk_size {
            let tname = emit_tree_defs(tree, counter, defs);
            let id = *counter;
            *counter += 1;
            let lname = format!("chk_{}", id);
            lemmas.push(format!(
                "private theorem {} : checkDagTree {} {} {} rootTree {} = true := by rfl",
                lname,
                w,
                h,
                emit_polarity(kappa),
                tname
            ));
            (tname, lname)
        } else if let DagTree::Split { left, key, right } = tree {
            let (lt, ll) = collect(left, chunk_size, w, h, kappa, counter, defs, lemmas);
            let (rt, rl) = collect(right, chunk_size, w, h, kappa, counter, defs, lemmas);
            let id = *counter;
            *counter += 1;
            let tname = format!("sub_{}", id);
            let lname = format!("chk_{}", id);
            defs.push(format!(
                "private noncomputable def {} : DagTree := DagTree.split {} {} {}",
                tname, lt, key, rt
            ));
            lemmas.push(format!(
                "private theorem {} : checkDagTree {} {} {} rootTree {} = true :=\n  checkDagTree_split {} {}",
                lname,
                w,
                h,
                emit_polarity(kappa),
                tname,
                ll,
                rl
            ));
            (tname, lname)
        } else {
            unreachable!()
        }
    }

    let (root_name, root_chk) =
        collect(tree, chunk_size.max(1), w, h, kappa, &mut counter, &mut defs, &mut lemmas);

    for d in &defs {
        writeln!(out, "{}\n", d).unwrap();
    }
    writeln!(out, "private noncomputable def rootTree : DagTree := {}\n", root_name).unwrap();
    for l in &lemmas {
        writeln!(out, "{}\n", l).unwrap();
    }

    match (open_col, kappa) {
        (Some(c), Polarity::Mu) => {
            writeln!(
                out,
                "private theorem root_ok : typecheck (.dag rootTree) (firstGoal {} {} {} .mu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, c, root_chk
            ).unwrap();
            writeln!(
                out,
                "theorem {} : FirstWins {} {} :=\n  firstWins_of_typecheck (c := {}) (by decide) (by decide) root_ok\n",
                thm_name, w, h, c
            ).unwrap();
        }
        (None, Polarity::Mu) => {
            writeln!(
                out,
                "private theorem root_ok : typecheck (.dag rootTree) (secondGoal {} {} .mu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, root_chk
            ).unwrap();
            writeln!(
                out,
                "theorem {} : SecondWins {} {} :=\n  secondWins_of_typecheck root_ok\n",
                thm_name, w, h
            ).unwrap();
        }
        (Some(c), Polarity::Nu) => {
            writeln!(
                out,
                "private theorem root_ok : typecheck (.dag rootTree) (firstGoal {} {} {} .nu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, c, root_chk
            ).unwrap();
            writeln!(
                out,
                "theorem {} : Valid (firstGoal {} {} {} .nu) :=\n  typecheck_sound root_ok\n",
                thm_name, w, h, c
            ).unwrap();
        }
        (None, Polarity::Nu) => {
            writeln!(
                out,
                "private theorem root_ok : typecheck (.dag rootTree) (secondGoal {} {} .nu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, root_chk
            ).unwrap();
            writeln!(
                out,
                "theorem {} : Valid (secondGoal {} {} .nu) :=\n  typecheck_sound root_ok\n",
                thm_name, w, h
            ).unwrap();
        }
    }

    writeln!(out, "end {}", namespace).unwrap();
    out
}

/// Emit a standalone Lean 4 theorem proving `Valid g` for any single `C4Expr` and `Goal`.
pub fn emit_valid_lemma(namespace: &str, name: &str, g: &Goal, e: &C4Expr) -> String {
    format!(
        "import LeanC4PL.Soundness\n\nnamespace {}\nopen Connect4 LeanC4PL\n\ndef goal_{} : Goal :=\n  {}\n\ndef expr_{} : C4Expr :=\n  {}\n\ntheorem {} : Valid goal_{} :=\n  typecheck_sound (e := expr_{}) rfl\n\nend {}\n",
        namespace,
        name,
        emit_goal(g),
        name,
        emit_expr(e),
        name,
        name,
        name,
        namespace
    )
}

/// Emit a 3-layer parallel multi-module Lean 4 proof for a large `DagTree`:
///   - `<base_dir>/Def0.lean .. Def{k-1}.lean`: entry definitions + subtree definitions (parallel)
///   - `<base_dir>/Tree.lean`: imports all `Def*`, defines `rootTree`
///   - `<base_dir>/Chk0.lean .. Chk{k-1}.lean`: imports `Tree`, checks each part in chunks (parallel)
///   - `<main_lean>`: imports all `Chk*`, combines them via `checkDagTree_split`, proves final theorem
///
/// Returns `(relative_file_path, file_contents)` pairs relative to the parent directory of `<main_lean>`,
/// where `stem` is the basename without `.lean` (e.g., `B7x6Compact`).
pub fn emit_dag_board_proof_parts(
    module_prefix: &str,
    stem: &str,
    thm_name: &str,
    w: u32,
    h: u32,
    open_col: Option<u32>,
    kappa: Polarity,
    tree: &DagTree,
    split_depth: usize,
    chunk_size: usize,
) -> Vec<(String, String)> {
    let full_ns = format!("{}.{}", module_prefix, stem);

    enum TopTree {
        Leaf(usize),
        Split(Box<TopTree>, u128, Box<TopTree>),
    }

    fn split_top<'a>(
        tree: &'a DagTree,
        depth: usize,
        leaves: &mut Vec<&'a DagTree>,
    ) -> TopTree {
        if depth == 0 {
            let idx = leaves.len();
            leaves.push(tree);
            return TopTree::Leaf(idx);
        }
        match tree {
            DagTree::Split { left, key, right } => {
                let l = split_top(left, depth - 1, leaves);
                let r = split_top(right, depth - 1, leaves);
                TopTree::Split(Box::new(l), *key, Box::new(r))
            }
            DagTree::Entry { .. } => {
                let idx = leaves.len();
                leaves.push(tree);
                TopTree::Leaf(idx)
            }
        }
    }

    let mut leaves: Vec<&DagTree> = Vec::new();
    let top = split_top(tree, split_depth, &mut leaves);
    let mut files: Vec<(String, String)> = Vec::new();

    // Helper: emit definitions inside a single leaf part (private inside chunks, public at chunk roots and above)
    fn emit_private_defs(
        tree: &DagTree,
        part_idx: usize,
        counter: &mut usize,
        defs: &mut Vec<String>,
    ) -> String {
        match tree {
            DagTree::Entry { .. } => {
                let id = *counter;
                *counter += 1;
                let tname = format!("p{}_ent_{}", part_idx, id);
                defs.push(format!(
                    "private noncomputable def {} : DagTree :=\n  {}",
                    tname,
                    emit_dag_tree(tree)
                ));
                tname
            }
            DagTree::Split { left, key, right } => {
                let lt = emit_private_defs(left, part_idx, counter, defs);
                let rt = emit_private_defs(right, part_idx, counter, defs);
                let id = *counter;
                *counter += 1;
                let tname = format!("p{}_sub_{}", part_idx, id);
                defs.push(format!(
                    "private noncomputable def {} : DagTree := DagTree.split {} {} {}",
                    tname, lt, key, rt
                ));
                tname
            }
        }
    }

    fn collect_part(
        tree: &DagTree,
        part_idx: usize,
        chunk_size: usize,
        w: u32,
        h: u32,
        kappa: Polarity,
        counter: &mut usize,
        defs: &mut Vec<String>,
        lemmas: &mut Vec<String>,
    ) -> (String, String) {
        let sz = tree.entry_count();
        if sz <= chunk_size {
            let inner = emit_private_defs(tree, part_idx, counter, defs);
            let id = *counter;
            *counter += 1;
            let tname = format!("p{}_chunk_{}", part_idx, id);
            defs.push(format!(
                "noncomputable def {} : DagTree := {}",
                tname, inner
            ));
            let lname = format!("p{}_chk_{}", part_idx, id);
            lemmas.push(format!(
                "private theorem {} : checkDagTree {} {} {} rootTree {} = true := by rfl",
                lname,
                w,
                h,
                emit_polarity(kappa),
                tname
            ));
            (tname, lname)
        } else if let DagTree::Split { left, key, right } = tree {
            let (lt, ll) = collect_part(left, part_idx, chunk_size, w, h, kappa, counter, defs, lemmas);
            let (rt, rl) = collect_part(right, part_idx, chunk_size, w, h, kappa, counter, defs, lemmas);
            let id = *counter;
            *counter += 1;
            let tname = format!("p{}_node_{}", part_idx, id);
            let lname = format!("p{}_chk_{}", part_idx, id);
            defs.push(format!(
                "noncomputable def {} : DagTree := DagTree.split {} {} {}",
                tname, lt, key, rt
            ));
            lemmas.push(format!(
                "private theorem {} : checkDagTree {} {} {} rootTree {} = true :=\n  checkDagTree_split {} {}",
                lname,
                w,
                h,
                emit_polarity(kappa),
                tname,
                ll,
                rl
            ));
            (tname, lname)
        } else {
            unreachable!()
        }
    }

    let mut part_root_names: Vec<String> = Vec::new();
    let mut chk_files: Vec<(String, String)> = Vec::new();

    for (idx, leaf) in leaves.iter().enumerate() {
        let mut counter = 0usize;
        let mut defs: Vec<String> = Vec::new();
        let mut lemmas: Vec<String> = Vec::new();
        let (root_t, root_l) = collect_part(
            leaf,
            idx,
            chunk_size.max(1),
            w,
            h,
            kappa,
            &mut counter,
            &mut defs,
            &mut lemmas,
        );
        let part_def_name = format!("part_{}", idx);
        defs.push(format!(
            "noncomputable def {} : DagTree := {}",
            part_def_name, root_t
        ));
        part_root_names.push(part_def_name.clone());

        let mut def_src = String::new();
        writeln!(def_src, "import LeanC4PL.Soundness").unwrap();
        writeln!(def_src, "\nset_option maxRecDepth 200000\n").unwrap();
        writeln!(def_src, "namespace {}", full_ns).unwrap();
        writeln!(def_src, "open Connect4 LeanC4PL\n").unwrap();
        for d in &defs {
            writeln!(def_src, "{}\n", d).unwrap();
        }
        writeln!(def_src, "end {}", full_ns).unwrap();
        files.push((format!("{}/Def{}.lean", stem, idx), def_src));

        let mut chk_src = String::new();
        writeln!(chk_src, "import {}.Tree", full_ns).unwrap();
        writeln!(chk_src, "\nset_option maxRecDepth 200000\n").unwrap();
        writeln!(chk_src, "namespace {}", full_ns).unwrap();
        writeln!(chk_src, "open Connect4 LeanC4PL\n").unwrap();
        for l in &lemmas {
            writeln!(chk_src, "{}\n", l).unwrap();
        }
        writeln!(
            chk_src,
            "theorem chk_part_{} : checkDagTree {} {} {} rootTree {} = true :=\n  {}\n",
            idx,
            w,
            h,
            emit_polarity(kappa),
            part_def_name,
            root_l
        )
        .unwrap();
        writeln!(chk_src, "end {}", full_ns).unwrap();
        chk_files.push((format!("{}/Chk{}.lean", stem, idx), chk_src));
    }

    // Emit Tree.lean
    let mut tree_defs: Vec<String> = Vec::new();
    let mut main_lemmas: Vec<String> = Vec::new();
    let mut top_counter = 0usize;

    fn emit_top(
        t: &TopTree,
        w: u32,
        h: u32,
        kappa: Polarity,
        counter: &mut usize,
        tree_defs: &mut Vec<String>,
        main_lemmas: &mut Vec<String>,
    ) -> (String, String) {
        match t {
            TopTree::Leaf(idx) => (format!("part_{}", idx), format!("chk_part_{}", idx)),
            TopTree::Split(l, key, r) => {
                let (lt, ll) = emit_top(l, w, h, kappa, counter, tree_defs, main_lemmas);
                let (rt, rl) = emit_top(r, w, h, kappa, counter, tree_defs, main_lemmas);
                let id = *counter;
                *counter += 1;
                let tname = format!("top_{}", id);
                let lname = format!("chk_top_{}", id);
                tree_defs.push(format!(
                    "noncomputable def {} : DagTree := DagTree.split {} {} {}",
                    tname, lt, key, rt
                ));
                main_lemmas.push(format!(
                    "private theorem {} : checkDagTree {} {} {} rootTree {} = true :=\n  checkDagTree_split {} {}",
                    lname,
                    w,
                    h,
                    emit_polarity(kappa),
                    tname,
                    ll,
                    rl
                ));
                (tname, lname)
            }
        }
    }

    let (top_root_t, top_root_l) = emit_top(
        &top,
        w,
        h,
        kappa,
        &mut top_counter,
        &mut tree_defs,
        &mut main_lemmas,
    );

    let mut tree_src = String::new();
    for idx in 0..leaves.len() {
        writeln!(tree_src, "import {}.Def{}", full_ns, idx).unwrap();
    }
    writeln!(tree_src, "\nnamespace {}", full_ns).unwrap();
    writeln!(tree_src, "open Connect4 LeanC4PL\n").unwrap();
    for d in &tree_defs {
        writeln!(tree_src, "{}\n", d).unwrap();
    }
    writeln!(tree_src, "noncomputable def rootTree : DagTree := {}\n", top_root_t).unwrap();
    writeln!(tree_src, "end {}", full_ns).unwrap();
    files.push((format!("{}/Tree.lean", stem), tree_src));

    files.extend(chk_files);

    // Emit main <stem>Cert.lean (distinct from <stem>/ directory so leanchecker checks it cleanly)
    let mut main_src = String::new();
    for idx in 0..leaves.len() {
        writeln!(main_src, "import {}.Chk{}", full_ns, idx).unwrap();
    }
    writeln!(main_src, "\nnamespace {}Cert", full_ns).unwrap();
    writeln!(main_src, "open Connect4 LeanC4PL {}\n", full_ns).unwrap();
    for l in &main_lemmas {
        writeln!(main_src, "{}\n", l).unwrap();
    }

    match (open_col, kappa) {
        (Some(c), Polarity::Mu) => {
            writeln!(
                main_src,
                "private theorem root_ok : typecheck (.dag rootTree) (firstGoal {} {} {} .mu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, c, top_root_l
            ).unwrap();
            writeln!(
                main_src,
                "theorem {} : FirstWins {} {} :=\n  firstWins_of_typecheck (c := {}) (by decide) (by decide) root_ok\n",
                thm_name, w, h, c
            ).unwrap();
        }
        (None, Polarity::Mu) => {
            writeln!(
                main_src,
                "private theorem root_ok : typecheck (.dag rootTree) (secondGoal {} {} .mu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, top_root_l
            ).unwrap();
            writeln!(
                main_src,
                "theorem {} : SecondWins {} {} :=\n  secondWins_of_typecheck root_ok\n",
                thm_name, w, h
            ).unwrap();
        }
        (Some(c), Polarity::Nu) => {
            writeln!(
                main_src,
                "private theorem root_ok : typecheck (.dag rootTree) (firstGoal {} {} {} .nu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, c, top_root_l
            ).unwrap();
            writeln!(
                main_src,
                "theorem {} : Valid (firstGoal {} {} {} .nu) :=\n  typecheck_sound root_ok\n",
                thm_name, w, h, c
            ).unwrap();
        }
        (None, Polarity::Nu) => {
            writeln!(
                main_src,
                "private theorem root_ok : typecheck (.dag rootTree) (secondGoal {} {} .nu) = true :=\n  both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, both_iff.2 ⟨rfl, {}⟩⟩⟩⟩⟩\n",
                w, h, top_root_l
            ).unwrap();
            writeln!(
                main_src,
                "theorem {} : Valid (secondGoal {} {} .nu) :=\n  typecheck_sound root_ok\n",
                thm_name, w, h
            ).unwrap();
        }
    }

    writeln!(main_src, "end {}Cert", full_ns).unwrap();
    files.push((format!("{}Cert.lean", stem), main_src));
    files
}

