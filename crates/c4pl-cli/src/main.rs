mod band;
mod band_opt;
mod dfpn;
mod difftest;
mod fast_ab;
mod nn_explore;
mod victor;

use c4pl_core::bits::*;
use c4pl_core::syntax::*;
use c4pl_core::typecheck::typecheck;
use c4pl_export::{emit_dag_board_proof, emit_dag_board_proof_parts, emit_valid_lemma};
use c4pl_miner::{build_dag_from_strategy, discover_and_benchmark};
use c4pl_oracle::compose::{synthesize_plan, PlanConfig};
use c4pl_oracle::duel_solver::DuelSolveConfig;
use c4pl_oracle::exact::ExactSolver;
use std::collections::HashSet;
use std::env;
use std::fs;
use std::path::Path;

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() < 2 {
        eprintln!("Usage:");
        eprintln!("  c4pl-cli diff-test <out_lean_path>");
        eprintln!("  c4pl-cli translate <w> <h> <first|second> <mu|nu> <strategy_txt> <namespace> <thm_name> <out_lean> [--compress] [--chunk N] [--parts-depth D]");
        eprintln!("  c4pl-cli translate-draw <w> <h> <first_draw_txt> <second_draw_txt> <namespace> <thm_name> <out_lean> [--compress] [--chunk N]");
        eprintln!("  c4pl-cli mine <slean_strategies_dir> <out_lean> <out_report_md> [--max-per-corpus N]");
        eprintln!("  c4pl-cli solve-draw <w> <h> <namespace> <thm_name> <out_lean> [--chunk N]");
        eprintln!("  c4pl-cli band-discover <out_lean>");
        eprintln!("  c4pl-cli band-opt-probe");
        eprintln!("  c4pl-cli dfpn-probe");
        eprintln!("  c4pl-cli bench-tt");
        eprintln!("  c4pl-cli ab-bench");
        eprintln!("  c4pl-cli ab-frontier <w> <h> <first|second|exact> <tt_bits> <threads> <budget_per_thread>");
        std::process::exit(1);
    }

    match args[1].as_str() {
        "diff-test" => cmd_diff_test(&args[2..]),
        "translate" => cmd_translate(&args[2..]),
        "translate-draw" => cmd_translate_draw(&args[2..]),
        "mine" => cmd_mine(&args[2..]),
        "solve-draw" => cmd_solve_draw(&args[2..]),
        "band-discover" => cmd_band_discover(&args[2..]),
        "band-opt-probe" => band_opt::run_band_opt_probe(),
        "band-verify-fr1" => band_opt::run_band_verify_fr1(),
        "band-verify-first" => band_opt::run_band_verify_first(),
        "band-8-attack" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(8);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(2);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(2);
            let budget = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(20_000_000);
            let fr1 = args.get(6).and_then(|s| s.parse::<u32>().ok()).unwrap_or(1) != 0;
            let threads = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(0);
            let win = args.get(8).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let use_aftereven = args.get(9).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            band_opt::run_band8_attack_win_ae(w, k, t, budget, fr1, threads, win, use_aftereven);
        }
        "band-pareto" => {
            let threads = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(0);
            let sweep = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(50_000_000);
            let deep = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(500_000_000);
            band_opt::run_band_pareto(threads, sweep, deep);
        }
        "band-seven-full" => band_opt::run_band_seven_full_experiment(),
        "band-ablation" => band_opt::run_band_ablation(),
        "band-gap-mine" => band_opt::run_band_gap_mine(),
        "band-gap-mine-first" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(5);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(4);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(w / 2);
            let opp = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(oc);
            let budget = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(2_000_000);
            band_opt::run_band_gap_mine_first(w, k, t, oc, opp, budget);
        }
        "band-gap-mine-second" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(5);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(3);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(1);
            let budget = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(5_000_000);
            let ae = args.get(7).and_then(|s| s.parse::<u32>().ok()).unwrap_or(1) != 0;
            band_opt::run_band_gap_mine_second(w, k, t, oc, budget, ae);
        }
        "band-export-opt" => band_opt::run_band_export_opt(
            args.get(2).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports"),
        ),
        "band-first-probe" => band_opt::run_band_first_probe(),
        "band-first-attack" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(6);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(3);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(w / 2);
            let budget = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(20_000_000);
            let fr1 = args.get(7).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let threads = args.get(8).and_then(|s| s.parse().ok()).unwrap_or(0);
            let win = args.get(9).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let use_cross = args.get(10).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let use_aftereven = args.get(11).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            band_opt::run_band_first_attack(w, k, t, oc, budget, fr1, threads, win, use_cross, use_aftereven);
        }
        "band-export-draw" => band_opt::run_band_export_draw(
            args.get(2).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports"),
        ),
        "band-v2-probe" => band_opt::run_band_v2_probe(
            args.get(2).map(|s| s.as_str()).unwrap_or("56"),
        ),
        "band-export-v2" => band_opt::run_band_export_v2(
            args.get(2).map(|s| s.as_str()).unwrap_or("56"),
            args.get(3).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports"),
        ),
        "band-first-export-par" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(8);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(3);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(w / 2);
            let budget = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(200_000_000);
            let threads = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(0);
            let shard_bits = args.get(8).and_then(|s| s.parse().ok()).unwrap_or(5);
            let stem = args.get(9).map(|s| s.as_str()).unwrap_or("Band8x3m0First");
            let thm = args.get(10).map(|s| s.as_str()).unwrap_or("not_secondWins_8_odd_band");
            let exports_dir = args.get(11).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports");
            band_opt::run_band_first_export_par(w, k, t, oc, budget, threads, shard_bits, stem, thm, exports_dir);
        }
        "band-first-export-v3" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(6);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(5);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(2);
            let budget = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(200_000_000);
            let threads = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(0);
            let win = args.get(8).and_then(|s| s.parse::<u32>().ok()).unwrap_or(1) != 0;
            let shard_bits = args.get(9).and_then(|s| s.parse().ok()).unwrap_or(4);
            let stem = args.get(10).map(|s| s.as_str()).unwrap_or("Band6x5m0FirstWin");
            let thm = args.get(11).map(|s| s.as_str()).unwrap_or("firstWins_6_5_2m");
            let exports_dir = args.get(12).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports");
            band_opt::run_band_first_export_v3(w, k, t, oc, budget, threads, win, shard_bits, stem, thm, exports_dir);
        }
        "band-second-export-v3" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(6);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(4);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(2);
            let budget = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(200_000_000);
            let threads = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(0);
            let win = args.get(7).and_then(|s| s.parse::<u32>().ok()).unwrap_or(1) != 0;
            let shard_bits = args.get(8).and_then(|s| s.parse().ok()).unwrap_or(4);
            let stem = args.get(9).map(|s| s.as_str()).unwrap_or("Band6x4m2SecondWin");
            let thm = args.get(10).map(|s| s.as_str()).unwrap_or("secondWins_6_4_2m_2");
            let exports_dir = args.get(11).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports");
            band_opt::run_band_second_export_v3(w, k, t, budget, threads, win, shard_bits, stem, thm, exports_dir);
        }
        "band-first-export-v4" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(5);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(5);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(2);
            let budget = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(200_000_000);
            let threads = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(0);
            let win = args.get(8).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let shard_bits = args.get(9).and_then(|s| s.parse().ok()).unwrap_or(4);
            let stem = args.get(10).map(|s| s.as_str()).unwrap_or("Band5x5m0First");
            let thm = args.get(11).map(|s| s.as_str()).unwrap_or("not_secondWins_5_5_2m");
            let exports_dir = args.get(12).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports");
            band_opt::run_band_first_export_v4(w, k, t, oc, budget, threads, win, shard_bits, stem, thm, exports_dir);
        }
        "band-second-export-v4" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(5);
            let k = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(7);
            let t = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(0);
            let budget = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(130_000_000);
            let threads = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(4);
            let win = args.get(7).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let shard_bits = args.get(8).and_then(|s| s.parse().ok()).unwrap_or(5);
            let stem = args.get(9).map(|s| s.as_str()).unwrap_or("Band5x7m0Second");
            let thm = args.get(10).map(|s| s.as_str()).unwrap_or("not_firstWins_5_7_2m");
            let exports_dir = args.get(11).map(|s| s.as_str()).unwrap_or("lean/LeanC4PL/Exports");
            band_opt::run_band_second_export_v4(w, k, t, budget, threads, win, shard_bits, stem, thm, exports_dir);
        }
        "band-v4-probe" => {
            let role_first = args.get(2).map(|s| s.as_str()).unwrap_or("first") == "first";
            let w = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(5);
            let k = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(5);
            let t = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(w / 2);
            let budget = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(20_000_000);
            let threads = args.get(8).and_then(|s| s.parse().ok()).unwrap_or(4);
            let win = args.get(9).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let use_cross = args.get(10).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let mode = args.get(11).map(|s| s.as_str()).unwrap_or("v4");
            band_opt::run_band_v4_probe(role_first, w, k, t, oc, budget, threads, win, use_cross, mode);
        }
        "band-v4-diag" => {
            let role_first = args.get(2).map(|s| s.as_str()).unwrap_or("second") == "first";
            let w = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(5);
            let k = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(5);
            let t = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(0);
            let oc = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(1);
            let budget = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(40_000_000);
            let threads = args.get(8).and_then(|s| s.parse().ok()).unwrap_or(4);
            let win = args.get(9).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let use_cross = args.get(10).and_then(|s| s.parse::<u32>().ok()).unwrap_or(0) != 0;
            let opp_reply = args.get(11).and_then(|s| s.parse::<u32>().ok());
            band_opt::run_band_v4_diag(role_first, w, k, t, oc, budget, threads, win, use_cross, opp_reply);
        }
        "dfpn-probe" => dfpn::run_probe_big(),
        "window-probe" => dfpn::run_window_probe(),
        "bench-tt" => dfpn::run_bench_tt(),
        "finite-bench" => dfpn::run_finite_bench(),
        "finite-frontier" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(10);
            let h = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(4);
            let mode = args.get(4).map(|s| s.as_str()).unwrap_or("second");
            let tt_bits = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(24);
            let threads = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(0);
            let budget = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(20_000_000);
            let out = args.get(8).map(|s| s.as_str());
            dfpn::run_finite_frontier_clean(w, h, mode, tt_bits, threads, budget, out);
        }
        "ab-bench" => fast_ab::run_ab_bench(),
        "ab-frontier" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(10);
            let h = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(4);
            let mode = args.get(4).map(|s| s.as_str()).unwrap_or("second");
            let tt_bits = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(24);
            let threads = args.get(6).and_then(|s| s.parse().ok()).unwrap_or(0);
            let budget = args.get(7).and_then(|s| s.parse().ok()).unwrap_or(50_000_000);
            let out = args.get(8).map(|s| s.as_str());
            fast_ab::run_ab_frontier(w, h, mode, tt_bits, threads, budget, out);
        }
        "ab-gap-mine" => {
            let w = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(10);
            let h = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(4);
            let samples = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(500);
            let budget = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(500_000);
            fast_ab::run_ab_gap_mine(w, h, samples, budget);
        }
        "nn-train" => {
            let iters = args.get(2).and_then(|s| s.parse().ok()).unwrap_or(20);
            let games = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(36);
            let sims = args.get(4).and_then(|s| s.parse().ok()).unwrap_or(64);
            let threads = args.get(5).and_then(|s| s.parse().ok()).unwrap_or(4);
            let out = args.get(6).map(|s| s.as_str()).unwrap_or("models/generic_c4_net.bin");
            nn_explore::run_nn_train(iters, games, sims, threads, out);
        }
        "nn-patterns" => {
            let weights = args.get(2).map(|s| s.as_str()).unwrap_or("models/generic_c4_net.bin");
            let sims = args.get(3).and_then(|s| s.parse().ok()).unwrap_or(200);
            let mut targets: Vec<(usize, usize)> = Vec::new();
            for tok in args.iter().skip(4) {
                if let Some((ws, hs)) = tok.split_once('x') {
                    if let (Ok(w), Ok(h)) = (ws.parse::<usize>(), hs.parse::<usize>()) {
                        targets.push((w, h));
                    }
                }
            }
            if targets.is_empty() {
                targets = vec![
                    (6, 9), (6, 10), (6, 11), (6, 12),
                    (7, 9), (7, 10),
                    (8, 8), (9, 7), (9, 9),
                    (12, 5), (12, 12),
                ];
            }
            nn_explore::run_nn_patterns(weights, sims, &targets);
        }
        other => {
            eprintln!("Unknown command: {}", other);
            std::process::exit(1);
        }
    }
}

