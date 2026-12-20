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
    line-height: 1.5;
    margin: 0.5rem 0 2.5rem;
  }
  .la * { box-sizing: border-box; }
  .la-mono {
    font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    font-variant-numeric: tabular-nums;
  }
  .la-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-end;
    gap: 1rem;
    border-top: 2px solid var(--ink);
    border-bottom: 1px solid var(--rule);
    padding: 1rem 0 0.9rem;
    margin-bottom: 1.5rem;
  }
  .la-title {
    margin: 0;
    font-family: Georgia, "Times New Roman", "Songti SC", serif;
    font-size: 1.65rem;
    font-weight: 700;
    letter-spacing: -0.02em;
    line-height: 1.15;
  }
  .la-sub {
    margin: 0.3rem 0 0;
    font-size: 0.86rem;
    color: var(--muted);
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

  /* Two-chart focal row */
  .la-charts {
    display: grid;
    grid-template-columns: 1.15fr 1fr;
    gap: 1.25rem;
    margin-bottom: 1.75rem;
  }
  .la-box {
    border: 1px solid var(--rule);
    background: var(--paper);
    padding: 0.85rem 1rem 0.65rem;
  }
  .la-box-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 0.5rem;
  }
  .la-box-title {
    font-size: 0.8rem;
    font-weight: 700;
    color: var(--ink);
  }
  .la-svg { width: 100%; height: auto; display: block; }

  /* Single clean table */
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
    padding: 0.6rem 0.55rem;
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

  /* Minimal footer submit note */
  .la-foot {
    margin-top: 1.4rem;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    font-size: 0.78rem;
    color: var(--muted);
  }
  .la-foot code {
    background: var(--surface);
    color: var(--ink);
    padding: 0.2rem 0.45rem;
    font-size: 0.75rem;
  }
  .la-tip {
    position: fixed;
    pointer-events: none;
    background: #111111;
    color: #ffffff;
    font-size: 0.72rem;
    padding: 0.3rem 0.5rem;
    z-index: 9999;
    display: none;
  }

  @media (max-width: 780px) {
    .la-charts { grid-template-columns: 1fr; }
  }
</style>

