---
layout: page
title: LeetArch Leaderboard
permalink: /leetarch/
---

<style>
  .la-container {
    margin-top: 1rem;
    font-family: inherit;
  }
  .la-hero {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 1rem;
    padding: 1.1rem 1.25rem;
    border: 1px solid #d0d7de;
    border-radius: 10px;
    background: #f6f8fa;
    margin-bottom: 1.25rem;
  }
  .la-hero-text {
    flex: 1 1 320px;
  }
  .la-hero-text p {
    margin: 0.25rem 0 0 0;
    font-size: 0.92rem;
    color: #57606a;
  }
  .la-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
  }
  .la-btn {
    display: inline-block;
    padding: 0.45rem 0.85rem;
    border-radius: 6px;
    font-size: 0.88rem;
    font-weight: 600;
    text-decoration: none !important;
    border: 1px solid #1f2328;
    background: #1f2328;
    color: #ffffff !important;
  }
  .la-btn.secondary {
    background: #ffffff;
    color: #1f2328 !important;
    border-color: #d0d7de;
  }
  .la-stats {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: 0.75rem;
    margin-bottom: 1.25rem;
  }
  .la-stat-card {
    padding: 0.75rem 1rem;
    border: 1px solid #d0d7de;
    border-radius: 8px;
    background: #ffffff;
  }
  .la-stat-label {
    font-size: 0.78rem;
    color: #57606a;
    text-transform: uppercase;
    letter-spacing: 0.03em;
  }
  .la-stat-value {
    font-size: 1.25rem;
    font-weight: 700;
    margin-top: 0.15rem;
  }
  .la-toolbar {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    margin-bottom: 0.75rem;
    font-size: 0.86rem;
    color: #57606a;
  }
  .la-toolbar input, .la-toolbar select {
    padding: 0.32rem 0.55rem;
    border: 1px solid #d0d7de;
    border-radius: 6px;
    font-size: 0.86rem;
    background: #ffffff;
    color: #1f2328;
  }
  .la-table-wrap {
    overflow-x: auto;
    border: 1px solid #d0d7de;
    border-radius: 8px;
    background: #ffffff;
  }
  table.la-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 0.86rem;
    margin: 0;
  }
  table.la-table th,
  table.la-table td {
    padding: 0.58rem 0.65rem;
    border-bottom: 1px solid #eaeef2;
    text-align: right;
    white-space: nowrap;
  }
  table.la-table th:first-child,
  table.la-table td:first-child,
  table.la-table th:nth-child(2),
  table.la-table td:nth-child(2),
  table.la-table th:nth-child(3),
  table.la-table td:nth-child(3) {
    text-align: left;
  }
  table.la-table th {
    background: #f6f8fa;
    font-weight: 600;
    cursor: pointer;
    user-select: none;
  }
  table.la-table th:hover {
    background: #eaeef2;
  }
  table.la-table tbody tr:last-child td {
    border-bottom: none;
  }
  table.la-table tbody tr:hover {
    background: #f9fafb;
  }
  .la-badge {
    display: inline-block;
    padding: 0.12rem 0.45rem;
    border-radius: 999px;
    font-size: 0.74rem;
    font-weight: 600;
  }
  .la-badge.ac {
    background: #dafbe1;
    color: #116329;
  }
  .la-badge.fail {
    background: #ffebe9;
    color: #cf222e;
  }
  .la-badge.baseline {
    background: #ddf4ff;
    color: #0969da;
    margin-left: 0.3rem;
  }
  .la-score {
    font-weight: 700;
    font-variant-numeric: tabular-nums;
  }
  .la-mono {
    font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
    font-variant-numeric: tabular-nums;
  }
  .la-muted {
    color: #57606a;
    font-size: 0.82rem;
    margin-top: 0.75rem;
  }
  .la-rules {
    margin-top: 1.5rem;
    padding-top: 1rem;
    border-top: 1px solid #d0d7de;
  }
</style>