fn cmd_diff_test(args: &[String]) {
    let out_path = args.first().expect("missing out_lean_path");
    let cases = difftest::generate_diff_cases();
    let n_true = cases.iter().filter(|c| c.rust_ok).count();
    let n_false = cases.len() - n_true;
    let lean_src = difftest::emit_diff_test_lean(&cases);
    if let Some(parent) = Path::new(out_path).parent() {
        fs::create_dir_all(parent).unwrap();
    }
    fs::write(out_path, lean_src).unwrap();
    println!(
        "Generated {} differential parity tests ({} true, {} false) -> {}",
        cases.len(),
        n_true,
        n_false,
        out_path
    );
}

fn cmd_translate(args: &[String]) {
    let w: u32 = args[0].parse().unwrap();
    let h: u32 = args[1].parse().unwrap();
    let has_open = args[2] == "first";
    let kappa = if args[3] == "mu" { Polarity::Mu } else { Polarity::Nu };
    let strat_path = &args[4];
    let namespace = &args[5];
    let thm_name = &args[6];
    let out_lean = &args[7];

    let mut compress = false;
    let mut chunk_size = 24usize;
    let mut parts_depth: Option<usize> = None;
    let mut i = 8;
    while i < args.len() {
        if args[i] == "--compress" {
            compress = true;
            i += 1;
        } else if args[i] == "--chunk" && i + 1 < args.len() {
            chunk_size = args[i + 1].parse().unwrap();
            i += 2;
        } else if args[i] == "--parts-depth" && i + 1 < args.len() {
            parts_depth = Some(args[i + 1].parse().unwrap());
            i += 2;
        } else {
            i += 1;
        }
    }

    let text = fs::read_to_string(strat_path).unwrap();
    let cfg = PlanConfig::default();
    let (open_col, tree, stats) =
        build_dag_from_strategy(w, h, has_open, kappa, &text, compress, cfg)
            .expect("strategy translation failed");

    if let Some(depth) = parts_depth {
        let out_p = Path::new(out_lean);
        let parent = out_p.parent().unwrap_or(Path::new("."));
        let stem = out_p.file_stem().unwrap().to_str().unwrap();
        let module_prefix = namespace
            .strip_suffix(&format!(".{}", stem))
            .unwrap_or(namespace);
        let files = emit_dag_board_proof_parts(
            module_prefix,
            stem,
            thm_name,
            w,
            h,
            open_col,
            kappa,
            &tree,
            depth,
            chunk_size,
        );
        for (rel, content) in &files {
            let full = parent.join(rel);
            if let Some(p) = full.parent() {
                fs::create_dir_all(p).unwrap();
            }
            fs::write(&full, content).unwrap();
        }
        println!("Wrote {} parallel Lean modules under {}", files.len(), parent.display());
    } else {
        let lean_src = emit_dag_board_proof(
            namespace, thm_name, w, h, open_col, kappa, &tree, chunk_size,
        );
        if let Some(parent) = Path::new(out_lean).parent() {
            fs::create_dir_all(parent).unwrap();
        }
        fs::write(out_lean, lean_src).unwrap();
    }
    println!(
        "Translated {} ({}x{}, open={:?}, {:?}, compress={}): {} -> {} DAG entries (pruned={}, tooLate={}, safePairs={}, steady={}, pairSwitch={}, duel={}, mirrors={}) -> {}",
        strat_path,
        w,
        h,
        open_col,
        kappa,
        compress,
        stats.original_entries,
        stats.emitted_entries,
        stats.pruned_by_compress,
        stats.settled_too_late,
        stats.settled_safe_pairs,
        stats.settled_steady,
        stats.settled_pair_switch,
        stats.settled_duel_or_compose,
        stats.mirror_hits,
        out_lean
    );
}

