---
layout: page
title: LeetArch Leaderboard
permalink: /leetarch/
---

<style>
  .la {
    --bg: #ffffff;
    --paper: #fafaf9;
    --surface: #f4f4f5;
    --rule: #e4e4e7;
    --rule-strong: #a1a1aa;
    --ink: #111111;
    --ink-2: #3f3f46;
    --muted: #71717a;
    --opt: #0f766e;
    --dom: #71717a;
    --ok: #15803d;
    --bad: #b91c1c;
    font-family: -apple-system, BlinkMacSystemFont, "Helvetica Neue", "PingFang SC", "Noto Sans SC", sans-serif;
    color: var(--ink);
    line-height: 1.6;
    margin: 0.5rem 0 2.5rem;
  }
  .la * { box-sizing: border-box; }
  .la-mono {
    font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    font-variant-numeric: tabular-nums;
  }

  /* 1. Header & Intro */
  .la-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-end;
    gap: 1rem;
    border-top: 2px solid var(--ink);
    border-bottom: 1px solid var(--rule);
    padding: 1rem 0 0.85rem;
    margin-bottom: 1rem;
  }
  .la-title {
    margin: 0;
    font-family: Georgia, "Times New Roman", "Songti SC", serif;
    font-size: 1.65rem;
    font-weight: 700;
    letter-spacing: -0.02em;
    line-height: 1.15;
  }
  .la-head-right {
    display: flex;
    align-items: center;
    gap: 1rem;
    font-size: 0.8rem;
  }
  .la-head-right a {
    color: var(--ink-2);
    text-decoration: none;
    border-bottom: 1px solid var(--rule-strong);
  }
  .la-head-right a:hover { color: var(--ink); border-bottom-color: var(--ink); }
  .la-seg {
    display: inline-flex;
    border: 1px solid var(--rule-strong);
  }
  .la-seg button {
    border: none;
    background: transparent;
    color: var(--ink-2);
    padding: 0.22rem 0.58rem;
    font-size: 0.74rem;
    font-weight: 600;
    cursor: pointer;
  }
  .la-seg button.active {
    background: var(--ink);
    color: var(--bg);
  }
  .la-intro {
    font-size: 0.94rem;
    color: var(--ink-2);
    margin: 0 0 1.6rem;
    max-width: 760px;
  }

  /* Section header */
  .la-sec {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: baseline;
    gap: 0.75rem;
    margin: 1.75rem 0 0.6rem;
  }
  .la-sec h2 {
    margin: 0;
    font-size: 0.96rem;
    font-weight: 700;
    color: var(--ink);
  }
  .la-sec-meta {
    font-size: 0.76rem;
    color: var(--muted);
  }

  /* 2. Leaderboard Table */
  .la-table-wrap {
    overflow-x: auto;
    border-top: 1.5px solid var(--ink);
    border-bottom: 1.5px solid var(--ink);
    position: relative;
  }
  table.la-tbl {
    width: 100%;
    border-collapse: collapse;
    font-size: 0.82rem;
    margin: 0;
  }
  table.la-tbl th, table.la-tbl td {
    padding: 0.6rem 0.55rem;
    border-bottom: 1px solid var(--rule);
    text-align: right;
    white-space: nowrap;
    background: var(--bg);
  }
  table.la-tbl th {
    background: var(--paper);
    font-size: 0.7rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.03em;
    color: var(--muted);
    cursor: default;
    user-select: none;
  }
  table.la-tbl th[data-sort] { cursor: pointer; }
  table.la-tbl th[data-sort]:hover { color: var(--ink); }
  table.la-tbl th.sorted { color: var(--ink); }
  table.la-tbl th[data-prob] { text-decoration: underline dotted var(--rule-strong); text-underline-offset: 3px; }
  table.la-tbl th.l, table.la-tbl td.l { text-align: left; }
  table.la-tbl th.sticky-col, table.la-tbl td.sticky-col {
    position: sticky;
    left: 0;
    z-index: 2;
    box-shadow: 1px 0 0 var(--rule);
  }
  table.la-tbl tbody tr:last-child td { border-bottom: none; }
  table.la-tbl tbody tr:hover td { background: var(--surface); }
  table.la-tbl a { color: var(--ink); font-weight: 700; text-decoration: none; }
  table.la-tbl a:hover { color: var(--opt); text-decoration: underline; }
  .la-ref { display: block; font-size: 0.72rem; color: var(--muted); font-weight: 400; }
  .la-ac { color: var(--ok); font-weight: 700; font-size: 0.72rem; }
  .la-bad { color: var(--bad); font-weight: 700; font-size: 0.72rem; }
  .la-tbl-note {
    margin: 0.5rem 0 0;
    font-size: 0.75rem;
    color: var(--muted);
  }

  /* 3. Pareto Chart */
  .la-box {
    border: 1px solid var(--rule);
    background: var(--paper);
    padding: 0.9rem 1rem 0.7rem;
  }
  .la-box-note {
    font-size: 0.76rem;
    color: var(--muted);
    margin: 0 0 0.55rem;
  }
  .la-legend {
    display: flex;
    gap: 1.1rem;
    font-size: 0.74rem;
    color: var(--ink-2);
    margin-top: 0.4rem;
  }
  .la-legend span { display: inline-flex; align-items: center; gap: 0.35rem; }
  .la-dot { display: inline-block; width: 9px; height: 9px; border-radius: 50%; }
  .la-svg { width: 100%; height: auto; display: block; }
  .la-svg circle { cursor: pointer; }

  .la-tip {
    position: fixed;
    pointer-events: none;
    background: #111111;
    color: #ffffff;
    font-size: 0.74rem;
    line-height: 1.4;
    padding: 0.38rem 0.6rem;
    z-index: 9999;
    display: none;
    white-space: pre-line;
    max-width: 280px;
  }
  .la-foot {
    margin-top: 1.4rem;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    font-size: 0.76rem;
    color: var(--muted);
  }
  .la-foot code {
    background: var(--surface);
    color: var(--ink);
    padding: 0.18rem 0.42rem;
    font-size: 0.74rem;
  }