<div class="la-container">
  <div class="la-hero">
    <div class="la-hero-text">
      <strong>&le; 1M Parameter Neural Architecture Online Judge</strong>
      <p>CPU-cache-friendly benchmark with deterministic verifiers and blind Full-S<sub>256</sub> byte-permutation testing. Submit your architecture via Pull Request.</p>
    </div>
    <div class="la-actions">
      <a class="la-btn" href="https://github.com/JachinShen/LeetArch" target="_blank" rel="noopener">Submit a PR &rarr;</a>
      <a class="la-btn secondary" href="https://github.com/JachinShen/LeetArch/blob/main/leetarch_whitepaper.md" target="_blank" rel="noopener">Whitepaper</a>
    </div>
  </div>

  <div class="la-stats">
    <div class="la-stat-card">
      <div class="la-stat-label">Submissions</div>
      <div class="la-stat-value" id="la-stat-count">-</div>
    </div>
    <div class="la-stat-card">
      <div class="la-stat-label">Top Score</div>
      <div class="la-stat-value" id="la-stat-top">-</div>
    </div>
    <div class="la-stat-card">
      <div class="la-stat-label">Hard Param Cap</div>
      <div class="la-stat-value">1,000,000</div>
    </div>
    <div class="la-stat-card">
      <div class="la-stat-label">Benchmark Version</div>
      <div class="la-stat-value" id="la-stat-ver">v1.0.0</div>
    </div>
  </div>

  <div class="la-toolbar">
    <div>
      <input type="search" id="la-search" placeholder="Filter by model or author..." />
      <select id="la-sort">
        <option value="total_score">Sort: Total Score</option>
        <option value="max_params_used">Sort: Params (asc)</option>
        <option value="total_cpu_sec">Sort: CPU Time (asc)</option>
        <option value="P01">Sort: P01</option>
        <option value="P02">Sort: P02</option>
        <option value="P03">Sort: P03</option>
        <option value="P04">Sort: P04</option>
        <option value="P05">Sort: P05</option>
        <option value="P06">Sort: P06</option>
      </select>
    </div>
    <div id="la-source-status">Loading leaderboard data...</div>
  </div>

  <div class="la-table-wrap">
    <table class="la-table">
      <thead>
        <tr>
          <th>#</th>
          <th>Architecture</th>
          <th>Author</th>
          <th data-sort="total_score">Total / 100</th>
          <th data-sort="P01">P01</th>
          <th data-sort="P02">P02</th>
          <th data-sort="P03">P03</th>
          <th data-sort="P04">P04</th>
          <th data-sort="P05">P05</th>
          <th data-sort="P06">P06</th>
          <th data-sort="max_params_used">Params</th>
          <th data-sort="total_cpu_sec">CPU (s)</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody id="la-tbody">
        <tr><td colspan="13" style="text-align:center;">Loading...</td></tr>
      </tbody>
    </table>
  </div>

  <p class="la-muted" id="la-updated"></p>

  <div class="la-rules">
    <h3>Scoring &amp; Tie-Breaking (v1.0)</h3>
    <ul>
      <li><strong>Total Score</strong>: Equal-weight arithmetic mean of P01&ndash;P06 (each <code>0.00&ndash;100.00</code>) under blind Full-S<sub>256</sub> byte-permutation cipher.</li>
      <li><strong>Tie-breaking</strong>: (1) Total Score descending, (2) max exported parameters ascending, (3) total CPU time ascending.</li>
      <li><strong>Hard limits</strong>: <code>&le; 1,000,000</code> scalar parameters (<code>&le; 4 MiB</code> weights), stateless isolated inference subprocess, no <code>eval/re/json</code> imports.</li>
    </ul>
  </div>
</div>

