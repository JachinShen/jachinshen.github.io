---
layout: page
title: LeetArch Leaderboard
permalink: /leetarch/
---

<style>
  .la {
    --la-border: rgba(0, 0, 0, 0.12);
    --la-border-strong: rgba(0, 0, 0, 0.28);
    --la-subtle-bg: rgba(0, 0, 0, 0.025);
    --la-hover-bg: rgba(0, 0, 0, 0.04);
    --la-muted: #666;
    --la-opt: #0f766e;
    --la-dom: #8a8f98;
    --la-ok: #1a7f37;
    --la-bad: #cf222e;
    color: inherit;
    font-family: inherit;
    line-height: 1.65;
  }
  .la * { box-sizing: border-box; }
  .la-mono {
    font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    font-variant-numeric: tabular-nums;
  }

  /* Compact top bar: links + lang toggle (blends into theme below Jekyll's H1) */
  .la-topbar {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    padding-bottom: 0.85rem;
    margin-bottom: 1.5rem;
    border-bottom: 1px solid var(--la-border);
    font-size: 0.88em;
  }
  .la-topbar-links {
    display: flex;
    flex-wrap: wrap;
    gap: 1rem;
  }
  .la-topbar-links a {
    color: inherit;
    text-decoration: none;
    border-bottom: 1px solid var(--la-border-strong);
  }
  .la-topbar-links a:hover {
    color: var(--la-opt);
    border-bottom-color: var(--la-opt);
  }
  .la-seg {
    display: inline-flex;
    border: 1px solid var(--la-border-strong);
    border-radius: 3px;
    overflow: hidden;
  }
  .la-seg button {
    border: none;
    background: transparent;
    color: inherit;
    padding: 0.2rem 0.6rem;
    font-size: 0.8em;
    cursor: pointer;
  }
  .la-seg button.active {
    background: #222;
    color: #fff;
  }

  /* Sections */
  .la h2 {
    margin: 2rem 0 0.75rem;
    font-size: 1.25em;
    font-weight: 700;
    padding-bottom: 0.35rem;
    border-bottom: 1px solid var(--la-border);
  }
  .la h2.la-first { margin-top: 0; }
  .la p {
    margin: 0 0 0.85rem;
    font-size: 0.95em;
  }
  .la-sec-row {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    margin: 2rem 0 0.75rem;
    padding-bottom: 0.35rem;
    border-bottom: 1px solid var(--la-border);
  }
  .la-sec-row h2 {
    margin: 0;
    padding: 0;
    border: none;
  }
  .la-meta {
    font-size: 0.82em;
    color: var(--la-muted);
  }

  /* Compact specs list inside background */
  .la-specs {
    width: 100%;
    border-collapse: collapse;
    margin: 0.75rem 0 1.25rem;
    font-size: 0.88em;
  }
  .la-specs th, .la-specs td {
    padding: 0.45rem 0.65rem;
    border-bottom: 1px solid var(--la-border);
    text-align: left;
    vertical-align: top;
  }
  .la-specs th {
    width: 24%;
    font-weight: 600;
    color: var(--la-muted);
    background: var(--la-subtle-bg);
  }

  /* Leaderboard Table */
  .la-table-wrap {
    overflow-x: auto;
    border: 1px solid var(--la-border);
    border-radius: 3px;
  }
  table.la-tbl {
    width: 100%;
    border-collapse: collapse;
    font-size: 0.86em;
    margin: 0;
  }
  table.la-tbl th, table.la-tbl td {
    padding: 0.6rem 0.55rem;
    border-bottom: 1px solid var(--la-border);
    text-align: right;
    white-space: nowrap;
    background: #fff;
  }
  table.la-tbl th {
    background: var(--la-subtle-bg);
    font-size: 0.78em;
    font-weight: 600;
    color: var(--la-muted);
    cursor: default;
    user-select: none;
  }
  table.la-tbl th[data-sort] { cursor: pointer; }
  table.la-tbl th[data-sort]:hover { color: #111; }
  table.la-tbl th.sorted { color: #111; }
  table.la-tbl th[data-prob] {
    text-decoration: underline dotted var(--la-border-strong);
    text-underline-offset: 3px;
  }
  table.la-tbl th.l, table.la-tbl td.l { text-align: left; }
  table.la-tbl th.sticky-col, table.la-tbl td.sticky-col {
    position: sticky;
    left: 0;
    z-index: 2;
    box-shadow: 1px 0 0 var(--la-border);
  }
  table.la-tbl tbody tr:last-child td { border-bottom: none; }
  table.la-tbl tbody tr:hover td { background: var(--la-hover-bg); }
  table.la-tbl a { color: inherit; font-weight: 600; text-decoration: none; }
  table.la-tbl a:hover { color: var(--la-opt); text-decoration: underline; }
  .la-ref { display: block; font-size: 0.82em; color: var(--la-muted); font-weight: 400; }
  .la-ac { color: var(--la-ok); font-weight: 600; font-size: 0.85em; }
  .la-bad { color: var(--la-bad); font-weight: 600; font-size: 0.85em; }
  .la-caption {
    margin: 0.5rem 0 0;
    font-size: 0.82em;
    color: var(--la-muted);
  }

  /* Pareto Chart */
  .la-chart-box {
    border: 1px solid var(--la-border);
    border-radius: 3px;
    background: var(--la-subtle-bg);
    padding: 0.9rem 1rem 0.75rem;
  }
  .la-svg { width: 100%; height: auto; display: block; }
  .la-svg circle { cursor: pointer; }
  .la-legend {
    display: flex;
    flex-wrap: wrap;
    gap: 1.25rem;
    font-size: 0.82em;
    color: var(--la-muted);
    margin-top: 0.5rem;
  }
  .la-legend span { display: inline-flex; align-items: center; gap: 0.4rem; }
  .la-dot { display: inline-block; width: 9px; height: 9px; border-radius: 50%; }
  .la-line-swatch { display: inline-block; width: 18px; border-top: 2px solid var(--la-opt); }

  /* How to Participate */
  .la-steps {
    margin: 0.5rem 0 1rem;
    padding-left: 1.35rem;
    font-size: 0.93em;
  }
  .la-steps li { margin-bottom: 0.5rem; }
  .la-code {
    background: var(--la-subtle-bg);
    border: 1px solid var(--la-border);
    border-radius: 3px;
    padding: 0.75rem 0.95rem;
    font-size: 0.82em;
    overflow-x: auto;
    margin: 0.5rem 0 0.75rem;
    white-space: pre;
  }

  .la-tip {
    position: fixed;
    pointer-events: none;
    background: #222;
    color: #fff;
    font-size: 0.76em;
    line-height: 1.45;
    padding: 0.38rem 0.6rem;
    border-radius: 3px;
    z-index: 9999;
    display: none;
    white-space: pre-line;
    max-width: 300px;
  }
</style>

<div class="la">
  <div class="la-topbar">
    <div class="la-topbar-links">
      <a href="https://github.com/JachinShen/LeetArch" target="_blank" rel="noopener">GitHub</a>
      <a href="https://github.com/JachinShen/LeetArch/blob/main/leetarch_whitepaper.md" target="_blank" rel="noopener" data-i18n="link_wp"></a>
      <a href="https://github.com/JachinShen/LeetArch/blob/main/AGENT.md" target="_blank" rel="noopener">AGENT.md</a>
      <span class="la-meta" id="la-ver">v1.0.0</span>
    </div>
    <div class="la-seg">
      <button id="btn-zh" class="active">中文</button>
      <button id="btn-en">EN</button>
    </div>
  </div>

  <!-- 1. Background -->
  <h2 class="la-first" data-i18n="sec_bg"></h2>
  <p data-i18n="bg_p1"></p>
  <p data-i18n="bg_p2"></p>
  <table class="la-specs" id="la-specs"></table>

  <!-- 2. Leaderboard -->
  <div class="la-sec-row">
    <h2 data-i18n="sec_lb"></h2>
    <div style="display:flex;align-items:center;gap:0.75rem;flex-wrap:wrap;">
      <span class="la-meta" id="la-ctx"></span>
      <div class="la-seg" id="la-mode-seg" style="display:none;"></div>
    </div>
  </div>

  <div class="la-table-wrap">
    <table class="la-tbl">
      <thead>
        <tr>
          <th class="l" style="width:36px;">#</th>
          <th class="l sticky-col" data-sort="name" data-i18n="th_model"></th>
          <th data-sort="total_score" class="sorted" data-i18n="th_score"></th>
          <th data-sort="P01" data-prob="P01">P01</th>
          <th data-sort="P02" data-prob="P02">P02</th>
          <th data-sort="P03" data-prob="P03">P03</th>
          <th data-sort="P04" data-prob="P04">P04</th>
          <th data-sort="P05" data-prob="P05">P05</th>
          <th data-sort="P06" data-prob="P06">P06</th>
          <th data-sort="max_params_used" data-i18n="th_params"></th>
          <th data-sort="total_cpu_sec" data-i18n="th_cpu"></th>
          <th data-i18n="th_status"></th>
        </tr>
      </thead>
      <tbody id="la-tbody"></tbody>
    </table>
  </div>
  <p class="la-caption" data-i18n="tbl_note"></p>

  <!-- 3. Pareto Frontier -->
  <div class="la-sec-row">
    <h2 data-i18n="sec_pareto"></h2>
    <div class="la-seg">
      <button id="x-params" class="active" data-i18n="xp"></button>
      <button id="x-cpu" data-i18n="xc"></button>
    </div>
  </div>

  <div class="la-chart-box">
    <svg id="svg-pareto" class="la-svg"></svg>
    <div class="la-legend">
      <span><i class="la-line-swatch"></i><span data-i18n="lg_line"></span></span>
      <span><i class="la-dot" style="background:var(--la-opt);"></i><span data-i18n="lg_opt"></span></span>
      <span><i class="la-dot" style="background:var(--la-dom);"></i><span data-i18n="lg_dom"></span></span>
    </div>
  </div>
  <p class="la-caption" id="la-pareto-note"></p>

  <!-- 4. How to Participate -->
  <h2 data-i18n="sec_join"></h2>
  <p data-i18n="join_intro"></p>
  <ol class="la-steps" id="la-steps"></ol>
  <pre class="la-code la-mono" id="la-join-code"></pre>
  <p class="la-caption" id="la-updated"></p>
</div>

<div class="la-tip" id="la-tip"></div>

<script>
(function() {
  const REMOTE_URL = "https://raw.githubusercontent.com/JachinShen/LeetArch/main/leaderboard/leaderboard.json";
  const FALLBACK = {{ site.data.leetarch_leaderboard | jsonify }};
  const PROBLEMS = ["P01", "P02", "P03", "P04", "P05", "P06"];

  const PROB_DESC = {
    zh: {
      P01: "P01 · 进位加法（含 4 位数零样本外推）",
      P02: "P02 · 算术表达式、嵌套括号与一步方程",
      P03: "P03 · 多行键值账本与多次覆写擦除",
      P04: "P04 · 双语指令转严格多行 JSON（含 RLVR）",
      P05: "P05 · 两轮查库沙箱闭环与反事实分支",
      P06: "P06 · 临时新规即时遵循与百步无标签自蒸馏"
    },
    en: {
      P01: "P01 · Carry Addition (with 4-digit OOD)",
      P02: "P02 · Precedence Math & Linear Eq",
      P03: "P03 · Key-Value Ledger & Overwrites",
      P04: "P04 · Bilingual Schema JSON (with RLVR)",
      P05: "P05 · Two-Turn Closed-Loop Tool Use",
      P06: "P06 · Fast Rule Following & Self-Distillation"
    }
  };

  const I18N = {
    zh: {
      link_wp: "白皮书",
      sec_bg: "背景与评测协议",
      bg_p1: "大语言模型架构研究通常依赖昂贵的 GPU 集群和海量语料，困惑度（Perplexity）的微小变化也很难直接对应到真实的算法泛化能力。LeetArch 的目标是提供一个类似 LeetCode 的轻量级在线判题平台：任何开发者或 AI Coding Agent 都可以在普通笔记本 CPU 上，以分钟级闭环对比不同的小型神经网络架构。",
      bg_p2: "为了防止规则作弊并确保公平性，所有评测都在隔离无状态子进程中进行，输入输出使用带外定界原始字节流（不依赖分词器），正式提交还会对全部 256 个字节施加随机双射置换（Full-S₂₅₆ 盲测）并隐藏题号。",
      specs: [
        ["参数与权重上限", "≤ 1,000,000 标量，总字节数 ≤ 4 MiB（可常驻 CPU L2/L3 缓存）"],
        ["时间与内存限制", "训练 45s（Fast）/ 180s（Standard），推理 ≤ 20s，峰值内存 ≤ 2 GiB"],
        ["赛题与计分", "P01–P06 共六道确定性程序化 Verifier 赛题，等权算术平均，满分 100 分"],
        ["同分排位规则", "总分降序 → 最大参数量升序 → CPU 总耗时升序"]
      ],
      sec_lb: "排行榜",
      sec_pareto: "帕累托最优前沿",
      xp: "最大参数量",
      xc: "CPU 总耗时",
      lg_line: "帕累托前沿线",
      lg_opt: "帕累托最优（未被支配）",
      lg_dom: "被支配点（同分或更低分但开销更高）",
      th_model: "模型",
      th_score: "总分",
      th_params: "最大参数量",
      th_cpu: "CPU 总耗时 (s)",
      th_status: "状态",
      tbl_note: "AC 表示评测流程正常完成且未超限，不代表答题正确。切换表头排序不会改变官方名次（#）。悬停或点击 P01–P06 可查看具体题名。",
      mode_fast: "Fast 模式",
      mode_std: "Standard 模式",
      models_suffix: " 个模型",
      remote_src: "远程数据",
      local_src: "本地快照",
      axis_p: "最大参数量（越少越好）",
      axis_c: "CPU 总耗时 / 秒（越快越好）",
      axis_y: "总分 / 100",
      tip_score: "总分",
      tip_params: "最大参数量",
      tip_cpu: "CPU 总耗时",
      tip_pareto: "帕累托最优",
      tip_dom: "被支配",
      cat_baseline: "内置基线",
      cat_community: "社区提交",
      empty: "当前模式下暂无评测记录。",
      sec_join: "如何参与",
      join_intro: "框架对深度学习库没有绑定，可在题目环境内自由使用 NumPy、PyTorch (CPU)、JAX、tinygrad 或手写 C/Rust 扩展；提交仅需实现 Solution 接口并满足参数与沙箱约束。",
      steps: [
        "Fork JachinShen/LeetArch 仓库，并在 submissions/ 目录下新增你的架构文件（例如 submissions/alice_looped_tf.py）。",
        "实现 fit(env)、export_weights()、load_weights(weights) 与 predict_packed(prompts, max_new_bytes) 四个方法，确保导出参数 ≤ 1,000,000 且不依赖硬编码 ASCII 或正则/JSON 解析。",
        "本地先用 dev 诊断单题表现，再用 audit 做合规预检，最后用 submit 跑通盲测。",
        "发起 Pull Request（请勿修改 leetarch/、problems/、judge_config.json 与 workflow）。GitHub Actions 会自动在双核 CPU 上运行盲测并产出签名 scorecard.json。",
        "审核合入后，成绩会写入 leaderboard/leaderboard.json，本页面会自动同步展示。"
      ],
      join_code: `git clone https://github.com/JachinShen/LeetArch.git
cd LeetArch
pip install -r requirements.txt   # NixOS 用户可直接运行 nix develop

# 单题明文诊断 -> 合规预检 -> 全字节盲测
python3 leetarch.py dev --problem P04 --fast
python3 leetarch.py audit submissions/solution.py
python3 leetarch.py submit submissions/solution.py --fast`
    },
    en: {
      link_wp: "Whitepaper",
      sec_bg: "Background & Protocol",
      bg_p1: "LLM architecture research typically requires expensive GPU clusters and massive corpora, while small perplexity shifts rarely correlate cleanly with algorithmic generalization. LeetArch provides a lightweight, LeetCode-style online judge where developers and AI Coding Agents can benchmark compact neural architectures on ordinary CPUs in minutes.",
      bg_p2: "To prevent rule-based cheating and ensure fair comparisons, every submission runs inside an isolated stateless inference subprocess over out-of-band framed raw bytes (no external tokenizer). Official runs apply a secret bijective permutation across all 256 byte values (Full-S₂₅₆ blind cipher) and mask problem IDs.",
      specs: [
        ["Parameter & Size Cap", "≤ 1,000,000 scalars, ≤ 4 MiB total weights (L2/L3 cache resident)"],
        ["Time & Memory Limits", "Train 45s (Fast) / 180s (Standard), inference ≤ 20s, peak RSS ≤ 2 GiB"],
        ["Tasks & Scoring", "Six deterministic programmatic verifiers (P01–P06), equal-weight avg / 100"],
        ["Tie-Breaking", "Total score desc → max params asc → total CPU time asc"]
      ],
      sec_lb: "Leaderboard",
      sec_pareto: "Pareto Frontier",
      xp: "Max Params",
      xc: "Total CPU",
      lg_line: "Pareto frontier",
      lg_opt: "Pareto-optimal (non-dominated)",
      lg_dom: "Dominated (same/lower score at higher cost)",
      th_model: "Model",
      th_score: "Score",
      th_params: "Max Params",
      th_cpu: "Total CPU (s)",
      th_status: "Status",
      tbl_note: "AC means evaluation completed within limits, not task accuracy. Official rank (#) stays fixed when sorting by other columns. Hover or click P01–P06 headers for task names.",
      mode_fast: "Fast mode",
      mode_std: "Standard mode",
      models_suffix: " models",
      remote_src: "Remote data",
      local_src: "Local snapshot",
      axis_p: "Max parameters (lower is better)",
      axis_c: "Total CPU time / s (lower is better)",
      axis_y: "Total Score / 100",
      tip_score: "Score",
      tip_params: "Max Params",
      tip_cpu: "Total CPU",
      tip_pareto: "Pareto-optimal",
      tip_dom: "Dominated",
      cat_baseline: "Baseline",
      cat_community: "Community",
      empty: "No entries for this evaluation mode.",
      sec_join: "How to Participate",
      join_intro: "Submissions are framework-agnostic: you may use NumPy, PyTorch (CPU), JAX, tinygrad, or custom C/Rust kernels inside your Solution as long as exported weights stay within 1M parameters and pass the blind sandbox.",
      steps: [
        "Fork JachinShen/LeetArch and add your architecture file under submissions/ (e.g., submissions/alice_looped_tf.py).",
        "Implement fit(env), export_weights(), load_weights(weights), and predict_packed(prompts, max_new_bytes), keeping total exported scalars ≤ 1,000,000 without hardcoded ASCII rules or regex/JSON parsers.",
        "Use dev for plaintext diagnostics, audit for compliance checks, and submit for full blind evaluation locally.",
        "Open a Pull Request without modifying leetarch/, problems/, judge_config.json, or workflows. GitHub Actions automatically runs the blind judge and generates a signed scorecard.json.",
        "Once merged into leaderboard/leaderboard.json, results appear automatically on this page."
      ],
      join_code: `git clone https://github.com/JachinShen/LeetArch.git
cd LeetArch
pip install -r requirements.txt   # or run: nix develop (NixOS)

# Single-task diagnostic -> compliance audit -> blind submit
python3 leetarch.py dev --problem P04 --fast
python3 leetarch.py audit submissions/solution.py
python3 leetarch.py submit submissions/solution.py --fast`
    }
  };

  let lang = "zh", xAxis = "max_params_used", sortKey = "total_score", sortAsc = false;
  let allEntries = [], activeMode = null, sync = "local", updatedAt = "";
  let tipPinned = false;
  const tip = document.getElementById("la-tip");
  const t = k => I18N[lang][k];
  const fmt = n => typeof n === "number" && Number.isFinite(n) ? n.toLocaleString("en-US") : "—";
  const fmtScore = n => typeof n === "number" && Number.isFinite(n) ? n.toFixed(2) : "—";
  const fmtCpu = n => typeof n === "number" && Number.isFinite(n) ? n.toFixed(2) + "s" : "—";
  const fmtTime = iso => {
    if (!iso) return "";
    const d = new Date(iso);
    if (Number.isNaN(d.getTime())) return iso;
    const p = v => String(v).padStart(2, "0");
    return `${d.getUTCFullYear()}-${p(d.getUTCMonth() + 1)}-${p(d.getUTCDate())} ${p(d.getUTCHours())}:${p(d.getUTCMinutes())} UTC`;
  };

  function showTip(ev, text) {
    tip.textContent = text;
    tip.style.display = "block";
    const pad = 12, rect = tip.getBoundingClientRect();
    let x = ev.clientX + pad, y = ev.clientY + pad;
    if (x + rect.width > window.innerWidth - 8) x = Math.max(8, ev.clientX - rect.width - pad);
    if (y + rect.height > window.innerHeight - 8) y = Math.max(8, ev.clientY - rect.height - pad);
    tip.style.left = x + "px";
    tip.style.top = y + "px";
  }

  function hideTip() { if (!tipPinned) tip.style.display = "none"; }

  document.addEventListener("click", ev => {
    if (!ev.target.closest("circle[data-tip]") && !ev.target.closest("th[data-prob]")) {
      tipPinned = false;
      tip.style.display = "none";
    }
  });

  function modeLabel(m) {
    if (m === "submit-fast" || m === "fast") return t("mode_fast");
    if (m === "submit" || m === "standard") return t("mode_std");
    return m || "";
  }

  function getActiveEntries() {
    const filtered = activeMode ? allEntries.filter(e => (e.mode || "submit") === activeMode) : allEntries.slice();
    const acSorted = filtered.filter(e => e.status === "AC").slice().sort((a, b) => {
      const sd = Number(b.total_score ?? -1) - Number(a.total_score ?? -1);
      if (sd !== 0) return sd;
      const pd = Number(a.max_params_used ?? Infinity) - Number(b.max_params_used ?? Infinity);
      if (pd !== 0) return pd;
      return Number(a.total_cpu_sec ?? Infinity) - Number(b.total_cpu_sec ?? Infinity);
    });
    const rankMap = new Map();
    acSorted.forEach((e, idx) => rankMap.set(e, idx + 1));
    return filtered.map(e => ({ entry: e, rank: rankMap.get(e) ?? null }));
  }

  function getVal(e, k) {
    if (PROBLEMS.includes(k)) {
      const v = e.problem_scores && e.problem_scores[k];
      return typeof v === "number" && Number.isFinite(v) ? v : null;
    }
    if (k === "name") return String(e.name || "");
    const v = e[k];
    return typeof v === "number" && Number.isFinite(v) ? v : null;
  }

  function renderModeControls() {
    const modes = Array.from(new Set(allEntries.map(e => e.mode || "submit")));
    if (!activeMode || !modes.includes(activeMode)) activeMode = modes[0] || null;
    const seg = document.getElementById("la-mode-seg");
    if (modes.length > 1) {
      seg.style.display = "inline-flex";
      seg.innerHTML = modes.map(m => `<button data-mode="${m}" class="${m === activeMode ? 'active' : ''}">${modeLabel(m)}</button>`).join("");
      seg.querySelectorAll("button").forEach(b => b.addEventListener("click", () => {
        activeMode = b.getAttribute("data-mode");
        renderAll();
      }));
    } else {
      seg.style.display = "none";
    }
    const count = getActiveEntries().length;
    document.getElementById("la-ctx").textContent = [activeMode ? modeLabel(activeMode) : "", count + t("models_suffix")].filter(Boolean).join(" · ");
  }

  function renderTable() {
    const wrapped = getActiveEntries();
    wrapped.sort((wa, wb) => {
      const av = getVal(wa.entry, sortKey), bv = getVal(wb.entry, sortKey);
      if (sortKey === "name") return sortAsc ? av.localeCompare(bv) : bv.localeCompare(av);
      if (av === null && bv === null) return 0;
      if (av === null) return 1;
      if (bv === null) return -1;
      if (av !== bv) return sortAsc ? av - bv : bv - av;
      return (wa.rank ?? 1e9) - (wb.rank ?? 1e9);
    });

    document.querySelectorAll("table.la-tbl th[data-sort]").forEach(th => {
      const k = th.getAttribute("data-sort");
      const base = th.hasAttribute("data-i18n") ? t(th.getAttribute("data-i18n")) : k;
      const isSorted = k === sortKey;
      th.classList.toggle("sorted", isSorted);
      th.textContent = isSorted ? `${base} ${sortAsc ? "↑" : "↓"}` : base;
    });
    document.querySelectorAll("table.la-tbl th[data-prob]").forEach(th => {
      th.setAttribute("title", PROB_DESC[lang][th.getAttribute("data-prob")]);
    });

    const tbody = document.getElementById("la-tbody");
    if (!wrapped.length) {
      tbody.innerHTML = `<tr><td colspan="12" class="l" style="color:var(--la-muted);">${t("empty")}</td></tr>`;
      return;
    }

    tbody.innerHTML = wrapped.map(({ entry: e, rank }) => {
      const nm = e.url ? `<a href="${e.url}" target="_blank" rel="noopener">${e.name || "—"}</a>` : `<strong>${e.name || "—"}</strong>`;
      const catLabel = e.category === "baseline" ? t("cat_baseline") : t("cat_community");
      const sub = [e.author || "—", catLabel].join(" · ");
      const cells = PROBLEMS.map(p => `<td class="la-mono">${fmtScore(e.problem_scores && e.problem_scores[p])}</td>`).join("");
      const statusText = e.status || "—";
      const stCls = statusText === "AC" ? "la-ac" : "la-bad";
      return `<tr>
        <td class="l la-mono">${rank !== null ? rank : "—"}</td>
        <td class="l sticky-col">${nm}<span class="la-ref">${sub}</span></td>
        <td class="la-mono"><strong>${fmtScore(e.total_score)}</strong></td>
        ${cells}
        <td class="la-mono">${fmt(e.max_params_used)}</td>
        <td class="la-mono">${fmtCpu(e.total_cpu_sec)}</td>
        <td><span class="${stCls}">${statusText}</span></td>
      </tr>`;
    }).join("");
  }

  function renderPareto() {
    const svg = document.getElementById("svg-pareto");
    const isP = xAxis === "max_params_used";
    document.getElementById("x-params").classList.toggle("active", isP);
    document.getElementById("x-cpu").classList.toggle("active", !isP);

    const containerW = svg.parentElement.clientWidth || 720;
    const isNarrow = containerW < 520;
    const W = isNarrow ? 360 : 760;
    const H = isNarrow ? 260 : 290;
    const padL = isNarrow ? 60 : 62;
    const padR = isNarrow ? 20 : 36;
    const padT = 22;
    const padB = isNarrow ? 40 : 44;
    const fsTick = isNarrow ? 11 : 10;
    const fsAxis = isNarrow ? 11.5 : 11;
    const fsLbl = isNarrow ? 11 : 11;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);

    const valid = getActiveEntries().filter(({ entry: e }) =>
      e.status === "AC" &&
      typeof e[xAxis] === "number" && Number.isFinite(e[xAxis]) &&
      typeof e.total_score === "number" && Number.isFinite(e.total_score)
    );

    const pW = W - padL - padR, pH = H - padT - padB;
    const maxX = Math.max(isP ? 280000 : 40, ...valid.map(w => w.entry[xAxis])) * 1.15;
    const maxY = Math.max(0.25, ...valid.map(w => w.entry.total_score)) * 1.32;
    const sx = v => padL + (v / maxX) * pW;
    const sy = v => padT + pH - (v / maxY) * pH;

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      const gx = padL + (pW * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 8}" y="${gy + 4}" text-anchor="end" font-size="${fsTick}" fill="#666" font-family="monospace">${((maxY * (4 - g)) / 4).toFixed(2)}</text>`;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="#e4e4e7"/>`;
      const xl = isP ? Math.round((maxX * g) / 4000) + "K" : ((maxX * g) / 4).toFixed(0) + "s";
      out += `<text x="${gx}" y="${padT + pH + 17}" text-anchor="middle" font-size="${fsTick}" fill="#666" font-family="monospace">${xl}</text>`;
    }
    out += `<line x1="${padL}" y1="${padT}" x2="${padL}" y2="${padT + pH}" stroke="#333"/>`;
    out += `<line x1="${padL}" y1="${padT + pH}" x2="${W - padR}" y2="${padT + pH}" stroke="#333"/>`;

    // Group identical (x, y) coordinates
    const groupMap = new Map();
    valid.forEach(({ entry: e, rank }) => {
      const x = e[xAxis], y = e.total_score, key = `${x}|${y}`;
      if (!groupMap.has(key)) groupMap.set(key, { x, y, items: [] });
      groupMap.get(key).items.push({ e, rank });
    });

    const groups = Array.from(groupMap.values()).sort((a, b) => a.x - b.x || b.y - a.y);
    const frontier = [];
    let bestY = -Infinity;
    groups.forEach(g => {
      if (g.y > bestY) { g.isOpt = true; frontier.push(g); bestY = g.y; }
      else g.isOpt = false;
    });

    const domGroups = groups.filter(g => !g.isOpt);
    const noteEl = document.getElementById("la-pareto-note");
    if (domGroups.length > 0 && frontier.length > 0) {
      const dg = domGroups[0];
      const dominator = frontier.filter(f => f.x <= dg.x && f.y >= dg.y).slice(-1)[0];
      if (dominator) {
        const dName = dg.items[0].e.name.replace(" (Baseline)", "");
        const fName = dominator.items[0].e.name.replace(" (Baseline)", "");
        const dCost = isP ? fmt(dg.x) : fmtCpu(dg.x);
        const fCost = isP ? fmt(dominator.x) : fmtCpu(dominator.x);
        noteEl.textContent = lang === "zh"
          ? `灰点说明：实线上的点在当前视角下没有被其他模型同时超越。例如 ${dName}（${fmtScore(dg.y)} 分，${dCost}）被 ${fName}（${fmtScore(dominator.y)} 分，${fCost}）支配，因此显示为灰色。`
          : `Gray points are dominated: e.g. ${dName} (${fmtScore(dg.y)}, ${dCost}) is matched or beaten by ${fName} (${fmtScore(dominator.y)}, ${fCost}) on the current axis.`;
      } else {
        noteEl.textContent = "";
      }
    } else {
      noteEl.textContent = lang === "zh"
        ? "当前视角下所有模型均位于帕累托前沿上。"
        : "All models are currently on the Pareto frontier under this axis.";
    }

    // Clear solid stepped Pareto frontier curve extended to the right edge
    if (frontier.length > 0) {
      let d = `M ${sx(frontier[0].x).toFixed(1)} ${sy(frontier[0].y).toFixed(1)}`;
      for (let i = 1; i < frontier.length; i++) {
        const px = sx(frontier[i].x).toFixed(1);
        const pyPrev = sy(frontier[i - 1].y).toFixed(1);
        const py = sy(frontier[i].y).toFixed(1);
        d += ` L ${px} ${pyPrev} L ${px} ${py}`;
      }
      d += ` L ${(W - padR).toFixed(1)} ${sy(frontier[frontier.length - 1].y).toFixed(1)}`;
      out += `<path d="${d}" fill="none" stroke="#0f766e" stroke-width="2" stroke-linejoin="round"/>`;
    }

    const showAllLabels = !isNarrow && groups.length <= 10;
    const placedBoxes = [];
    const estWidth = str => str.length * (fsLbl * 0.62);
    const overlaps = (a, b) => !(a.x2 < b.x1 || a.x1 > b.x2 || a.y2 < b.y1 || a.y1 > b.y2);

    groups.forEach(g => {
      const cx = sx(g.x), cy = sy(g.y);
      const isOpt = g.isOpt;
      const col = isOpt ? "#0f766e" : "#8a8f98";
      const tipText = g.items.map(({ e, rank }) =>
        `${e.name} (#${rank}) · ${t("tip_score")}: ${fmtScore(g.y)} · ${t("tip_params")}: ${fmt(e.max_params_used)} · ${t("tip_cpu")}: ${fmtCpu(e.total_cpu_sec)} · ${isOpt ? t("tip_pareto") : t("tip_dom")}`
      ).join("\n");
      out += `<circle cx="${cx.toFixed(1)}" cy="${cy.toFixed(1)}" r="${isOpt ? 6.5 : 5.5}" fill="${col}" fill-opacity="${isOpt ? 1 : 0.85}" stroke="#ffffff" stroke-width="1.6" data-tip="${tipText.replace(/"/g, '&quot;')}"/>`;

      if (!showAllLabels && !isOpt) return;
      const firstLbl = g.items[0].e.name.replace(" (Baseline)", "");
      const lbl = g.items.length > 1 ? `${firstLbl} (+${g.items.length - 1})` : firstLbl;
      const tw = estWidth(lbl), th = fsLbl + 4;
      const candidates = [
        { x: cx - tw - 10, y: cy - 10, box: { x1: cx - tw - 12, x2: cx - 8, y1: cy - 10 - th, y2: cy - 6 } },
        { x: cx + 10, y: cy - 10, box: { x1: cx + 8, x2: cx + tw + 12, y1: cy - 10 - th, y2: cy - 6 } },
        { x: cx + 10, y: cy + 18, box: { x1: cx + 8, x2: cx + tw + 12, y1: cy + 6, y2: cy + 20 } },
        { x: cx - tw - 10, y: cy + 18, box: { x1: cx - tw - 12, x2: cx - 8, y1: cy + 6, y2: cy + 20 } }
      ];
      let chosen = candidates.find(c =>
        c.box.x1 >= padL && c.box.x2 <= W - padR &&
        c.box.y1 >= padT - 4 && c.box.y2 <= padT + pH &&
        !placedBoxes.some(b => overlaps(b, c.box))
      );
      if (!chosen) {
        const c = candidates[1];
        const clampedX = Math.min(Math.max(padL + 2, c.x), W - padR - tw - 2);
        const clampedY = Math.max(padT + th, Math.min(padT + pH - 4, cy + 18));
        chosen = { x: clampedX, y: clampedY, box: { x1: clampedX, x2: clampedX + tw, y1: clampedY - th, y2: clampedY + 2 } };
      }
      placedBoxes.push(chosen.box);
      out += `<text x="${chosen.x.toFixed(1)}" y="${chosen.y.toFixed(1)}" font-size="${fsLbl}" font-weight="${isOpt ? 700 : 500}" fill="${isOpt ? '#111' : '#555'}">${lbl}</text>`;
    });

    out += `<text x="${padL + pW / 2}" y="${H - 6}" text-anchor="middle" font-size="${fsAxis}" fill="#555">${isP ? t("axis_p") : t("axis_c")}</text>`;
    out += `<text x="15" y="${padT + pH / 2}" text-anchor="middle" font-size="${fsAxis}" fill="#555" transform="rotate(-90 15 ${padT + pH / 2})">${t("axis_y")}</text>`;

    svg.innerHTML = out;
    svg.querySelectorAll("circle[data-tip]").forEach(node => {
      node.addEventListener("mousemove", ev => showTip(ev, node.getAttribute("data-tip")));
      node.addEventListener("mouseleave", hideTip);
      node.addEventListener("click", ev => {
        ev.stopPropagation();
        tipPinned = true;
        showTip(ev, node.getAttribute("data-tip"));
      });
    });
  }

  function renderAll() {
    document.querySelectorAll("[data-i18n]").forEach(el => {
      const k = el.getAttribute("data-i18n");
      if (I18N[lang][k]) el.textContent = I18N[lang][k];
    });
    document.getElementById("btn-zh").classList.toggle("active", lang === "zh");
    document.getElementById("btn-en").classList.toggle("active", lang === "en");

    document.getElementById("la-specs").innerHTML = I18N[lang].specs.map(([k, v]) =>
      `<tr><th>${k}</th><td>${v}</td></tr>`
    ).join("");
    document.getElementById("la-steps").innerHTML = I18N[lang].steps.map(s => `<li>${s}</li>`).join("");
    document.getElementById("la-join-code").textContent = I18N[lang].join_code;

    renderModeControls();
    renderTable();
    renderPareto();
    const parts = [sync === "remote" ? t("remote_src") : t("local_src")];
    if (updatedAt) parts.push(fmtTime(updatedAt));
    document.getElementById("la-updated").textContent = parts.join(" · ");
  }

  function apply(data, s) {
    allEntries = Array.isArray(data && data.entries) ? data.entries : [];
    sync = s;
    updatedAt = (data && data.updated_at) || "";
    if (data && data.version) document.getElementById("la-ver").textContent = "v" + data.version;
    renderAll();
  }

  document.getElementById("btn-zh").addEventListener("click", () => { lang = "zh"; renderAll(); });
  document.getElementById("btn-en").addEventListener("click", () => { lang = "en"; renderAll(); });
  document.getElementById("x-params").addEventListener("click", () => { xAxis = "max_params_used"; renderPareto(); });
  document.getElementById("x-cpu").addEventListener("click", () => { xAxis = "total_cpu_sec"; renderPareto(); });
  document.querySelectorAll("table.la-tbl th[data-sort]").forEach(th => th.addEventListener("click", () => {
    const k = th.getAttribute("data-sort");
    if (sortKey === k) sortAsc = !sortAsc;
    else { sortKey = k; sortAsc = (k === "max_params_used" || k === "total_cpu_sec" || k === "name"); }
    renderTable();
  }));
  document.querySelectorAll("table.la-tbl th[data-prob]").forEach(th => th.addEventListener("click", ev => {
    ev.stopPropagation();
    tipPinned = true;
    showTip(ev, PROB_DESC[lang][th.getAttribute("data-prob")]);
  }));
  window.addEventListener("resize", renderPareto);

  if (FALLBACK && Array.isArray(FALLBACK.entries)) apply(FALLBACK, "local");
  else renderAll();

  fetch(REMOTE_URL, { cache: "no-store" })
    .then(r => { if (!r.ok) throw new Error(); return r.json(); })
    .then(d => apply(d, "remote"))
    .catch(() => {});
})();
</script>