fn cmd_translate_draw(args: &[String]) {
    let w: u32 = args[0].parse().unwrap();
    let h: u32 = args[1].parse().unwrap();
    let first_path = &args[2];
    let second_path = &args[3];
    let namespace = &args[4];
    let thm_name = &args[5];
    let out_lean = &args[6];

    let mut compress = false;
    let mut chunk_size = 24usize;
    let mut i = 7;
    while i < args.len() {
        if args[i] == "--compress" {
            compress = true;
            i += 1;
        } else if args[i] == "--chunk" && i + 1 < args.len() {
            chunk_size = args[i + 1].parse().unwrap();
            i += 2;
        } else {
            i += 1;
        }
    }

    let t1 = fs::read_to_string(first_path).unwrap();
    let t2 = fs::read_to_string(second_path).unwrap();
    let cfg = PlanConfig::default();

    let (open1, tree1, stats1) =
        build_dag_from_strategy(w, h, true, Polarity::Nu, &t1, compress, cfg)
            .expect("first-draws translation failed");
    let (_, tree2, stats2) =
        build_dag_from_strategy(w, h, false, Polarity::Nu, &t2, compress, cfg)
            .expect("second-draws translation failed");

    let c1 = open1.expect("first-draws must have opening col");
    let ns1 = format!("{}.FirstDraws", namespace);
    let ns2 = format!("{}.SecondDraws", namespace);
    let s1 = emit_dag_board_proof(&ns1, "holds", w, h, Some(c1), Polarity::Nu, &tree1, chunk_size);
    let s2 = emit_dag_board_proof(&ns2, "holds", w, h, None, Polarity::Nu, &tree2, chunk_size);
    let s2_body = s2.strip_prefix("import LeanC4PL.Soundness\n").unwrap_or(&s2);

    let full = format!(
        "{}\n{}\nnamespace {}\nopen Connect4 LeanC4PL\n\ntheorem {} : Draw {} {} :=\n  valid_to_Draw (c := {}) (by decide) (by decide) FirstDraws.holds SecondDraws.holds\n\nend {}\n",
        s1, s2_body, namespace, thm_name, w, h, c1, namespace
    );
    if let Some(parent) = Path::new(out_lean).parent() {
        fs::create_dir_all(parent).unwrap();
    }
    fs::write(out_lean, full).unwrap();
    println!(
        "Translated Draw {}x{} (compress={}): first={}->{} entries, second={}->{} entries -> {}",
        w,
        h,
        compress,
        stats1.original_entries,
        stats1.emitted_entries,
        stats2.original_entries,
        stats2.emitted_entries,
        out_lean
    );
}