<script>
(function() {
  const REMOTE_URL = "https://raw.githubusercontent.com/JachinShen/LeetArch/main/leaderboard/leaderboard.json";
  const FALLBACK_DATA = {{ site.data.leetarch_leaderboard | jsonify }};

  let entries = [];
  let sortKey = "total_score";
  let sortAsc = false;

  const problems = ["P01", "P02", "P03", "P04", "P05", "P06"];

  function fmtNum(n) {
    return typeof n === "number" ? n.toLocaleString("en-US") : "-";
  }

  function getVal(entry, key) {
    if (problems.includes(key)) {
      return Number((entry.problem_scores && entry.problem_scores[key]) || 0);
    }
    return Number(entry[key] || 0);
  }

  function render() {
    const q = (document.getElementById("la-search").value || "").trim().toLowerCase();
    let rows = entries.slice();
    if (q) {
      rows = rows.filter(e =>
        String(e.name || "").toLowerCase().includes(q) ||
        String(e.author || "").toLowerCase().includes(q) ||
        String(e.category || "").toLowerCase().includes(q)
      );
    }

    rows.sort((a, b) => {
      const av = getVal(a, sortKey);
      const bv = getVal(b, sortKey);
      if (av !== bv) return sortAsc ? av - bv : bv - av;
      // Official tie-breakers
      if (a.total_score !== b.total_score) return b.total_score - a.total_score;
      if (a.max_params_used !== b.max_params_used) return a.max_params_used - b.max_params_used;
      return a.total_cpu_sec - b.total_cpu_sec;
    });

    const tbody = document.getElementById("la-tbody");
    if (rows.length === 0) {
      tbody.innerHTML = '<tr><td colspan="13" style="text-align:center;">No matching submissions yet.</td></tr>';
      return;
    }

    tbody.innerHTML = rows.map((e, i) => {
      const rank = i + 1;
      const badgeClass = e.status === "AC" ? "ac" : "fail";
      const isBaseline = e.category === "baseline";
      const linkStart = e.url ? `<a href="${e.url}" target="_blank" rel="noopener">` : "";
      const linkEnd = e.url ? "</a>" : "";
      const pCells = problems.map(p => {
        const v = e.problem_scores && typeof e.problem_scores[p] === "number" ? e.problem_scores[p].toFixed(2) : "-";
        return `<td class="la-mono">${v}</td>`;
      }).join("");
      const pct = ((Number(e.max_params_used || 0) / 1000000) * 100).toFixed(1);
      return `
        <tr>
          <td class="la-mono">${rank}</td>
          <td>${linkStart}<strong>${e.name}</strong>${linkEnd}${isBaseline ? '<span class="la-badge baseline">baseline</span>' : ''}</td>
          <td>${e.author || "community"}</td>
          <td class="la-score la-mono">${Number(e.total_score || 0).toFixed(2)}</td>
          ${pCells}
          <td class="la-mono" title="${pct}% of 1M cap">${fmtNum(e.max_params_used)}</td>
          <td class="la-mono">${Number(e.total_cpu_sec || 0).toFixed(2)}</td>
          <td><span class="la-badge ${badgeClass}">${e.status || "AC"}</span></td>
        </tr>
      `;
    }).join("");
  }

  function applyData(data, sourceLabel) {
    entries = Array.isArray(data && data.entries) ? data.entries : [];
    document.getElementById("la-stat-count").textContent = String(entries.length);
    const acEntries = entries.filter(e => e.status === "AC");
    const top = acEntries.length ? Math.max(...acEntries.map(e => Number(e.total_score || 0))) : 0;
    document.getElementById("la-stat-top").textContent = top.toFixed(2);
    if (data && data.version) {
      document.getElementById("la-stat-ver").textContent = "v" + data.version;
    }
    document.getElementById("la-source-status").textContent = sourceLabel;
    if (data && data.updated_at) {
      document.getElementById("la-updated").textContent = "Last updated: " + data.updated_at + " · Source: leaderboard/leaderboard.json";
    }
    render();
  }

  document.getElementById("la-search").addEventListener("input", render);
  document.getElementById("la-sort").addEventListener("change", (ev) => {
    const k = ev.target.value;
    sortKey = k;
    sortAsc = (k === "max_params_used" || k === "total_cpu_sec");
    render();
  });
  document.querySelectorAll("table.la-table th[data-sort]").forEach(th => {
    th.addEventListener("click", () => {
      const k = th.getAttribute("data-sort");
      if (sortKey === k) {
        sortAsc = !sortAsc;
      } else {
        sortKey = k;
        sortAsc = (k === "max_params_used" || k === "total_cpu_sec");
      }
      document.getElementById("la-sort").value = k;
      render();
    });
  });

  if (FALLBACK_DATA && Array.isArray(FALLBACK_DATA.entries)) {
    applyData(FALLBACK_DATA, "Snapshot loaded (syncing live...)");
  }

  fetch(REMOTE_URL, { cache: "no-store" })
    .then(r => {
      if (!r.ok) throw new Error("HTTP " + r.status);
      return r.json();
    })
    .then(data => applyData(data, "Live from GitHub"))
    .catch(() => {
      if (!entries.length) {
        applyData({ version: "1.0.0", entries: [] }, "No data yet");
      } else {
        document.getElementById("la-source-status").textContent = "Showing local snapshot";
      }
    });
})();
</script>