</style>

<div class="la">
  <header class="la-head">
    <h1 class="la-title">LeetArch <span style="font-weight:400;color:var(--muted);font-size:1.1rem;" id="la-ver">v1.0.0</span></h1>
    <div class="la-head-right">
      <a href="https://github.com/JachinShen/LeetArch" target="_blank" rel="noopener">GitHub</a>
      <a href="https://github.com/JachinShen/LeetArch/blob/main/leetarch_whitepaper.md" target="_blank" rel="noopener" data-i18n="wp">白皮书</a>
      <div class="la-seg">
        <button id="btn-zh" class="active">中文</button>
        <button id="btn-en">EN</button>
      </div>
    </div>
  </header>

  <!-- 1. Background -->
  <p class="la-intro" data-i18n="intro"></p>

  <!-- 2. Leaderboard Table -->
  <div class="la-sec">
    <h2 data-i18n="sec_lb"></h2>
    <div style="display:flex;align-items:center;gap:0.75rem;flex-wrap:wrap;">
      <span class="la-sec-meta" id="la-ctx"></span>
      <div class="la-seg" id="la-mode-seg" style="display:none;"></div>
    </div>
  </div>

  <div class="la-table-wrap">
    <table class="la-tbl">
      <thead>
        <tr>
          <th class="l" style="width:34px;">#</th>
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
  <p class="la-tbl-note" data-i18n="tbl_note"></p>

  <!-- 3. Pareto Frontier -->
  <div class="la-sec">
    <h2 data-i18n="sec_pareto"></h2>
    <div class="la-seg">
      <button id="x-params" class="active" data-i18n="xp"></button>
      <button id="x-cpu" data-i18n="xc"></button>
    </div>
  </div>

  <div class="la-box">
    <p class="la-box-note" data-i18n="pareto_note"></p>
    <svg id="svg-pareto" class="la-svg"></svg>
    <div class="la-legend">
      <span><i class="la-dot" style="background:var(--opt);"></i><span data-i18n="lg_opt"></span></span>
      <span><i class="la-dot" style="background:var(--dom);"></i><span data-i18n="lg_dom"></span></span>
    </div>
  </div>

  <footer class="la-foot">
    <div><span data-i18n="submit_hint"></span><code class="la-mono">python3 leetarch.py audit submissions/solution.py</code></div>
    <div id="la-updated"></div>
  </footer>