fn cmd_mine(args: &[String]) {
    let strat_dir = &args[0];
    let out_lean = &args[1];
    let out_md = &args[2];
    let mut max_per_corpus = 120usize;
    if args.len() >= 5 && args[3] == "--max-per-corpus" {
        max_per_corpus = args[4].parse().unwrap();
    }

    let specs_raw = [
        ("7x6-first-wins", 7u32, 6u32, true, Polarity::Mu, "7x6-first-wins.txt"),
        ("8x7-first-wins", 8, 7, true, Polarity::Mu, "8x7-first-wins.txt"),
        ("8x8-second-wins", 8, 8, false, Polarity::Mu, "8x8-second-wins.txt"),
        ("10x4-second-wins", 10, 4, false, Polarity::Mu, "10x4-second-wins.txt"),
        ("6x5-second-draws", 6, 5, false, Polarity::Nu, "6x5-second-draws.txt"),
        ("7x4-first-draws", 7, 4, true, Polarity::Nu, "7x4-first-draws.txt"),
    ];

    let mut texts: Vec<(String, u32, u32, bool, Polarity, String)> = Vec::new();
    for (name, w, h, open, kappa, fname) in specs_raw {
        let p = Path::new(strat_dir).join(fname);
        if p.exists() {
            let txt = fs::read_to_string(&p).unwrap();
            texts.push((name.to_string(), w, h, open, kappa, txt));
        } else {
            eprintln!("Warning: strategy file {} not found, skipping", p.display());
        }
    }

    let borrowed: Vec<(&str, u32, u32, bool, Polarity, &str)> = texts
        .iter()
        .map(|(n, w, h, o, k, t)| (n.as_str(), *w, *h, *o, *k, t.as_str()))
        .collect();

    let report = discover_and_benchmark(&borrowed, max_per_corpus).expect("mining failed");

    // Emit Markdown report
    let mut md = String::new();
    md.push_str("# Gate 3: Automated `C4Lang` Rule Discovery & ROI Report\n\n");
    md.push_str("## Summary\n\n");
    md.push_str(&format!(
        "- Total midgame positions benchmarked: **{}**\n",
        report.summary.total_positions
    ));
    md.push_str(&format!(
        "- Baseline (`slean-connect4` Groups SIZE=300) settled: **{}** ({:.1}%)\n",
        report.summary.total_baseline_settled,
        100.0 * report.summary.total_baseline_settled as f64 / report.summary.total_positions.max(1) as f64
    ));
    md.push_str(&format!(
        "- `C4Lang` (`c4pl`) settled: **{}** ({:.1}%)\n",
        report.summary.total_c4pl_settled,
        100.0 * report.summary.total_c4pl_settled as f64 / report.summary.total_positions.max(1) as f64
    ));
    md.push_str(&format!(
        "- Newly settled (previously unsettled by baseline): **{}** (**{:.1}%** of baseline-unsettled positions!)\n",
        report.summary.total_newly_settled,
        report.summary.pct_unsettled_newly_settled
    ));
    md.push_str(&format!(
        "- Mean witness size reduction (shared settled): **{:.2}x**\n",
        report.summary.mean_witness_reduction_ratio
    ));
    md.push_str(&format!(
        "- Mean kernel ops ratio (c4pl / baseline, shared): **{:.2}x**\n",
        report.summary.mean_kernel_ops_ratio
    ));
    md.push_str(&format!(
        "- Unique canonical discovered rules (mod shift/mirror): **{}**\n\n",
        report.summary.unique_canonical_rules
    ));

    md.push_str("## Per-Corpus Breakdown\n\n");
    md.push_str("| Corpus | Positions | Baseline Settled | `c4pl` Settled | Newly Settled | % Unsettled Solved | Shared Witness Ratio |\n");
    md.push_str("|---|---:|---:|---:|---:|---:|---:|\n");
    for c in &report.corpora {
        let ratio = if c.c4pl_total_states_shared == 0 {
            1.0
        } else {
            c.baseline_total_states_shared as f64 / c.c4pl_total_states_shared as f64
        };
        md.push_str(&format!(
            "| `{}` | {} | {} | {} | **{}** | **{:.1}%** | {:.2}x |\n",
            c.board_name,
            c.total_positions,
            c.baseline_settled,
            c.c4pl_settled,
            c.newly_settled,
            c.baseline_unsettled_pct_solved,
            ratio
        ));
    }

    md.push_str("\n## Top Certified Discovered Rules (Ranked by ROI)\n\n");
    md.push_str("| # | Rule ID | Family | Corpus | Baseline | `c4pl` States | Est Ops | Hits | ROI |\n");
    md.push_str("|---:|---|---|---|---|---:|---:|---:|---:|\n");
    let export_count = report.top_rules.len().min(30);
    for (idx, r) in report.top_rules.iter().take(export_count).enumerate() {
        let bstr = match r.baseline_states {
            Some(s) => format!("{} states", s),
            None => "UNSETTLED".to_string(),
        };
        md.push_str(&format!(
            "| {} | `{}` | `{}` | `{}` | {} | {} | {} | {} | {:.2} |\n",
            idx + 1,
            r.id,
            r.rule_family,
            r.board_name,
            bstr,
            r.c4pl_states,
            r.est_kernel_ops,
            r.hits,
            r.roi
        ));
    }

    if let Some(parent) = Path::new(out_md).parent() {
        fs::create_dir_all(parent).unwrap();
    }
    fs::write(out_md, &md).unwrap();

    // Emit Lean 4 certification module for top 30 discovered rules (zero new manual Lean proofs!)
    let mut lean = String::new();
    lean.push_str("import LeanC4PL.Soundness\n\nnamespace LeanC4PL.Exports.DiscoveredRules\nopen Connect4 LeanC4PL\n\n");
    for (idx, r) in report.top_rules.iter().take(export_count).enumerate() {
        let thm = format!("rule_{:02}_{}", idx + 1, r.id);
        let snippet = emit_valid_lemma("TMP", &thm, &r.goal, &r.expr);
        // Strip boilerplate header/footer to combine into one module
        let body = snippet
            .lines()
            .skip_while(|l| !l.starts_with("def goal_"))
            .take_while(|l| !l.starts_with("end TMP"))
            .collect::<Vec<_>>()
            .join("\n");
        lean.push_str(&format!("-- Family: {}, Corpus: {}, ROI: {:.2}\n{}\n\n", r.rule_family, r.board_name, r.roi, body));
    }
    lean.push_str("end LeanC4PL.Exports.DiscoveredRules\n");
    if let Some(parent) = Path::new(out_lean).parent() {
        fs::create_dir_all(parent).unwrap();
    }
    fs::write(out_lean, lean).unwrap();

    println!("{}", md);
    println!("Exported top {} certified rules -> {}", export_count, out_lean);
}

