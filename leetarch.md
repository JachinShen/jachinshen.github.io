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
    --c1: #0f766e;
    --c2: #1d4ed8;
    --c3: #c2410c;
    --c4: #44403c;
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

  /* 1. Header & Background */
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
    padding: 0.22rem 0.55rem;
    font-size: 0.74rem;
    font-weight: 600;
    cursor: pointer;
  }
  .la-seg button.active {
    background: var(--ink);
    color: var(--bg);
  }

  .la-intro {
    font-size: 0.92rem;
    color: var(--ink-2);
    margin: 0 0 1.75rem;
    max-width: 780px;
  }

  /* Section heading */
  .la-sec {
    display: flex;
    justify-content: space-between;
    align-items: baseline;
    gap: 0.75rem;
    margin: 1.8rem 0 0.65rem;
  }
  .la-sec h2 {
    margin: 0;
    font-size: 0.95rem;
    font-weight: 700;
    letter-spacing: 0.01em;
    color: var(--ink);
  }
  .la-sec-meta {
    font-size: 0.74rem;
    color: var(--muted);
  }

  /* 2. Leaderboard Table */
  .la-table-wrap {
    overflow-x: auto;
    border-top: 1.5px solid var(--ink);
    border-bottom: 1.5px solid var(--ink);
  }
  table.la-tbl {
    width: 100%;
    border-collapse: collapse;
    font-size: 0.82rem;
    margin: 0;
  }
  table.la-tbl th, table.la-tbl td {
    padding: 0.62rem 0.55rem;
    border-bottom: 1px solid var(--rule);
    text-align: right;
    white-space: nowrap;
  }
  table.la-tbl th.l, table.la-tbl td.l { text-align: left; }
  table.la-tbl th {
    font-size: 0.7rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.04em;
    color: var(--muted);
    background: var(--paper);
    cursor: pointer;
    user-select: none;
  }
  table.la-tbl th.sorted { color: var(--ink); text-decoration: underline; text-underline-offset: 3px; }
  table.la-tbl tbody tr:last-child td { border-bottom: none; }
  table.la-tbl tbody tr:hover { background: var(--surface); }
  table.la-tbl a { color: var(--ink); font-weight: 700; text-decoration: none; }
  table.la-tbl a:hover { color: var(--c1); text-decoration: underline; }
  .la-ref { display: block; font-size: 0.72rem; color: var(--muted); font-weight: 400; }
  .la-ac { color: var(--ok); font-weight: 700; font-size: 0.72rem; }
  .la-bad { color: var(--bad); font-weight: 700; font-size: 0.72rem; }

  /* 3. Pareto Chart */
  .la-box {
    border: 1px solid var(--rule);
    background: var(--paper);
    padding: 0.9rem 1rem 0.7rem;
  }
  .la-box-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.5rem;
    margin-bottom: 0.55rem;
  }
  .la-box-note {
    font-size: 0.74rem;
    color: var(--muted);
  }
  .la-svg { width: 100%; height: auto; display: block; }

  .la-tip {
    position: fixed;
    pointer-events: none;
    background: #111111;
    color: #ffffff;
    font-size: 0.72rem;
    padding: 0.32rem 0.55rem;
    z-index: 9999;
    display: none;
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
  <p class="la-intro" data-i18n="intro">
    LeetArch 是面向无显卡 CPU 环境与 AI Coding Agent 的神经网络架构在线判题基准（Online Judge）。所有提交仅受一条 <strong>&le; 1,000,000 参数（&le; 4 MiB 权重）</strong>硬红线约束，在隔离无状态子进程与全 256 字节双射置换盲测（Full-S<sub>256</sub>）下完成 P01–P06 六道确定性可验证赛题，总分为六题等权算术平均（0–100）。
  </p>

  <!-- 2. Leaderboard Table -->
  <div class="la-sec">
    <h2 data-i18n="sec_lb">Leaderboard</h2>
    <span class="la-sec-meta" id="la-sync"></span>
  </div>

  <div class="la-table-wrap">
    <table class="la-tbl">
      <thead>
        <tr>
          <th class="l" style="width:32px;">#</th>
          <th class="l" data-sort="name" data-i18n="th_model">模型</th>
          <th data-sort="total_score" class="sorted" data-i18n="th_score">总分</th>
          <th data-sort="P01">P01</th><th data-sort="P02">P02</th><th data-sort="P03">P03</th>
          <th data-sort="P04">P04</th><th data-sort="P05">P05</th><th data-sort="P06">P06</th>
          <th data-sort="max_params_used" data-i18n="th_params">参数量</th>
          <th data-sort="total_cpu_sec">CPU</th>
          <th data-i18n="th_status">状态</th>
        </tr>
      </thead>
      <tbody id="la-tbody"></tbody>
    </table>
  </div>

  <!-- 3. Pareto Frontier Visualization -->
  <div class="la-sec">
    <h2 data-i18n="sec_pareto">帕累托最优前沿</h2>
    <div class="la-seg">
      <button id="x-params" class="active" data-i18n="xp">参数量</button>
      <button id="x-cpu" data-i18n="xc">CPU 耗时</button>
    </div>
  </div>

  <div class="la-box">
    <div class="la-box-head">
      <span class="la-box-note" data-i18n="pareto_note">虚线连接帕累托最优架构（更低资源开销下取得更高综合得分），越靠左上越优。</span>
    </div>
    <svg id="svg-pareto" class="la-svg" viewBox="0 0 760 280"></svg>
  </div>

  <footer class="la-foot">
    <div><span data-i18n="submit_hint">提交：</span><code class="la-mono">python3 leetarch.py audit submissions/solution.py</code></div>
    <div id="la-updated"></div>
  </footer>
</div>

<div class="la-tip" id="la-tip"></div>

<script>
(function() {
  const REMOTE_URL = "https://raw.githubusercontent.com/JachinShen/LeetArch/main/leaderboard/leaderboard.json";
  const FALLBACK = {{ site.data.leetarch_leaderboard | jsonify }};
  const PROBLEMS = ["P01", "P02", "P03", "P04", "P05", "P06"];
  const COLORS = ["#0f766e", "#1d4ed8", "#c2410c", "#44403c"];
  const CLASSIC = {
    "RoPE-Transformer (Baseline)": "Llama / GPT-NeoX",
    "MinGRU (Baseline)": "MinGRU / Mamba-RWKV",
    "Dilated-Conv (Baseline)": "WaveNet / ByteNet"
  };

  const I18N = {
    zh: {
      wp: "白皮书",
      intro: "LeetArch 是面向无显卡 CPU 环境与 AI Coding Agent 的神经网络架构在线判题基准（Online Judge）。所有提交仅受一条 ≤ 1,000,000 参数（≤ 4 MiB 权重）硬红线约束，在隔离无状态子进程与全 256 字节双射置换盲测（Full-S₂₅₆）下完成 P01–P06 六道确定性可验证赛题，总分为六题等权算术平均（0–100）。",
      sec_lb: "Leaderboard",
      sec_pareto: "帕累托最优前沿",
      xp: "参数量",
      xc: "CPU 耗时",
      pareto_note: "虚线连接帕累托最优架构（更低资源开销下取得更高综合得分），越靠左上越优。",
      th_model: "模型",
      th_score: "总分",
      th_params: "参数量",
      th_status: "状态",
      submit_hint: "本地校验后提 PR：",
      live: "实时同步",
      local: "本地快照",
      upd: "更新：",
      axis_p: "参数量（越少越好）",
      axis_c: "CPU 耗时 / 秒（越快越好）",
      axis_y: "综合得分 / 100"
    },
    en: {
      wp: "Whitepaper",
      intro: "LeetArch is an online judge benchmark for neural architecture design on CPU-only environments and autonomous AI Coding Agents. Every submission faces a single hard cap of ≤ 1,000,000 parameters (≤ 4 MiB weights), evaluated inside an isolated stateless subprocess under a Full-S₂₅₆ bijective byte cipher across six deterministic problems (P01–P06), scored by equal-weight average (0–100).",
      sec_lb: "Leaderboard",
      sec_pareto: "Pareto Frontier",
      xp: "Params",
      xc: "CPU Time",
      pareto_note: "Dashed line marks the Pareto-optimal frontier (higher score at lower resource cost). Top-left is better.",
      th_model: "Model",
      th_score: "Score",
      th_params: "Params",
      th_status: "Status",
      submit_hint: "Verify & open a PR: ",
      live: "Live",
      local: "Snapshot",
      upd: "Updated: ",
      axis_p: "Parameters (lower is better)",
      axis_c: "CPU Time / s (lower is better)",
      axis_y: "Total Score / 100"
    }
  };

  let lang = "zh", xAxis = "max_params_used", sortKey = "total_score", sortAsc = false;
  let entries = [], sync = "local", updatedAt = "";
  const tip = document.getElementById("la-tip");
  const short = n => String(n || "").replace(" (Baseline)", "");
  const fmt = n => typeof n === "number" ? n.toLocaleString("en-US") : "-";
  const t = k => I18N[lang][k];

  function getV(e, k) {
    if (PROBLEMS.includes(k)) return Number((e.problem_scores && e.problem_scores[k]) || 0);
    return k === "name" ? String(e.name || "") : Number(e[k] || 0);
  }

  function renderTable() {
    const rows = entries.slice().sort((a, b) => {
      const av = getV(a, sortKey), bv = getV(b, sortKey);
      if (sortKey === "name") return sortAsc ? av.localeCompare(bv) : bv.localeCompare(av);
      if (av !== bv) return sortAsc ? av - bv : bv - av;
      if (a.total_score !== b.total_score) return b.total_score - a.total_score;
      return a.max_params_used - b.max_params_used;
    });
    document.querySelectorAll("table.la-tbl th[data-sort]").forEach(th =>
      th.classList.toggle("sorted", th.getAttribute("data-sort") === sortKey)
    );
    document.getElementById("la-tbody").innerHTML = rows.map((e, i) => {
      const nm = e.url ? `<a href="${e.url}" target="_blank" rel="noopener">${short(e.name)}</a>` : `<strong>${short(e.name)}</strong>`;
      const ref = CLASSIC[e.name] || e.author || "";
      const cells = PROBLEMS.map(p => `<td class="la-mono">${Number((e.problem_scores && e.problem_scores[p]) || 0).toFixed(2)}</td>`).join("");
      const st = e.status === "AC" ? "la-ac" : "la-bad";
      return `<tr>
        <td class="l la-mono">${i + 1}</td>
        <td class="l">${nm}${ref ? `<span class="la-ref">${ref}</span>` : ""}</td>
        <td class="la-mono"><strong>${Number(e.total_score || 0).toFixed(2)}</strong></td>
        ${cells}
        <td class="la-mono">${fmt(e.max_params_used)}</td>
        <td class="la-mono">${Number(e.total_cpu_sec || 0).toFixed(2)}s</td>
        <td><span class="${st}">${e.status || "AC"}</span></td>
      </tr>`;
    }).join("");
  }

  function renderPareto() {
    const svg = document.getElementById("svg-pareto");
    const isP = xAxis === "max_params_used";
    document.getElementById("x-params").classList.toggle("active", isP);
    document.getElementById("x-cpu").classList.toggle("active", !isP);

    const W = 760, H = 280, padL = 62, padR = 36, padT = 22, padB = 42;
    const pW = W - padL - padR, pH = H - padT - padB;
    const maxX = Math.max(isP ? 280000 : 40, ...entries.map(e => Number(e[xAxis] || 0))) * 1.15;
    const maxY = Math.max(0.5, ...entries.map(e => Number(e.total_score || 0))) * 1.3;
    const sx = v => padL + (v / maxX) * pW;
    const sy = v => padT + pH - (v / maxY) * pH;

    let out = "";
    // Subtle ideal quadrant shading (top-left)
    out += `<rect x="${padL}" y="${padT}" width="${pW * 0.4}" height="${pH * 0.4}" fill="#0f766e" fill-opacity="0.04"/>`;

    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      const gx = padL + (pW * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 8}" y="${gy + 3.5}" text-anchor="end" font-size="10" fill="#71717a" font-family="monospace">${((maxY * (4 - g)) / 4).toFixed(2)}</text>`;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="#e4e4e7"/>`;
      const xl = isP ? Math.round((maxX * g) / 4000) + "K" : ((maxX * g) / 4).toFixed(0) + "s";
      out += `<text x="${gx}" y="${padT + pH + 17}" text-anchor="middle" font-size="10" fill="#71717a" font-family="monospace">${xl}</text>`;
    }
    out += `<line x1="${padL}" y1="${padT}" x2="${padL}" y2="${padT + pH}" stroke="#3f3f46"/>`;
    out += `<line x1="${padL}" y1="${padT + pH}" x2="${W - padR}" y2="${padT + pH}" stroke="#3f3f46"/>`;

    // Compute Pareto frontier: sort by x asc, y desc; keep strictly increasing y
    const pts = entries.map((e, i) => ({ x: Number(e[xAxis] || 0), y: Number(e.total_score || 0), e, i }))
      .sort((a, b) => a.x - b.x || b.y - a.y);
    const frontier = [];
    let bestY = -1;
    pts.forEach(p => { if (p.y > bestY) { frontier.push(p); bestY = p.y; } });
    const frontierSet = new Set(frontier.map(p => p.e.name));

    if (frontier.length > 1) {
      const poly = frontier.map(p => `${sx(p.x).toFixed(1)},${sy(p.y).toFixed(1)}`).join(" ");
      out += `<polyline points="${poly}" fill="none" stroke="#0f766e" stroke-width="1.5" stroke-dasharray="4 3"/>`;
    }

    pts.forEach(p => {
      const cx = sx(p.x), cy = sy(p.y);
      const isOpt = frontierSet.has(p.e.name);
      const col = COLORS[p.i % COLORS.length];
      const ht = `${p.e.name} · ${p.y.toFixed(2)} pts · ${fmt(p.e.max_params_used)} params · ${Number(p.e.total_cpu_sec).toFixed(2)}s${isOpt ? " (Pareto)" : ""}`;
      out += `<circle cx="${cx.toFixed(1)}" cy="${cy.toFixed(1)}" r="${isOpt ? 7 : 5.5}" fill="${col}" fill-opacity="${isOpt ? 1 : 0.65}" stroke="#ffffff" stroke-width="1.8" data-tip="${ht}"/>`;
      out += `<text x="${(cx + 10).toFixed(1)}" y="${(cy - 8).toFixed(1)}" font-size="11" font-weight="${isOpt ? 700 : 500}" fill="#111111">${short(p.e.name)}</text>`;
    });

    out += `<text x="${padL + pW / 2}" y="${H - 6}" text-anchor="middle" font-size="11" fill="#52525b">${isP ? t("axis_p") : t("axis_c")}</text>`;
    out += `<text x="16" y="${padT + pH / 2}" text-anchor="middle" font-size="11" fill="#52525b" transform="rotate(-90 16 ${padT + pH / 2})">${t("axis_y")}</text>`;

    svg.innerHTML = out;
    svg.querySelectorAll("[data-tip]").forEach(node => {
      node.addEventListener("mousemove", ev => {
        tip.textContent = node.getAttribute("data-tip");
        tip.style.display = "block";
        tip.style.left = (ev.clientX + 10) + "px";
        tip.style.top = (ev.clientY + 10) + "px";
      });
      node.addEventListener("mouseleave", () => { tip.style.display = "none"; });
    });
  }

  function renderAll() {
    document.querySelectorAll("[data-i18n]").forEach(el => {
      const k = el.getAttribute("data-i18n");
      if (I18N[lang][k]) el.textContent = I18N[lang][k];
    });
    document.getElementById("btn-zh").classList.toggle("active", lang === "zh");
    document.getElementById("btn-en").classList.toggle("active", lang === "en");
    document.getElementById("la-sync").textContent = t(sync);
    if (updatedAt) document.getElementById("la-updated").textContent = t("upd") + updatedAt;
    renderTable();
    renderPareto();
  }

  function apply(data, s) {
    entries = Array.isArray(data && data.entries) ? data.entries : [];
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

  if (FALLBACK && Array.isArray(FALLBACK.entries)) apply(FALLBACK, "local");
  else renderAll();

  fetch(REMOTE_URL, { cache: "no-store" })
    .then(r => { if (!r.ok) throw new Error(); return r.json(); })
    .then(d => apply(d, "live"))
    .catch(() => {});
})();
</script>