</div>

<div class="la-tip" id="la-tip"></div>

<script>
(function() {
  const REMOTE_URL = "https://raw.githubusercontent.com/JachinShen/LeetArch/main/leaderboard/leaderboard.json";
  const FALLBACK = {{ site.data.leetarch_leaderboard | jsonify }};
  const PROBLEMS = ["P01", "P02", "P03", "P04", "P05", "P06"];

  const PROB_DESC = {
    zh: {
      P01: "P01 · 进位加法",
      P02: "P02 · 算术表达式与括号优先级",
      P03: "P03 · 键值记忆与账本覆写",
      P04: "P04 · 结构化 JSON 生成",
      P05: "P05 · 闭环工具调用",
      P06: "P06 · 临时规则学习与内化"
    },
    en: {
      P01: "P01 · Carry Addition",
      P02: "P02 · Precedence Math",
      P03: "P03 · Key-Value Ledger",
      P04: "P04 · Schema JSON",
      P05: "P05 · Closed-Loop Tool",
      P06: "P06 · Fast Rule Distillation"
    }
  };

  const I18N = {
    zh: {
      wp: "白皮书",
      intro: "LeetArch 是一个在 CPU 上评测小型神经网络架构的在线判题平台。参赛者需要在 100 万参数和 4 MiB 权重限制内，完成算术、记忆、结构化输出、工具调用和规则学习等六项任务。六题等权计分，满分 100 分。",
      sec_lb: "排行榜",
      sec_pareto: "帕累托最优前沿",
      xp: "最大参数量",
      xc: "CPU 总耗时",
      pareto_note: "虚线连接帕累托最优模型：对于这些模型，没有其他模型能在资源开销和得分两项上都不差，且至少一项更好。",
      lg_opt: "帕累托最优",
      lg_dom: "被支配",
      th_model: "模型",
      th_score: "总分",
      th_params: "最大参数量",
      th_cpu: "CPU 总耗时 (s)",
      th_status: "状态",
      tbl_note: "说明：AC 表示评测正常完成，不代表答题正确。官方排名按总分降序、最大参数量升序、CPU 总耗时升序依次确定，切换表头排序不会改变官方名次。点击 P01–P06 表头可查看题名。",
      submit_hint: "本地校验后提 PR：",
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
      tip_rank: "官方名次",
      cat_baseline: "基线",
      cat_community: "社区",
      empty: "当前模式下暂无评测记录。"
    },
    en: {
      wp: "Whitepaper",
      intro: "LeetArch is an online judge for small neural network architectures running on CPUs. Submissions are limited to 1 million parameters and 4 MiB of weights. Six tasks cover arithmetic, memory, structured output, tool use, and rule learning. The overall score is the average of all six task scores, out of 100.",
      sec_lb: "Leaderboard",
      sec_pareto: "Pareto Frontier",
      xp: "Max Params",
      xc: "Total CPU",
      pareto_note: "The dashed line connects models for which no other model matches or improves both resource cost and score while improving at least one.",
      lg_opt: "Pareto-optimal",
      lg_dom: "Dominated",
      th_model: "Model",
      th_score: "Score",
      th_params: "Max Params",
      th_cpu: "Total CPU (s)",
      th_status: "Status",
      tbl_note: "Note: AC means evaluation completed without runtime/limit errors, not accuracy. Official rank breaks ties by lower max params, then lower total CPU time, and remains fixed when sorting by other columns.",
      submit_hint: "Verify & open a PR: ",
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
      tip_rank: "Official rank",
      cat_baseline: "Baseline",
      cat_community: "Community",
      empty: "No entries for this evaluation mode."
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
    const pad = 12;
    const rect = tip.getBoundingClientRect();
    let x = ev.clientX + pad;
    let y = ev.clientY + pad;
    if (x + rect.width > window.innerWidth - 8) x = Math.max(8, ev.clientX - rect.width - pad);
    if (y + rect.height > window.innerHeight - 8) y = Math.max(8, ev.clientY - rect.height - pad);
    tip.style.left = x + "px";
    tip.style.top = y + "px";
  }

  function hideTip() {
    if (!tipPinned) tip.style.display = "none";
  }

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
    // Pre-compute official rank by (total_score desc, max_params_used asc, total_cpu_sec asc)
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
    const ctx = [activeMode ? modeLabel(activeMode) : "", count + t("models_suffix")].filter(Boolean).join(" · ");
    document.getElementById("la-ctx").textContent = ctx;
  }

  function renderTable() {
    const wrapped = getActiveEntries();
    wrapped.sort((wa, wb) => {
      const av = getVal(wa.entry, sortKey);
      const bv = getVal(wb.entry, sortKey);
      if (sortKey === "name") return sortAsc ? av.localeCompare(bv) : bv.localeCompare(av);
      if (av === null && bv === null) return 0;
      if (av === null) return 1;
      if (bv === null) return -1;
      if (av !== bv) return sortAsc ? av - bv : bv - av;
      // Tie-break stably by official rank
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
      tbody.innerHTML = `<tr><td colspan="12" class="l" style="color:var(--muted);">${t("empty")}</td></tr>`;
      return;
    }

    tbody.innerHTML = wrapped.map(({ entry: e, rank }) => {
      const nameStr = e.name || "—";
      const nm = e.url ? `<a href="${e.url}" target="_blank" rel="noopener">${nameStr}</a>` : `<strong>${nameStr}</strong>`;
      const catLabel = e.category === "baseline" ? t("cat_baseline") : t("cat_community");
      const sub = [e.author || "—", catLabel].join(" · ");
      const cells = PROBLEMS.map(p => {
        const v = e.problem_scores && e.problem_scores[p];
        return `<td class="la-mono">${fmtScore(v)}</td>`;
      }).join("");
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
    const H = isNarrow ? 260 : 280;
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

    const pW = W - padL - padR;
    const pH = H - padT - padB;
    const maxX = Math.max(isP ? 280000 : 40, ...valid.map(w => w.entry[xAxis])) * 1.16;
    const maxY = Math.max(0.25, ...valid.map(w => w.entry.total_score)) * 1.32;
    const sx = v => padL + (v / maxX) * pW;
    const sy = v => padT + pH - (v / maxY) * pH;

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      const gx = padL + (pW * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 8}" y="${gy + 4}" text-anchor="end" font-size="${fsTick}" fill="#71717a" font-family="monospace">${((maxY * (4 - g)) / 4).toFixed(2)}</text>`;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="#e4e4e7"/>`;
      const xl = isP ? Math.round((maxX * g) / 4000) + "K" : ((maxX * g) / 4).toFixed(0) + "s";
      out += `<text x="${gx}" y="${padT + pH + 17}" text-anchor="middle" font-size="${fsTick}" fill="#71717a" font-family="monospace">${xl}</text>`;
    }
    out += `<line x1="${padL}" y1="${padT}" x2="${padL}" y2="${padT + pH}" stroke="#3f3f46"/>`;
    out += `<line x1="${padL}" y1="${padT + pH}" x2="${W - padR}" y2="${padT + pH}" stroke="#3f3f46"/>`;

    // Pareto frontier: group identical (x, y) coordinates so tied models share status & tooltip
    const groupMap = new Map();
    valid.forEach(({ entry: e, rank }) => {
      const x = e[xAxis], y = e.total_score;
      const key = `${x}|${y}`;
      if (!groupMap.has(key)) groupMap.set(key, { x, y, items: [] });
      groupMap.get(key).items.push({ e, rank });
    });

    const groups = Array.from(groupMap.values()).sort((a, b) => a.x - b.x || b.y - a.y);
    const frontier = [];
    let bestY = -Infinity;
    groups.forEach(g => {
      if (g.y > bestY) {
        g.isOpt = true;
        frontier.push(g);
        bestY = g.y;
      } else {
        g.isOpt = false;
      }
    });

    if (frontier.length > 1) {
      const poly = frontier.map(g => `${sx(g.x).toFixed(1)},${sy(g.y).toFixed(1)}`).join(" ");
      out += `<polyline points="${poly}" fill="none" stroke="#0f766e" stroke-width="1.6" stroke-dasharray="4 3"/>`;
    }

    // Collision-aware label placement (show labels for all points on desktop when <=10, otherwise Pareto only)
    const showAllLabels = !isNarrow && groups.length <= 10;
    const placedBoxes = [];
    const estWidth = str => str.length * (fsLbl * 0.62);
    const overlaps = (a, b) => !(a.x2 < b.x1 || a.x1 > b.x2 || a.y2 < b.y1 || a.y1 > b.y2);

    groups.forEach(g => {
      const cx = sx(g.x), cy = sy(g.y);
      const isOpt = g.isOpt;
      const col = isOpt ? "#0f766e" : "#71717a";
      const tipText = g.items.map(({ e, rank }) =>
        `${e.name} (#${rank}) · ${t("tip_score")}: ${fmtScore(g.y)} · ${t("tip_params")}: ${fmt(e.max_params_used)} · ${t("tip_cpu")}: ${fmtCpu(e.total_cpu_sec)}${isOpt ? " · " + t("tip_pareto") : ""}`
      ).join("\n");
      out += `<circle cx="${cx.toFixed(1)}" cy="${cy.toFixed(1)}" r="${isOpt ? 6.5 : 5}" fill="${col}" fill-opacity="${isOpt ? 1 : 0.72}" stroke="#ffffff" stroke-width="1.6" data-tip="${tipText.replace(/"/g, '&quot;')}"/>`;

      if (!showAllLabels && !isOpt) return;
      const firstLbl = g.items[0].e.name.replace(" (Baseline)", "");
      const lbl = g.items.length > 1 ? `${firstLbl} (+${g.items.length - 1})` : firstLbl;
      const tw = estWidth(lbl);
      const th = fsLbl + 4;
      const candidates = [
        { x: cx - tw - 10, y: cy - 9, anchor: "start", box: { x1: cx - tw - 12, x2: cx - 8, y1: cy - 9 - th, y2: cy - 5 } },
        { x: cx + 10, y: cy - 9, anchor: "start", box: { x1: cx + 8, x2: cx + tw + 12, y1: cy - 9 - th, y2: cy - 5 } },
        { x: cx + 10, y: cy + 16, anchor: "start", box: { x1: cx + 8, x2: cx + tw + 12, y1: cy + 4, y2: cy + 18 } },
        { x: cx - tw - 10, y: cy + 16, anchor: "start", box: { x1: cx - tw - 12, x2: cx - 8, y1: cy + 4, y2: cy + 18 } }
      ];
      let chosen = candidates.find(c =>
        c.box.x1 >= padL && c.box.x2 <= W - padR &&
        c.box.y1 >= padT - 4 && c.box.y2 <= padT + pH &&
        !placedBoxes.some(b => overlaps(b, c.box))
      );
      if (!chosen) {
        const c = candidates[1];
        const clampedX = Math.min(Math.max(padL + 2, c.x), W - padR - tw - 2);
        const clampedY = Math.max(padT + th, Math.min(padT + pH - 4, cy + 16));
        chosen = { x: clampedX, y: clampedY, box: { x1: clampedX, x2: clampedX + tw, y1: clampedY - th, y2: clampedY + 2 } };
      }
      placedBoxes.push(chosen.box);
      out += `<text x="${chosen.x.toFixed(1)}" y="${chosen.y.toFixed(1)}" font-size="${fsLbl}" font-weight="${isOpt ? 700 : 500}" fill="#111111">${lbl}</text>`;
    });

    out += `<text x="${padL + pW / 2}" y="${H - 6}" text-anchor="middle" font-size="${fsAxis}" fill="#52525b">${isP ? t("axis_p") : t("axis_c")}</text>`;
    out += `<text x="15" y="${padT + pH / 2}" text-anchor="middle" font-size="${fsAxis}" fill="#52525b" transform="rotate(-90 15 ${padT + pH / 2})">${t("axis_y")}</text>`;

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