/// Solve a board for `Draw w h` from scratch using `ExactSolver` + `synthesize_plan`,
/// extract minimal `DagTree`s for both FirstDraws (`nu`) and SecondDraws (`nu`), and emit a certified Lean 4 proof!
fn cmd_solve_draw(args: &[String]) {
    let w: u32 = args[0].parse().unwrap();
    let h: u32 = args[1].parse().unwrap();
    let namespace = &args[2];
    let thm_name = &args[3];
    let out_lean = &args[4];
    let mut chunk_size = 24usize;
    if args.len() >= 7 && args[5] == "--chunk" {
        chunk_size = args[6].parse().unwrap();
    }

    println!("Solving {}x{} exactly from scratch...", w, h);
    let mut solver = ExactSolver::new(w, h, 200_000_000);
    let root_out = solver.solve(0, 0, bottom(h, w)).expect("solver aborted");
    println!(
        "Exact outcome for {}x{}: {} (nodes visited={})",
        w, h, root_out, solver.nodes
    );
    if root_out != 0 {
        eprintln!("Expected Draw (0) for {}x{}, got {}", w, h, root_out);
        std::process::exit(1);
    }

    // Find an opening column `c0` for First that holds a draw (`Second` cannot win after `c0`)
    let mut open_c = None;
    for c in 0..w {
        let m = landing(h, bottom(h, w), c);
        let next1 = after(bottom(h, w), m);
        // After First plays c, Second to move: Second must NOT win (value != 1)
        let o2 = solver.solve(0, m, next1).expect("solver aborted");
        if o2 != 1 {
            open_c = Some(c);
            break;
        }
    }
    let c0 = open_c.expect("no drawing opening move found");
    println!("First drawing opening column: {}", c0);

    let cfg = PlanConfig {
        try_steady: true,
        try_safe_pairs: true,
        try_pair_switch: true,
        try_duel_groups: true,
        try_handoff_exchange: true,
        max_duel_cols: 3,
        duel_cfg: DuelSolveConfig {
            allow_pair_exit: true,
            allow_switch_exit: true,
            max_nodes: 20_000,
            max_states: 120,
        },
    };

    let tree1 = extract_draw_dag(&mut solver, w, h, Some(c0), cfg);
    let tree2 = extract_draw_dag(&mut solver, w, h, None, cfg);
    println!(
        "Extracted certified DAGs for Draw {}x{}: FirstDraws={} entries, SecondDraws={} entries",
        w,
        h,
        tree1.entry_count(),
        tree2.entry_count()
    );

    let ns1 = format!("{}.FirstDraws", namespace);
    let ns2 = format!("{}.SecondDraws", namespace);
    let s1 = emit_dag_board_proof(&ns1, "holds", w, h, Some(c0), Polarity::Nu, &tree1, chunk_size);
    let s2 = emit_dag_board_proof(&ns2, "holds", w, h, None, Polarity::Nu, &tree2, chunk_size);
    let s2_body = s2.strip_prefix("import LeanC4PL.Soundness\n").unwrap_or(&s2);

    let full = format!(
        "{}\n{}\nnamespace {}\nopen Connect4 LeanC4PL\n\ntheorem {} : Draw {} {} :=\n  valid_to_Draw (c := {}) (by decide) (by decide) FirstDraws.holds SecondDraws.holds\n\nend {}\n",
        s1, s2_body, namespace, thm_name, w, h, c0, namespace
    );
    if let Some(parent) = Path::new(out_lean).parent() {
        fs::create_dir_all(parent).unwrap();
    }
    fs::write(out_lean, full).unwrap();
    println!("Wrote certified Draw {}x{} proof -> {}", w, h, out_lean);
}