<div class="la">
  <header class="la-head">
    <div>
      <h1 class="la-title">LeetArch <span style="font-weight:400;color:var(--muted);font-size:1.1rem;" id="la-ver">v1.0.0</span></h1>
      <p class="la-sub" data-i18n="sub">&le; 1M 参数 · CPU 缓存亲和 · Full-S₂₅₆ 盲测排行榜</p>
    </div>
    <div class="la-head-right">
      <a href="https://github.com/JachinShen/LeetArch" target="_blank" rel="noopener">GitHub</a>
      <a href="https://github.com/JachinShen/LeetArch/blob/main/leetarch_whitepaper.md" target="_blank" rel="noopener" data-i18n="wp">白皮书</a>
      <div class="la-seg">
        <button id="btn-zh" class="active">中文</button>
        <button id="btn-en">EN</button>
      </div>
    </div>
  </header>

  <section class="la-charts">
    <div class="la-box">
      <div class="la-box-head">
        <span class="la-box-title" data-i18n="c1">综合得分排名 / 100</span>
        <span style="font-size:0.7rem;color:var(--muted);" id="la-sync"></span>
      </div>
      <svg id="svg-bars" class="la-svg" viewBox="0 0 420 185"></svg>
    </div>

    <div class="la-box">
      <div class="la-box-head">
        <span class="la-box-title" data-i18n="c2">效率散点（左上更优）</span>
        <div class="la-seg">
          <button id="x-params" class="active" data-i18n="xp">参数量</button>
          <button id="x-cpu" data-i18n="xc">CPU</button>
        </div>
      </div>
      <svg id="svg-scatter" class="la-svg" viewBox="0 0 380 185"></svg>
    </div>
  </section>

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
      sub: "≤ 1M 参数 · CPU 缓存亲和 · Full-S₂₅₆ 盲测排行榜",
      wp: "白皮书",
      c1: "综合得分排名 / 100",
      c2: "效率散点（左上更优）",
      xp: "参数量",
      xc: "CPU",
      th_model: "模型",
      th_score: "总分",
      th_params: "参数量",
      th_status: "状态",
      submit_hint: "本地校验后提 PR：",
      live: "实时",
      local: "快照",
      upd: "更新："
    },
    en: {
      sub: "≤ 1M params · CPU-cache-friendly · Full-S₂₅₆ blind benchmark",
      wp: "Whitepaper",
      c1: "Overall Index Score / 100",
      c2: "Efficiency (top-left is better)",
      xp: "Params",
      xc: "CPU",
      th_model: "Model",
      th_score: "Score",
      th_params: "Params",
      th_status: "Status",
      submit_hint: "Verify & open a PR: ",
      live: "Live",
      local: "Snapshot",
      upd: "Updated: "
    }
  };

  let lang = "zh", xAxis = "max_params_used", sortKey = "total_score", sortAsc = false;
  let entries = [], sync = "local", updatedAt = "";
  const tip = document.getElementById("la-tip");
  const short = n => String(n || "").replace(" (Baseline)", "");
  const fmt = n => typeof n === "number" ? n.toLocaleString("en-US") : "-";
  const t = k => I18N[lang][k];

  function bindTips(el) {
    el.querySelectorAll("[data-tip]").forEach(node => {
      node.addEventListener("mousemove", ev => {
        tip.innerHTML = node.getAttribute("data-tip");
        tip.style.display = "block";
        tip.style.left = (ev.clientX + 10) + "px";
        tip.style.top = (ev.clientY + 10) + "px";
      });
      node.addEventListener("mouseleave", () => { tip.style.display = "none"; });
    });
  }

  function getV(e, k) {
    if (PROBLEMS.includes(k)) return Number((e.problem_scores && e.problem_scores[k]) || 0);
    return k === "name" ? String(e.name || "") : Number(e[k] || 0);
  }

  function renderBars() {
    const svg = document.getElementById("svg-bars");
    const rows = entries.map((e, i) => ({ e, i, s: Number(e.total_score || 0) })).sort((a, b) => b.s - a.s);
    const W = 420, padL = 122, padR = 48, padT = 16, padB = 26;
    const rowH = Math.min(44, (185 - padT - padB) / Math.max(1, rows.length));
    const H = Math.max(150, padT + padB + rows.length * rowH);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    const maxS = Math.max(0.5, ...rows.map(r => r.s)) * 1.25;
    const pW = W - padL - padR;

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const x = padL + (pW * g) / 4;
      out += `<line x1="${x}" y1="${padT}" x2="${x}" y2="${H - padB}" stroke="#e4e4e7"/>`;
      out += `<text x="${x}" y="${H - 8}" text-anchor="middle" font-size="9" fill="#71717a" font-family="monospace">${((maxS * g) / 4).toFixed(2)}</text>`;
    }
    rows.forEach((r, idx) => {
      const y = padT + idx * rowH + rowH * 0.24;
      const bh = Math.max(14, rowH * 0.52);
      const bw = Math.max(2, (r.s / maxS) * pW);
      const ht = `${r.e.name} · ${r.s.toFixed(2)} pts · ${fmt(r.e.max_params_used)} params`;
      out += `<text x="${padL - 8}" y="${y + bh * 0.68}" text-anchor="end" font-size="10.5" font-weight="600" fill="#111111">${short(r.e.name)}</text>`;
      out += `<rect x="${padL}" y="${y}" width="${bw.toFixed(1)}" height="${bh.toFixed(1)}" fill="${COLORS[r.i % COLORS.length]}" data-tip="${ht}"/>`;
      out += `<text x="${(padL + bw + 6).toFixed(1)}" y="${y + bh * 0.68}" font-size="10" font-weight="700" fill="#111111" font-family="monospace">${r.s.toFixed(2)}</text>`;
    });
    svg.innerHTML = out;
    bindTips(svg);
  }

  function renderScatter() {
    const svg = document.getElementById("svg-scatter");
    const isP = xAxis === "max_params_used";
    document.getElementById("x-params").classList.toggle("active", isP);
    document.getElementById("x-cpu").classList.toggle("active", !isP);

    const W = 380, H = 185, padL = 42, padR = 20, padT = 16, padB = 30;
    const pW = W - padL - padR, pH = H - padT - padB;
    const maxX = Math.max(isP ? 280000 : 10, ...entries.map(e => Number(e[xAxis] || 0))) * 1.18;
    const maxY = Math.max(0.5, ...entries.map(e => Number(e.total_score || 0))) * 1.35;
    const sx = v => padL + (v / maxX) * pW;
    const sy = v => padT + pH - (v / maxY) * pH;

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      const gx = padL + (pW * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 6}" y="${gy + 3}" text-anchor="end" font-size="8.5" fill="#71717a" font-family="monospace">${((maxY * (4 - g)) / 4).toFixed(2)}</text>`;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="#e4e4e7"/>`;
      const xl = isP ? Math.round((maxX * g) / 4000) + "K" : ((maxX * g) / 4).toFixed(1) + "s";
      out += `<text x="${gx}" y="${padT + pH + 14}" text-anchor="middle" font-size="8.5" fill="#71717a" font-family="monospace">${xl}</text>`;
    }
    out += `<line x1="${padL}" y1="${padT}" x2="${padL}" y2="${padT + pH}" stroke="#3f3f46"/>`;
    out += `<line x1="${padL}" y1="${padT + pH}" x2="${W - padR}" y2="${padT + pH}" stroke="#3f3f46"/>`;

    entries.forEach((e, i) => {
      const x = Number(e[xAxis] || 0), y = Number(e.total_score || 0);
      const cx = sx(x), cy = sy(y);
      const ht = `${e.name} · ${y.toFixed(2)} pts · ${isP ? fmt(x) : x.toFixed(2) + "s"}`;
      out += `<circle cx="${cx.toFixed(1)}" cy="${cy.toFixed(1)}" r="5.5" fill="${COLORS[i % COLORS.length]}" stroke="#ffffff" stroke-width="1.5" data-tip="${ht}"/>`;
      out += `<text x="${(cx + 8).toFixed(1)}" y="${(cy - 6).toFixed(1)}" font-size="9" font-weight="600" fill="#111111">${short(e.name)}</text>`;
    });
    svg.innerHTML = out;
    bindTips(svg);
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

  function renderAll() {
    document.querySelectorAll("[data-i18n]").forEach(el => {
      const k = el.getAttribute("data-i18n");
      if (I18N[lang][k]) el.textContent = I18N[lang][k];
    });
    document.getElementById("btn-zh").classList.toggle("active", lang === "zh");
    document.getElementById("btn-en").classList.toggle("active", lang === "en");
    document.getElementById("la-sync").textContent = t(sync);
    if (updatedAt) document.getElementById("la-updated").textContent = t("upd") + updatedAt;
    renderBars();
    renderScatter();
    renderTable();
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
  document.getElementById("x-params").addEventListener("click", () => { xAxis = "max_params_used"; renderScatter(); });
  document.getElementById("x-cpu").addEventListener("click", () => { xAxis = "total_cpu_sec"; renderScatter(); });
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