fn extract_draw_dag(
    solver: &mut ExactSolver,
    w: u32,
    h: u32,
    open_col: Option<u32>,
    cfg: PlanConfig,
) -> DagTree {
    let root = match open_col {
        Some(c) => Goal::first(w, h, c, Polarity::Nu),
        None => Goal::second(w, h, Polarity::Nu),
    };
    let board = rows(h, h, w);
    let mut entries: Vec<(Mask, Mask, Mask, Mask, Vec<(u32, DagReply)>)> = Vec::new();
    let mut in_table: HashSet<Mask> = HashSet::new();
    let mut queue: Vec<(Mask, Mask, Mask)> = vec![(root.mine0, root.opp0, root.next0)];
    in_table.insert(root.mine0 + root.next0);

    let mut head = 0usize;
    while head < queue.len() {
        let (mine, opp, next) = queue[head];
        head += 1;
        let wins = winning(h, mine) & board;
        let mut replies = Vec::new();
        for c in 0..w {
            let m = landing(h, next, c);
            if m == 0 || (wins & after(next, m)) != 0 {
                continue;
            }
            let opp1 = opp | m;
            let next1 = after(next, m);
            // Pick a legal reply `d` that holds a draw (and prefers settled plans or already-in-table!)
            let mut chosen: Option<(u32, Option<C4Expr>)> = None;
            let mut fallback: Option<u32> = None;
            let mut in_tab_cand: Option<u32> = None;

            for d in 0..w {
                let r = landing(h, next1, d);
                if r == 0 {
                    continue;
                }
                let mine2 = mine | r;
                let next2 = after(next1, r);
                if four(h, mine2) {
                    continue;
                }
                // Check opponent cannot force win from `(opp1, mine2, next2)`
                if solver.solve(opp1, mine2, next2).expect("solver aborted") == 1 {
                    continue;
                }
                if fallback.is_none() {
                    fallback = Some(d);
                }
                let g2 = Goal::full_board(w, h, mine2, opp1, next2, Polarity::Nu);
                if let Some(expr) = synthesize_plan(&g2, cfg) {
                    chosen = Some((d, Some(expr)));
                    break;
                }
                let k2 = mine2 + next2;
                let mk2 = mirror_mask(h, w, mine2) + mirror_mask(h, w, next2);
                if in_table.contains(&k2) || in_table.contains(&mk2) {
                    in_tab_cand = Some(d);
                }
            }

            let (d, expr_opt) = match chosen {
                Some(x) => x,
                None => (in_tab_cand.or(fallback).expect("no drawing reply found!"), None),
            };
            if let Some(expr) = expr_opt {
                replies.push((c, DagReply::ToExpr(d, Box::new(expr))));
            } else {
                let r = landing(h, next1, d);
                let mine2 = mine | r;
                let next2 = after(next1, r);
                let k2 = mine2 + next2;
                let mk2 = mirror_mask(h, w, mine2) + mirror_mask(h, w, next2);
                if in_table.contains(&k2) {
                    replies.push((c, DagReply::ToTable(d)));
                } else if in_table.contains(&mk2) {
                    replies.push((c, DagReply::ToMirror(d)));
                } else {
                    in_table.insert(k2);
                    queue.push((mine2, opp1, next2));
                    replies.push((c, DagReply::ToTable(d)));
                }
            }
        }
        entries.push((mine + next, mine, opp, next, replies));
    }

    let tree = c4pl_miner::strategy::build_balanced_dag(&mut entries);
    assert!(
        typecheck(&C4Expr::Dag(tree.clone()), &root),
        "extracted draw DAG failed Rust typecheck!"
    );
    tree
}

fn emit_second_theorem(
    lean: &mut String,
    thm_name: &str,
    tbl_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    tbl: &[band::BandStateOut],
) {
    let (tree_code, all_name) = band::emit_band_tree_and_check(tbl_name, w, k, t, win, tbl);
    lean.push_str(&tree_code);
    let init_name = format!("{}_init", tbl_name);
    lean.push_str(&format!(
        "private theorem {} : checkStateMatch {} 0 0 0 0 0 (initCols {}) = true := by rfl\n\n",
        init_name, tbl_name, w
    ));
    let (prop_s, lemma_s) = if win {
        (format!("SecondWins {} ({} + 2 * m + {})", w, k, t), "band_secondWins_all")
    } else {
        (format!("¬FirstWins {} ({} + 2 * m + {})", w, k, t), "band_not_firstWins_all")
    };
    lean.push_str(&format!(
        "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (tbl := {}) (by decide) (checkBandSecond_intro {} {})\n\n",
        thm_name, prop_s, lemma_s, tbl_name, all_name, init_name
    ));
}

fn emit_first_theorem(
    lean: &mut String,
    thm_name: &str,
    tbl_name: &str,
    w: u32,
    k: u32,
    t: u32,
    win: bool,
    open_col: u32,
    tbl: &[band::BandStateOut],
) {
    let (tree_code, all_name) = band::emit_band_tree_and_check(tbl_name, w, k, t, win, tbl);
    lean.push_str(&tree_code);
    let init_name = format!("{}_init", tbl_name);
    lean.push_str(&format!(
        "private theorem {} : checkStateMatch {} 0 (2 ^ bit ({} + 3) {} 0) 0 0 0 ((initCols {}).set {} (.low 1) (by decide)) = true := by rfl\n\n",
        init_name, tbl_name, k, open_col, w, open_col
    ));
    let (prop_s, lemma_s) = if win {
        (format!("FirstWins {} ({} + 2 * m + {})", w, k, t), "band_firstWins_all")
    } else {
        (format!("¬SecondWins {} ({} + 2 * m + {})", w, k, t), "band_not_secondWins_all")
    };
    lean.push_str(&format!(
        "theorem {} : ∀ m, 2 ≤ m → {} :=\n  {} (c := {}) (tbl := {}) (by decide) (checkBandFirst_intro (by decide) {} {})\n\n",
        thm_name, prop_s, lemma_s, open_col, tbl_name, all_name, init_name
    ));
}

fn cmd_band_discover(args: &[String]) {
    let out_lean = args.first().expect("missing out_lean");
    let mut lean = String::new();
    lean.push_str("import LeanC4PL.Band\n\n");
    lean.push_str("set_option maxRecDepth 200000\n\n");
    lean.push_str("namespace LeanC4PL.Exports.InfiniteHeights\n");
    lean.push_str("open Connect4 LeanC4PL LeanC4PL.Band\n\n");

    let mut count = 0usize;

    // Probe parity-matched infinite-height families:
    // (label, thm_name, w, K, T, win, is_first_player, max_export_states, budget)
    let targets: &[(&str, &str, u32, u32, u32, bool, bool, usize, usize)] = &[
        // Even heights H = 2 + 2m (6, 8, 10, ...) via T=0 bottom-anchored symbolic band
        ("4x(2+2m+0) ¬FirstWins",  "not_firstWins_4_even_all",   4, 2, 0, false, false, 1000, 150_000),
        ("5x(2+2m+0) ¬FirstWins",  "not_firstWins_5_even_all",   5, 2, 0, false, false, 1000, 150_000),
        ("6x(2+2m+0) ¬FirstWins",  "not_firstWins_6_even_all",   6, 2, 0, false, false, 1000, 200_000),
        // Genuine TWO-ENDED (K >= 2, T >= 1) even & odd infinite-height bands
        ("4x(2+2m+1) ¬FirstWins",  "not_firstWins_4_odd_band",   4, 2, 1, false, false, 1000, 200_000),
        ("4x(2+2m+2) ¬FirstWins",  "not_firstWins_4_even_band",  4, 2, 2, false, false, 1000, 250_000),
        ("5x(2+2m+1) ¬FirstWins",  "not_firstWins_5_odd_band",   5, 2, 1, false, false, 1000, 200_000),
        // First-player parity-matched bands (K = 3 odd so First owns K-1 = 2 on opening col!)
        ("4x(3+2m+0) ¬SecondWins", "not_secondWins_4_odd_all",   4, 3, 0, false, true,  1000, 200_000),
        ("4x(3+2m+1) ¬SecondWins", "not_secondWins_4_even_band", 4, 3, 1, false, true,  1000, 200_000),
        ("4x(2+2m+1) ¬SecondWins", "not_secondWins_4_2_1_band",  4, 2, 1, false, true,  1000, 150_000),
        ("5x(3+2m+0) ¬SecondWins", "not_secondWins_5_odd_all",   5, 3, 0, false, true,  1000, 200_000),
        // Sanity check: 7x6 is FirstWins, so 7x(2+2m+0) ¬FirstWins MUST NOT solve!
        ("7x(2+2m+0) ¬FirstWins [sanity]", "sanity_7_2_0",       7, 2, 0, false, false, 0,    50_000),
    ];

    for &(label, thm_name, w, k, t, win, is_first, max_export, budget) in targets {
        let t0 = std::time::Instant::now();
        if is_first {
            let mut cols_try: Vec<u32> = (0..w).collect();
            cols_try.sort_by_key(|&c| (2 * c).abs_diff(w - 1));
            let found = cols_try
                .into_iter()
                .find_map(|c| band::solve_band_first(w, k, t, win, c, budget).map(|r| (c, r)));
            match found {
                Some((c, (tbl, nodes))) => {
                    println!(
                        "  SOLVED {} (open={}): {} states ({} nodes, {:.2}s)",
                        label, c, tbl.len(), nodes, t0.elapsed().as_secs_f64()
                    );
                    if max_export > 0 && tbl.len() <= max_export {
                        let tbl_name = format!("tbl_{}", thm_name);
                        emit_first_theorem(&mut lean, thm_name, &tbl_name, w, k, t, win, c, &tbl);
                        count += 1;
                    }
                }
                None => println!(
                    "  {}: unsolved in {} budget ({:.2}s)",
                    label, budget, t0.elapsed().as_secs_f64()
                ),
            }
        } else {
            match band::solve_band_second(w, k, t, win, budget) {
                Some((tbl, nodes)) => {
                    println!(
                        "  SOLVED {}: {} states ({} nodes, {:.2}s)",
                        label, tbl.len(), nodes, t0.elapsed().as_secs_f64()
                    );
                    if max_export > 0 && tbl.len() <= max_export {
                        let tbl_name = format!("tbl_{}", thm_name);
                        emit_second_theorem(&mut lean, thm_name, &tbl_name, w, k, t, win, &tbl);
                        count += 1;
                    }
                }
                None => println!(
                    "  {}: unsolved in {} budget ({:.2}s)",
                    label, budget, t0.elapsed().as_secs_f64()
                ),
            }
        }
    }

    lean.push_str("end LeanC4PL.Exports.InfiniteHeights\n");
    if let Some(p) = Path::new(out_lean).parent() {
        fs::create_dir_all(p).unwrap();
    }
    fs::write(out_lean, lean).unwrap();
    println!("Exported {} formally certified infinite-height theorems -> {}", count, out_lean);
}

