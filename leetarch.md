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
    --rule: #d4d4d8;
    --rule-strong: #a1a1aa;
    --ink: #111111;
    --ink-2: #3f3f46;
    --muted: #71717a;
    --c1: #0f766e; /* teal - primary data */
    --c2: #1d4ed8; /* cobalt - secondary */
    --c3: #c2410c; /* rust - tertiary */
    --c4: #44403c; /* warm stone */
    --ok: #15803d;
    --bad: #b91c1c;
    font-family: -apple-system, BlinkMacSystemFont, "Helvetica Neue", "PingFang SC", "Noto Sans SC", "Microsoft YaHei", sans-serif;
    color: var(--ink);
    background: var(--bg);
    line-height: 1.45;
    margin: 0.5rem 0 2rem;
    position: relative;
  }
  .la * { box-sizing: border-box; }
  .la-mono {
    font-family: ui-monospace, SFMono-Regular, "JetBrains Mono", Menlo, Consolas, monospace;
    font-variant-numeric: tabular-nums;
  }
  .la-serif {
    font-family: Georgia, "Times New Roman", "Songti SC", "Noto Serif SC", serif;
  }

  /* Masthead */
  .la-masthead {
    border-top: 2px solid var(--ink);
    border-bottom: 1px solid var(--rule);
    padding: 1.1rem 0 1rem;
    margin-bottom: 1.25rem;
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-end;
    gap: 1rem;
  }
  .la-eyebrow {
    font-size: 0.72rem;
    font-weight: 700;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--c1);
    margin-bottom: 0.3rem;
  }
  .la-title {
    margin: 0;
    font-size: 1.8rem;
    font-weight: 700;
    letter-spacing: -0.025em;
    line-height: 1.15;
    color: var(--ink);
  }
  .la-subtitle {
    margin: 0.35rem 0 0;
    font-size: 0.88rem;
    color: var(--ink-2);
    max-width: 660px;
  }
  .la-mast-right {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 0.55rem;
  }
  .la-lang-switch {
    display: inline-flex;
    border: 1px solid var(--rule-strong);
    background: var(--bg);
  }
  .la-lang-switch button {
    border: none;
    background: transparent;
    color: var(--ink-2);
    padding: 0.28rem 0.7rem;
    font-size: 0.76rem;
    font-weight: 600;
    cursor: pointer;
    letter-spacing: 0.02em;
  }
  .la-lang-switch button.active {
    background: var(--ink);
    color: var(--bg);
  }
  .la-links {
    display: flex;
    flex-wrap: wrap;
    gap: 0.85rem;
    font-size: 0.8rem;
    font-weight: 600;
  }
  .la-links a {
    color: var(--ink);
    text-decoration: none;
    border-bottom: 1px solid var(--rule-strong);
    padding-bottom: 1px;
  }
  .la-links a:hover {
    color: var(--c1);
    border-bottom-color: var(--c1);
  }

  /* Summary Metric Strip (flat, hairline separated) */
  .la-strip {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    border-top: 1px solid var(--rule);
    border-bottom: 1px solid var(--rule);
    margin-bottom: 1.5rem;
  }
  .la-strip-cell {
    padding: 0.7rem 0.9rem;
    border-right: 1px solid var(--rule);
  }
  .la-strip-cell:last-child { border-right: none; }
  .la-strip-label {
    font-size: 0.68rem;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    color: var(--muted);
    font-weight: 600;
  }
  .la-strip-val {
    font-size: 1.35rem;
    font-weight: 700;
    color: var(--ink);
    margin-top: 0.1rem;
  }
  .la-strip-sub {
    font-size: 0.72rem;
    color: var(--muted);
  }

  /* Section header */
  .la-sec-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: baseline;
    gap: 0.5rem;
    border-bottom: 1px solid var(--ink);
    padding-bottom: 0.35rem;
    margin: 1.6rem 0 0.85rem;
  }
  .la-sec-head h2 {
    margin: 0;
    font-size: 0.96rem;
    font-weight: 700;
    letter-spacing: -0.01em;
    text-transform: none;
  }
  .la-sec-head .la-sec-meta {
    font-size: 0.74rem;
    color: var(--muted);
  }

  /* Chart Grids (AA Index style) */
  .la-grid-main {
    display: grid;
    grid-template-columns: 1.25fr 1fr;
    gap: 1.25rem;
    margin-bottom: 1.25rem;
  }
  .la-grid-3 {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 1.1rem;
    margin-bottom: 1.5rem;
  }
  .la-chart-box {
    border: 1px solid var(--rule);
    background: var(--paper);
    padding: 0.85rem 0.95rem 0.7rem;
  }
  .la-chart-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 0.5rem;
    margin-bottom: 0.5rem;
  }
  .la-chart-title {
    font-size: 0.8rem;
    font-weight: 700;
    color: var(--ink);
    letter-spacing: 0.01em;
  }
  .la-chart-sub {
    font-size: 0.7rem;
    color: var(--muted);
  }
  .la-mini-tabs {
    display: inline-flex;
    border: 1px solid var(--rule);
    background: var(--bg);
  }
  .la-mini-tabs button {
    border: none;
    background: transparent;
    color: var(--muted);
    font-size: 0.68rem;
    font-weight: 600;
    padding: 0.18rem 0.48rem;
    cursor: pointer;
  }
  .la-mini-tabs button.active {
    background: var(--ink);
    color: var(--bg);
  }
  .la-svg {
    width: 100%;
    height: auto;
    display: block;
  }
  .la-legend {
    display: flex;
    flex-wrap: wrap;
    gap: 0.85rem;
    margin-top: 0.45rem;
    font-size: 0.7rem;
    color: var(--ink-2);
  }
  .la-legend span {
    display: inline-flex;
    align-items: center;
    gap: 0.3rem;
  }
  .la-swatch {
    display: inline-block;
    width: 9px;
    height: 9px;
  }

  /* Controls & High-Density Table */
  .la-toolbar {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.6rem;
    margin-bottom: 0.55rem;
  }
  .la-filters {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.4rem;
  }
  .la-fbtn {
    border: 1px solid var(--rule);
    background: var(--bg);
    color: var(--ink-2);
    padding: 0.25rem 0.6rem;
    font-size: 0.76rem;
    font-weight: 600;
    cursor: pointer;
  }
  .la-fbtn.active {
    border-color: var(--ink);
    background: var(--ink);
    color: var(--bg);
  }
  .la-input, .la-select {
    border: 1px solid var(--rule);
    background: var(--bg);
    color: var(--ink);
    padding: 0.26rem 0.5rem;
    font-size: 0.78rem;
  }
  .la-input:focus, .la-select:focus {
    outline: none;
    border-color: var(--ink);
  }
  .la-table-wrap {
    overflow-x: auto;
    border-top: 1.5px solid var(--ink);
    border-bottom: 1.5px solid var(--ink);
  }
  table.la-tbl {
    width: 100%;
    border-collapse: collapse;
    font-size: 0.8rem;
    margin: 0;
  }
  table.la-tbl th, table.la-tbl td {
    padding: 0.52rem 0.55rem;
    border-bottom: 1px solid var(--rule);
    text-align: right;
    white-space: nowrap;
  }
  table.la-tbl th.l, table.la-tbl td.l { text-align: left; }
  table.la-tbl th.c, table.la-tbl td.c { text-align: center; }
  table.la-tbl th {
    background: var(--paper);
    font-size: 0.69rem;
    font-weight: 700;
    letter-spacing: 0.04em;
    text-transform: uppercase;
    color: var(--ink-2);
    cursor: pointer;
    user-select: none;
  }
  table.la-tbl th:hover, table.la-tbl th.sorted { color: var(--ink); }
  table.la-tbl th.sorted { text-decoration: underline; text-underline-offset: 3px; }
  table.la-tbl tbody tr:last-child td { border-bottom: none; }
  table.la-tbl tbody tr:hover { background: var(--surface); }
  table.la-tbl a {
    color: var(--ink);
    font-weight: 700;
    text-decoration: none;
  }
  table.la-tbl a:hover { color: var(--c1); text-decoration: underline; }
  .la-subline {
    display: block;
    font-size: 0.7rem;
    color: var(--muted);
    font-weight: 400;
  }
  .la-tag-txt {
    font-size: 0.66rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.04em;
    color: var(--c1);
    border: 1px solid var(--c1);
    padding: 0 0.28rem;
    margin-left: 0.35rem;
  }
  .la-status-ac { color: var(--ok); font-weight: 700; font-size: 0.72rem; }
  .la-status-bad { color: var(--bad); font-weight: 700; font-size: 0.72rem; }

  /* Reference table */
  .la-two-col {
    display: grid;
    grid-template-columns: 1.15fr 1fr;
    gap: 1.25rem;
  }
  .la-pre {
    background: var(--paper);
    border: 1px solid var(--rule);
    border-left: 3px solid var(--ink);
    padding: 0.75rem 0.9rem;
    font-size: 0.74rem;
    overflow-x: auto;
    margin: 0.4rem 0 0;
    white-space: pre;
    color: var(--ink);
  }
  .la-note {
    font-size: 0.75rem;
    color: var(--muted);
    margin: 0.4rem 0 0;
  }

  /* Tooltip */
  .la-tip {
    position: fixed;
    pointer-events: none;
    background: #111111;
    color: #ffffff;
    font-size: 0.72rem;
    padding: 0.35rem 0.55rem;
    line-height: 1.35;
    z-index: 9999;
    display: none;
    max-width: 240px;
  }

  /* Compare bar */
  .la-cmp-wrap {
    margin-top: 0.8rem;
    border: 1px solid var(--rule);
    background: var(--paper);
    padding: 0.75rem 0.9rem;
    display: none;
  }

  @media (max-width: 860px) {
    .la-strip { grid-template-columns: repeat(2, minmax(0, 1fr)); }
    .la-strip-cell:nth-child(2) { border-right: none; }
    .la-strip-cell:nth-child(1), .la-strip-cell:nth-child(2) { border-bottom: 1px solid var(--rule); }
    .la-grid-main, .la-grid-3, .la-two-col { grid-template-columns: 1fr; }
    .la-mast-right { align-items: flex-start; }
  }
</style>

<div class="la" id="la-root">
  <!-- Editorial Masthead -->
  <header class="la-masthead">
    <div>
      <div class="la-eyebrow">LeetArch Benchmark &middot; <span id="la-ver">v1.0.0</span></div>
      <h1 class="la-title la-serif" data-i18n="title">Neural Architecture Online Judge</h1>
      <p class="la-subtitle" data-i18n="subtitle">&le; 1,000,000 参数硬红线、CPU 缓存亲和、全 256 字节双射盲测。对标 Artificial Analysis Intelligence Index 风格的多维能力与效率可视化榜单。</p>
    </div>
    <div class="la-mast-right">
      <div class="la-lang-switch">
        <button id="btn-zh" class="active">中文</button>
        <button id="btn-en">EN</button>
      </div>
      <nav class="la-links">
        <a href="https://github.com/JachinShen/LeetArch" target="_blank" rel="noopener" data-i18n="link_repo">GitHub 仓库</a>
        <a href="https://github.com/JachinShen/LeetArch/blob/main/leetarch_whitepaper.md" target="_blank" rel="noopener" data-i18n="link_wp">技术白皮书</a>
        <a href="https://github.com/JachinShen/LeetArch/blob/main/AGENT.md" target="_blank" rel="noopener" data-i18n="link_agent">AGENT.md</a>
      </nav>
    </div>
  </header>

  <!-- Flat Summary Strip -->
  <section class="la-strip">
    <div class="la-strip-cell">
      <div class="la-strip-label" data-i18n="m_models">已评测架构</div>
      <div class="la-strip-val la-mono" id="m-count">-</div>
      <div class="la-strip-sub" id="m-sync">Syncing...</div>
    </div>
    <div class="la-strip-cell">
      <div class="la-strip-label" data-i18n="m_top">最高综合得分</div>
      <div class="la-strip-val la-mono" id="m-top">-</div>
      <div class="la-strip-sub" data-i18n="m_top_sub">P01–P06 等权满分 100.00</div>
    </div>
    <div class="la-strip-cell">
      <div class="la-strip-label" data-i18n="m_params">最小参数量</div>
      <div class="la-strip-val la-mono" id="m-params">-</div>
      <div class="la-strip-sub" data-i18n="m_params_sub">上限 1,000,000 / 4 MiB</div>
    </div>
    <div class="la-strip-cell">
      <div class="la-strip-label" data-i18n="m_cpu">最快推理+训练</div>
      <div class="la-strip-val la-mono" id="m-cpu">-</div>
      <div class="la-strip-sub" data-i18n="m_cpu_sub">单核 BLAS 固定线程</div>
    </div>
  </section>

  <!-- Primary AA-Index Style Charts -->
  <div class="la-sec-head">
    <h2 data-i18n="sec_overview">核心指标总览（AA Index 视图）</h2>
    <span class="la-sec-meta" id="la-updated-meta"></span>
  </div>

  <div class="la-grid-main">
    <!-- Left: Overall Ranked Horizontal Bar Chart -->
    <div class="la-chart-box">
      <div class="la-chart-head">
        <div>
          <div class="la-chart-title" data-i18n="c1_title">LeetArch 综合指数排名</div>
          <div class="la-chart-sub" data-i18n="c1_sub">P01–P06 等权均分 (Full-S₂₅₆ 盲测)</div>
        </div>
        <div class="la-mini-tabs">
          <button id="c1-mode-abs" class="active" data-i18n="c1_abs">分数</button>
          <button id="c1-mode-eff" data-i18n="c1_eff">分/100K参数</button>
        </div>
      </div>
      <svg id="svg-index" class="la-svg" viewBox="0 0 460 220"></svg>
    </div>

    <!-- Right: Efficiency Quadrant Scatter -->
    <div class="la-chart-box">
      <div class="la-chart-head">
        <div>
          <div class="la-chart-title" data-i18n="c2_title">帕累托效率象限</div>
          <div class="la-chart-sub" data-i18n="c2_sub">越靠左上角效率越高</div>
        </div>
        <div class="la-mini-tabs">
          <button id="c2-x-params" class="active" data-i18n="c2_xp">参数量</button>
          <button id="c2-x-cpu" data-i18n="c2_xc">CPU 耗时</button>
        </div>
      </div>
      <svg id="svg-scatter" class="la-svg" viewBox="0 0 380 220"></svg>
      <div class="la-legend" id="scatter-legend"></div>
    </div>
  </div>

  <!-- Secondary 3-Chart Breakdown Row -->
  <div class="la-grid-3">
    <div class="la-chart-box">
      <div class="la-chart-head">
        <div class="la-chart-title" data-i18n="c3_title">分题能力剖面 (P01–P06)</div>
      </div>
      <svg id="svg-slices" class="la-svg" viewBox="0 0 320 185"></svg>
      <div class="la-legend" id="slices-legend"></div>
    </div>

    <div class="la-chart-box">
      <div class="la-chart-head">
        <div class="la-chart-title" data-i18n="c4_title">参数预算占用 vs. 1M 上限</div>
      </div>
      <svg id="svg-params" class="la-svg" viewBox="0 0 320 185"></svg>
    </div>

    <div class="la-chart-box">
      <div class="la-chart-head">
        <div class="la-chart-title" data-i18n="c5_title">单核 CPU 耗时对比 (s)</div>
      </div>
      <svg id="svg-cpu" class="la-svg" viewBox="0 0 320 185"></svg>
    </div>
  </div>

  <!-- High-Density Table -->
  <div class="la-sec-head">
    <h2 data-i18n="sec_table">完整评测明细表</h2>
    <span class="la-sec-meta" data-i18n="sec_table_meta">点击列名排序 &middot; 勾选模型展开对比</span>
  </div>

  <div class="la-toolbar">
    <div class="la-filters">
      <button class="la-fbtn active" data-cat="all" data-i18n="f_all">全部</button>
      <button class="la-fbtn" data-cat="baseline" data-i18n="f_base">内置基线</button>
      <button class="la-fbtn" data-cat="community" data-i18n="f_comm">社区提交</button>
    </div>
    <div class="la-filters">
      <input class="la-input" type="search" id="la-search" placeholder="筛选模型 / 作者 / 架构..." />
      <select class="la-select" id="la-sort">
        <option value="total_score" data-i18n="s_total">按总分排序</option>
        <option value="max_params_used" data-i18n="s_params">按参数量排序</option>
        <option value="total_cpu_sec" data-i18n="s_cpu">按 CPU 耗时排序</option>
        <option value="P01">P01</option><option value="P02">P02</option>
        <option value="P03">P03</option><option value="P04">P04</option>
        <option value="P05">P05</option><option value="P06">P06</option>
      </select>
    </div>
  </div>

  <div class="la-table-wrap">
    <table class="la-tbl">
      <thead>
        <tr>
          <th class="c" style="width:30px;">&#10003;</th>
          <th class="c" style="width:36px;">#</th>
          <th class="l" data-sort="name" data-i18n="th_model">模型 / 架构</th>
          <th class="l" data-i18n="th_author">作者</th>
          <th data-sort="total_score" class="sorted" data-i18n="th_total">总分</th>
          <th data-sort="P01">P01</th><th data-sort="P02">P02</th><th data-sort="P03">P03</th>
          <th data-sort="P04">P04</th><th data-sort="P05">P05</th><th data-sort="P06">P06</th>
          <th data-sort="max_params_used" data-i18n="th_params">参数量</th>
          <th data-sort="total_cpu_sec" data-i18n="th_cpu">CPU (s)</th>
          <th class="c" data-i18n="th_status">状态</th>
        </tr>
      </thead>
      <tbody id="la-tbody"></tbody>
    </table>
  </div>

  <!-- Compare Drawer -->
  <div class="la-cmp-wrap" id="la-cmp">
    <div class="la-chart-head">
      <div class="la-chart-title" data-i18n="cmp_title">选中模型横向剖面对比</div>
      <button class="la-fbtn" id="la-cmp-clear" data-i18n="cmp_clear">清除</button>
    </div>
    <svg id="svg-compare" class="la-svg" viewBox="0 0 780 175"></svg>
  </div>

  <!-- Baselines Reference & Submit -->
  <div class="la-sec-head">
    <h2 data-i18n="sec_ref">内置基线与经典模型对照 / 提交方式</h2>
    <span class="la-sec-meta" data-i18n="sec_ref_meta">纯 NumPy &middot; V_ALIGN = 264</span>
  </div>

  <div class="la-two-col">
    <div class="la-table-wrap">
      <table class="la-tbl">
        <thead>
          <tr>
            <th class="l" data-i18n="rh_base">基线实现</th>
            <th class="l" data-i18n="rh_classic">对应经典家族</th>
            <th class="l" data-i18n="rh_spec">结构特征</th>
          </tr>
        </thead>
        <tbody id="la-ref-tbody"></tbody>
      </table>
    </div>
    <div>
      <div class="la-mini-tabs">
        <button id="tab-dev" class="active" data-i18n="tab_dev">开发者</button>
        <button id="tab-agent" data-i18n="tab_agent">AI Agent</button>
      </div>
      <pre class="la-pre la-mono" id="la-cmd"></pre>
      <p class="la-note" id="la-note"></p>
    </div>
  </div>
</div>

<div class="la-tip" id="la-tip"></div>

<script>
(function() {
  const REMOTE_URL = "https://raw.githubusercontent.com/JachinShen/LeetArch/main/leaderboard/leaderboard.json";
  const FALLBACK_DATA = {{ site.data.leetarch_leaderboard | jsonify }};
  const PROBLEMS = ["P01", "P02", "P03", "P04", "P05", "P06"];
  const PALETTE = ["#0f766e", "#1d4ed8", "#c2410c", "#44403c", "#0369a1", "#b45309"];

  const CLASSIC_MAP = {
    "RoPE-Transformer (Baseline)": "Llama / GPT-NeoX",
    "MinGRU (Baseline)": "MinGRU / Mamba-RWKV family",
    "Dilated-Conv (Baseline)": "WaveNet / ByteNet"
  };

  const I18N = {
    zh: {
      title: "LeetArch 架构在线判题排行榜",
      subtitle: "≤ 1,000,000 参数硬红线、CPU 缓存亲和、全 256 字节双射盲测。聚焦能力得分、参数效率与真实 CPU 耗时的多维可视化对照。",
      link_repo: "GitHub 仓库",
      link_wp: "技术白皮书",
      link_agent: "AGENT.md",
      m_models: "已评测架构",
      m_top: "最高综合得分",
      m_top_sub: "P01–P06 等权满分 100.00",
      m_params: "最小参数量",
      m_params_sub: "硬上限 1,000,000 / 4 MiB",
      m_cpu: "最快总耗时",
      m_cpu_sub: "单核 BLAS 固定线程",
      sec_overview: "核心指标总览（AA Index 视图）",
      c1_title: "LeetArch 综合指数排名",
      c1_sub: "P01–P06 等权均分 (Full-S₂₅₆ 盲测)",
      c1_abs: "总分",
      c1_eff: "分/100K",
      c2_title: "帕累托效率象限",
      c2_sub: "越靠左上角效率越高",
      c2_xp: "参数量",
      c2_xc: "CPU 耗时",
      c3_title: "分题能力剖面 (P01–P06)",
      c4_title: "参数预算占用 vs. 1M 上限",
      c5_title: "单核 CPU 耗时对比 (s)",
      sec_table: "完整评测明细表",
      sec_table_meta: "点击列名排序 · 勾选模型展开对比",
      f_all: "全部",
      f_base: "内置基线",
      f_comm: "社区提交",
      search_ph: "筛选模型 / 作者 / 架构...",
      s_total: "按总分排序",
      s_params: "按参数量排序",
      s_cpu: "按 CPU 耗时排序",
      th_model: "模型 / 架构",
      th_author: "作者",
      th_total: "总分",
      th_params: "参数量",
      th_cpu: "CPU (s)",
      th_status: "状态",
      cmp_title: "选中模型横向剖面对比",
      cmp_clear: "清除",
      sec_ref: "内置基线与经典模型对照 / 提交方式",
      sec_ref_meta: "纯 NumPy · V_ALIGN = 264",
      rh_base: "基线实现",
      rh_classic: "对应经典家族",
      rh_spec: "结构与特征",
      tab_dev: "开发者",
      tab_agent: "AI Agent",
      live_ok: "已实时同步 GitHub",
      live_fb: "本地快照",
      live_sync: "同步中...",
      updated: "更新时间：",
      no_row: "暂无匹配记录",
      note_dev: "PR 不得修改 leetarch/、problems/、judge_config.json 与 workflow，CI 会自动执行盲测。",
      note_agent: "将仓库交给 Coding Agent，按 AGENT.md 协议自主迭代并提交 scorecard.json。",
      refs: [
        ["RoPE-Transformer", "Llama / GPT-NeoX", "2L, d=96, 4H, d_ff=256 (198K) · 稠密因果注意力"],
        ["MinGRU", "MinGRU / 线性 SSM", "3L, d=128 (182K) · 门控递推，外推稳、覆写弱"],
        ["Dilated-Conv", "WaveNet / ByteNet", "3L, dil=(1,2,4), d=128 (231K) · 局部高吞吐"]
      ]
    },
    en: {
      title: "LeetArch Architecture Leaderboard",
      subtitle: "Hard ≤ 1,000,000 parameter cap, CPU-cache-friendly execution, Full-S₂₅₆ blind byte-cipher judging. Multi-dimensional comparison of accuracy, parameter efficiency, and CPU latency.",
      link_repo: "GitHub Repo",
      link_wp: "Whitepaper",
      link_agent: "AGENT.md",
      m_models: "Evaluated Models",
      m_top: "Top Index Score",
      m_top_sub: "Equal-weight avg (0–100)",
      m_params: "Smallest Model",
      m_params_sub: "Cap: 1,000,000 / 4 MiB",
      m_cpu: "Fastest Total CPU",
      m_cpu_sub: "Single-thread pinned BLAS",
      sec_overview: "Index Overview (AA Index View)",
      c1_title: "LeetArch Index Ranking",
      c1_sub: "Equal-weight P01–P06 (Full-S₂₅₆ blind)",
      c1_abs: "Score",
      c1_eff: "Pts/100K",
      c2_title: "Pareto Efficiency Quadrant",
      c2_sub: "Top-left is better",
      c2_xp: "Params",
      c2_xc: "CPU Time",
      c3_title: "Task Profile (P01–P06)",
      c4_title: "Parameter Budget vs. 1M Cap",
      c5_title: "Single-Core CPU Time (s)",
      sec_table: "Detailed Evaluation Matrix",
      sec_table_meta: "Click headers to sort · Check rows to compare",
      f_all: "All",
      f_base: "Baselines",
      f_comm: "Community",
      search_ph: "Filter model / author / arch...",
      s_total: "Sort: Score",
      s_params: "Sort: Params",
      s_cpu: "Sort: CPU Time",
      th_model: "Model / Architecture",
      th_author: "Author",
      th_total: "Score",
      th_params: "Params",
      th_cpu: "CPU (s)",
      th_status: "Status",
      cmp_title: "Selected Models Comparison",
      cmp_clear: "Clear",
      sec_ref: "Built-in Baselines & Classic Counterparts / Submit",
      sec_ref_meta: "Pure NumPy · V_ALIGN = 264",
      rh_base: "Baseline",
      rh_classic: "Classic Family",
      rh_spec: "Spec & Bias",
      tab_dev: "Developer",
      tab_agent: "AI Agent",
      live_ok: "Live from GitHub",
      live_fb: "Local snapshot",
      live_sync: "Syncing...",
      updated: "Updated: ",
      no_row: "No matching entries",
      note_dev: "PRs must not edit leetarch/, problems/, judge_config.json, or workflows. CI runs blind eval automatically.",
      note_agent: "Point your AI Coding Agent at the repo and iterate following AGENT.md.",
      refs: [
        ["RoPE-Transformer", "Llama / GPT-NeoX", "2L, d=96, 4H, d_ff=256 (198K) · dense causal attn"],
        ["MinGRU", "MinGRU / Linear SSM", "3L, d=128 (182K) · gated scan, steady extrap."],
        ["Dilated-Conv", "WaveNet / ByteNet", "3L, dil=(1,2,4), d=128 (231K) · local throughput"]
      ]
    }
  };

  let lang = "zh";
  let cat = "all";
  let sortKey = "total_score";
  let sortAsc = false;
  let c1Mode = "abs";
  let c2Axis = "max_params_used";
  let cmdTab = "dev";
  let entries = [];
  let selected = new Set();
  let syncState = "sync";
  let updatedAt = "";

  const tip = document.getElementById("la-tip");
  const shortName = n => String(n || "").replace(" (Baseline)", "");
  const fmt = n => typeof n === "number" ? n.toLocaleString("en-US") : "-";
  const colorOf = idx => PALETTE[idx % PALETTE.length];
  const t = k => I18N[lang][k];

  function showTip(ev, html) {
    tip.innerHTML = html;
    tip.style.display = "block";
    tip.style.left = (ev.clientX + 12) + "px";
    tip.style.top = (ev.clientY + 12) + "px";
  }
  function hideTip() { tip.style.display = "none"; }

  function bindTips(container) {
    container.querySelectorAll("[data-tip]").forEach(el => {
      el.addEventListener("mousemove", ev => showTip(ev, el.getAttribute("data-tip")));
      el.addEventListener("mouseleave", hideTip);
    });
  }

  function val(e, k) {
    if (PROBLEMS.includes(k)) return Number((e.problem_scores && e.problem_scores[k]) || 0);
    if (k === "name") return String(e.name || "");
    return Number(e[k] || 0);
  }

  function applyI18n() {
    document.querySelectorAll("[data-i18n]").forEach(el => {
      const k = el.getAttribute("data-i18n");
      if (typeof I18N[lang][k] === "string") el.textContent = I18N[lang][k];
    });
    document.getElementById("la-search").placeholder = t("search_ph");
    document.getElementById("btn-zh").classList.toggle("active", lang === "zh");
    document.getElementById("btn-en").classList.toggle("active", lang === "en");
    document.getElementById("m-sync").textContent =
      syncState === "live" ? t("live_ok") : syncState === "fb" ? t("live_fb") : t("live_sync");
    if (updatedAt) document.getElementById("la-updated-meta").textContent = t("updated") + updatedAt;

    document.getElementById("la-ref-tbody").innerHTML = I18N[lang].refs.map(r => `
      <tr>
        <td class="l"><strong>${r[0]}</strong></td>
        <td class="l">${r[1]}</td>
        <td class="l" style="color:var(--ink-2); white-space:normal;">${r[2]}</td>
      </tr>
    `).join("");

    renderCmdTab();
  }

  function renderCmdTab() {
    document.getElementById("tab-dev").classList.toggle("active", cmdTab === "dev");
    document.getElementById("tab-agent").classList.toggle("active", cmdTab === "agent");
    if (cmdTab === "dev") {
      document.getElementById("la-cmd").textContent =
`git clone https://github.com/JachinShen/LeetArch.git
cd LeetArch && nix develop   # or: pip install -r requirements.txt
python3 leetarch.py audit submissions/solution.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 leetarch.py submit submissions/solution.py --fast`;
      document.getElementById("la-note").textContent = t("note_dev");
    } else {
      document.getElementById("la-cmd").textContent =
`OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 leetarch.py dev --problem P04 --fast
python3 leetarch.py audit submissions/solution.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 leetarch.py submit submissions/solution.py --fast`;
      document.getElementById("la-note").textContent = t("note_agent");
    }
  }

  function renderStrip() {
    document.getElementById("m-count").textContent = String(entries.length);
    const ac = entries.filter(e => e.status === "AC");
    if (!ac.length) return;
    document.getElementById("m-top").textContent = Math.max(...ac.map(e => Number(e.total_score || 0))).toFixed(2);
    document.getElementById("m-params").textContent = fmt(Math.min(...ac.map(e => Number(e.max_params_used || 0))));
    document.getElementById("m-cpu").textContent = Math.min(...ac.map(e => Number(e.total_cpu_sec || 0))).toFixed(2) + "s";
  }

  function renderIndexChart() {
    const svg = document.getElementById("svg-index");
    document.getElementById("c1-mode-abs").classList.toggle("active", c1Mode === "abs");
    document.getElementById("c1-mode-eff").classList.toggle("active", c1Mode === "eff");

    const rows = entries.map((e, i) => {
      const score = Number(e.total_score || 0);
      const eff = score / Math.max(0.1, Number(e.max_params_used || 1) / 100000);
      return { e, i, metric: c1Mode === "abs" ? score : eff };
    }).sort((a, b) => b.metric - a.metric);

    const W = 460, padL = 132, padR = 54, padT = 16, padB = 26;
    const rowH = Math.min(44, Math.max(26, (220 - padT - padB) / Math.max(1, rows.length)));
    const H = Math.max(160, padT + padB + rows.length * rowH);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);

    const maxM = Math.max(0.5, ...rows.map(r => r.metric)) * 1.18;
    const plotW = W - padL - padR;

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gx = padL + (plotW * g) / 4;
      const gv = ((maxM * g) / 4).toFixed(2);
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${H - padB}" stroke="#e4e4e7" stroke-width="1"/>`;
      out += `<text x="${gx}" y="${H - 8}" text-anchor="middle" font-size="9" fill="#71717a" font-family="monospace">${gv}</text>`;
    }

    rows.forEach((r, idx) => {
      const y = padT + idx * rowH + rowH * 0.22;
      const bh = Math.max(14, rowH * 0.56);
      const bw = Math.max(2, (r.metric / maxM) * plotW);
      const col = colorOf(r.i);
      const label = shortName(r.e.name);
      const tipHtml = `<strong>${r.e.name}</strong><br/>Score: ${Number(r.e.total_score).toFixed(2)}<br/>Params: ${fmt(r.e.max_params_used)}<br/>CPU: ${Number(r.e.total_cpu_sec).toFixed(2)}s`;
      out += `<text x="${padL - 8}" y="${y + bh * 0.68}" text-anchor="end" font-size="10.5" font-weight="600" fill="#111111">${label}</text>`;
      out += `<rect x="${padL}" y="${y}" width="${bw.toFixed(1)}" height="${bh.toFixed(1)}" fill="${col}" data-tip="${tipHtml.replace(/"/g, '&quot;')}"/>`;
      out += `<text x="${(padL + bw + 6).toFixed(1)}" y="${y + bh * 0.68}" font-size="10" font-weight="700" fill="#111111" font-family="monospace">${r.metric.toFixed(2)}</text>`;
    });

    svg.innerHTML = out;
    bindTips(svg);
  }

  function renderScatter() {
    const svg = document.getElementById("svg-scatter");
    const isP = c2Axis === "max_params_used";
    document.getElementById("c2-x-params").classList.toggle("active", isP);
    document.getElementById("c2-x-cpu").classList.toggle("active", !isP);

    const W = 380, H = 220, padL = 44, padR = 20, padT = 18, padB = 34;
    const pW = W - padL - padR, pH = H - padT - padB;
    const maxX = Math.max(isP ? 280000 : 10, ...entries.map(e => Number(e[c2Axis] || 0))) * 1.15;
    const maxY = Math.max(0.5, ...entries.map(e => Number(e.total_score || 0))) * 1.3;
    const sx = v => padL + (v / maxX) * pW;
    const sy = v => padT + pH - (v / maxY) * pH;

    let out = "";
    // Ideal top-left zone subtle tint
    out += `<rect x="${padL}" y="${padT}" width="${pW * 0.45}" height="${pH * 0.45}" fill="#0f766e" fill-opacity="0.05"/>`;
    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      const gx = padL + (pW * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 6}" y="${gy + 3}" text-anchor="end" font-size="9" fill="#71717a" font-family="monospace">${((maxY * (4 - g)) / 4).toFixed(2)}</text>`;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="#e4e4e7"/>`;
      const xl = isP ? Math.round((maxX * g) / 4000) + "K" : ((maxX * g) / 4).toFixed(1) + "s";
      out += `<text x="${gx}" y="${padT + pH + 14}" text-anchor="middle" font-size="9" fill="#71717a" font-family="monospace">${xl}</text>`;
    }
    out += `<line x1="${padL}" y1="${padT}" x2="${padL}" y2="${padT + pH}" stroke="#3f3f46"/>`;
    out += `<line x1="${padL}" y1="${padT + pH}" x2="${W - padR}" y2="${padT + pH}" stroke="#3f3f46"/>`;

    // Pareto frontier (lower x, higher y)
    const sorted = entries.map((e, i) => ({ x: Number(e[c2Axis] || 0), y: Number(e.total_score || 0), e, i })).sort((a, b) => a.x - b.x || b.y - a.y);
    const frontier = [];
    let bestY = -1;
    sorted.forEach(p => { if (p.y > bestY) { frontier.push(p); bestY = p.y; } });
    if (frontier.length > 1) {
      const pts = frontier.map(p => `${sx(p.x).toFixed(1)},${sy(p.y).toFixed(1)}`).join(" ");
      out += `<polyline points="${pts}" fill="none" stroke="#71717a" stroke-width="1" stroke-dasharray="3 3"/>`;
    }

    sorted.forEach(p => {
      const cx = sx(p.x), cy = sy(p.y), col = colorOf(p.i);
      const tipHtml = `<strong>${p.e.name}</strong><br/>Score: ${p.y.toFixed(2)}<br/>${isP ? "Params: " + fmt(p.x) : "CPU: " + p.x.toFixed(2) + "s"}`;
      out += `<circle cx="${cx.toFixed(1)}" cy="${cy.toFixed(1)}" r="6" fill="${col}" stroke="#ffffff" stroke-width="1.5" data-tip="${tipHtml.replace(/"/g, '&quot;')}"/>`;
      out += `<text x="${(cx + 8).toFixed(1)}" y="${(cy - 6).toFixed(1)}" font-size="9" font-weight="600" fill="#111111">${shortName(p.e.name)}</text>`;
    });

    out += `<text x="${padL + pW / 2}" y="${H - 4}" text-anchor="middle" font-size="9.5" fill="#52525b">${isP ? (lang === "zh" ? "参数量" : "Parameters") : (lang === "zh" ? "CPU 耗时 (s)" : "CPU Time (s)")}</text>`;
    svg.innerHTML = out;
    bindTips(svg);

    document.getElementById("scatter-legend").innerHTML = entries.map((e, i) =>
      `<span><i class="la-swatch" style="background:${colorOf(i)};"></i>${shortName(e.name)}</span>`
    ).join("");
  }

  function renderSlicesChart() {
    const svg = document.getElementById("svg-slices");
    const W = 320, H = 185, padL = 32, padR = 10, padT = 14, padB = 26;
    const pW = W - padL - padR, pH = H - padT - padB;
    const maxV = Math.max(2, ...entries.flatMap(e => PROBLEMS.map(p => Number((e.problem_scores && e.problem_scores[p]) || 0)))) * 1.15;
    const grpW = pW / PROBLEMS.length;
    const n = Math.max(1, entries.length);
    const barW = Math.min(12, (grpW - 10) / n);

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 5}" y="${gy + 3}" text-anchor="end" font-size="8.5" fill="#71717a" font-family="monospace">${((maxV * (4 - g)) / 4).toFixed(1)}</text>`;
    }
    PROBLEMS.forEach((p, pi) => {
      const gx = padL + pi * grpW;
      const startX = gx + (grpW - n * barW) / 2;
      entries.forEach((e, ei) => {
        const v = Number((e.problem_scores && e.problem_scores[p]) || 0);
        const bh = Math.max(1.5, (v / maxV) * pH);
        const bx = startX + ei * barW;
        const by = padT + pH - bh;
        const tipHtml = `<strong>${p}</strong> · ${shortName(e.name)}<br/>Score: ${v.toFixed(2)}`;
        out += `<rect x="${bx.toFixed(1)}" y="${by.toFixed(1)}" width="${(barW - 1).toFixed(1)}" height="${bh.toFixed(1)}" fill="${colorOf(ei)}" data-tip="${tipHtml.replace(/"/g, '&quot;')}"/>`;
      });
      out += `<text x="${(gx + grpW / 2).toFixed(1)}" y="${H - 8}" text-anchor="middle" font-size="9" font-weight="600" fill="#3f3f46" font-family="monospace">${p}</text>`;
    });
    svg.innerHTML = out;
    bindTips(svg);
    document.getElementById("slices-legend").innerHTML = entries.map((e, i) =>
      `<span><i class="la-swatch" style="background:${colorOf(i)};"></i>${shortName(e.name)}</span>`
    ).join("");
  }

  function renderBudgetChart() {
    const svg = document.getElementById("svg-params");
    const W = 320, H = 185, padL = 96, padR = 44, padT = 18, padB = 26;
    const pW = W - padL - padR, pH = H - padT - padB;
    const limit = 1000000;
    const rowH = pH / Math.max(1, entries.length);

    let out = "";
    [0, 250000, 500000, 750000, 1000000].forEach(tick => {
      const gx = padL + (tick / limit) * pW;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="${tick === limit ? '#b91c1c' : '#e4e4e7'}" stroke-dasharray="${tick === limit ? '3 2' : ''}"/>`;
      out += `<text x="${gx}" y="${H - 8}" text-anchor="middle" font-size="8" fill="${tick === limit ? '#b91c1c' : '#71717a'}" font-family="monospace">${tick === limit ? '1M' : Math.round(tick / 1000) + 'K'}</text>`;
    });

    entries.forEach((e, i) => {
      const valP = Number(e.max_params_used || 0);
      const y = padT + i * rowH + rowH * 0.25;
      const bh = Math.max(14, rowH * 0.5);
      const bw = Math.min(pW, (valP / limit) * pW);
      const pct = ((valP / limit) * 100).toFixed(1);
      const tipHtml = `<strong>${e.name}</strong><br/>${fmt(valP)} / 1,000,000 (${pct}%)`;
      out += `<text x="${padL - 6}" y="${y + bh * 0.68}" text-anchor="end" font-size="9.5" fill="#111111">${shortName(e.name)}</text>`;
      out += `<rect x="${padL}" y="${y}" width="${pW}" height="${bh}" fill="#f4f4f5"/>`;
      out += `<rect x="${padL}" y="${y}" width="${bw.toFixed(1)}" height="${bh}" fill="${colorOf(i)}" data-tip="${tipHtml.replace(/"/g, '&quot;')}"/>`;
      out += `<text x="${(padL + bw + 4).toFixed(1)}" y="${y + bh * 0.68}" font-size="8.5" fill="#3f3f46" font-family="monospace">${pct}%</text>`;
    });
    svg.innerHTML = out;
    bindTips(svg);
  }

  function renderCpuChart() {
    const svg = document.getElementById("svg-cpu");
    const W = 320, H = 185, padL = 96, padR = 42, padT = 18, padB = 26;
    const pW = W - padL - padR, pH = H - padT - padB;
    const sorted = entries.map((e, i) => ({ e, i })).sort((a, b) => Number(a.e.total_cpu_sec || 0) - Number(b.e.total_cpu_sec || 0));
    const maxC = Math.max(5, ...entries.map(e => Number(e.total_cpu_sec || 0))) * 1.15;
    const rowH = pH / Math.max(1, sorted.length);

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gx = padL + (pW * g) / 4;
      out += `<line x1="${gx}" y1="${padT}" x2="${gx}" y2="${padT + pH}" stroke="#e4e4e7"/>`;
      out += `<text x="${gx}" y="${H - 8}" text-anchor="middle" font-size="8" fill="#71717a" font-family="monospace">${((maxC * g) / 4).toFixed(0)}s</text>`;
    }
    sorted.forEach((item, idx) => {
      const c = Number(item.e.total_cpu_sec || 0);
      const y = padT + idx * rowH + rowH * 0.25;
      const bh = Math.max(14, rowH * 0.5);
      const bw = Math.max(2, (c / maxC) * pW);
      const tipHtml = `<strong>${item.e.name}</strong><br/>Total CPU: ${c.toFixed(2)}s`;
      out += `<text x="${padL - 6}" y="${y + bh * 0.68}" text-anchor="end" font-size="9.5" fill="#111111">${shortName(item.e.name)}</text>`;
      out += `<rect x="${padL}" y="${y}" width="${bw.toFixed(1)}" height="${bh}" fill="${colorOf(item.i)}" data-tip="${tipHtml.replace(/"/g, '&quot;')}"/>`;
      out += `<text x="${(padL + bw + 4).toFixed(1)}" y="${y + bh * 0.68}" font-size="8.5" fill="#3f3f46" font-family="monospace">${c.toFixed(2)}s</text>`;
    });
    svg.innerHTML = out;
    bindTips(svg);
  }

  function renderTable() {
    const q = (document.getElementById("la-search").value || "").trim().toLowerCase();
    let rows = entries.slice();
    if (cat !== "all") rows = rows.filter(e => (e.category || "community") === cat);
    if (q) rows = rows.filter(e =>
      String(e.name || "").toLowerCase().includes(q) ||
      String(e.author || "").toLowerCase().includes(q) ||
      String(CLASSIC_MAP[e.name] || "").toLowerCase().includes(q)
    );
    rows.sort((a, b) => {
      const av = val(a, sortKey), bv = val(b, sortKey);
      if (sortKey === "name") return sortAsc ? av.localeCompare(bv) : bv.localeCompare(av);
      if (av !== bv) return sortAsc ? av - bv : bv - av;
      if (a.total_score !== b.total_score) return b.total_score - a.total_score;
      if (a.max_params_used !== b.max_params_used) return a.max_params_used - b.max_params_used;
      return a.total_cpu_sec - b.total_cpu_sec;
    });

    document.querySelectorAll("table.la-tbl th[data-sort]").forEach(th =>
      th.classList.toggle("sorted", th.getAttribute("data-sort") === sortKey)
    );

    const tbody = document.getElementById("la-tbody");
    if (!rows.length) {
      tbody.innerHTML = `<tr><td colspan="14" class="c">${t("no_row")}</td></tr>`;
      return;
    }
    tbody.innerHTML = rows.map((e, i) => {
      const checked = selected.has(e.name) ? "checked" : "";
      const ref = e.classic_ref || CLASSIC_MAP[e.name] || "";
      const tag = e.category === "baseline" ? `<span class="la-tag-txt">base</span>` : "";
      const nm = e.url ? `<a href="${e.url}" target="_blank" rel="noopener">${e.name}</a>` : `<strong>${e.name}</strong>`;
      const pCells = PROBLEMS.map(p => {
        const v = Number((e.problem_scores && e.problem_scores[p]) || 0);
        const shade = v > 0 ? `rgba(15, 118, 110, ${(0.08 + (v / 100) * 0.25).toFixed(2)})` : "transparent";
        return `<td class="la-mono" style="background:${shade};">${v.toFixed(2)}</td>`;
      }).join("");
      const stCls = e.status === "AC" ? "la-status-ac" : "la-status-bad";
      return `
        <tr>
          <td class="c"><input type="checkbox" class="la-cb" data-name="${e.name}" ${checked}/></td>
          <td class="c la-mono">${i + 1}</td>
          <td class="l">${nm}${tag}${ref ? `<span class="la-subline">${ref}</span>` : ""}</td>
          <td class="l">${e.author || "community"}</td>
          <td class="la-mono"><strong>${Number(e.total_score || 0).toFixed(2)}</strong></td>
          ${pCells}
          <td class="la-mono">${fmt(e.max_params_used)}</td>
          <td class="la-mono">${Number(e.total_cpu_sec || 0).toFixed(2)}</td>
          <td class="c"><span class="${stCls}">${e.status || "AC"}</span></td>
        </tr>`;
    }).join("");

    tbody.querySelectorAll(".la-cb").forEach(cb => cb.addEventListener("change", () => {
      const n = cb.getAttribute("data-name");
      if (cb.checked) selected.add(n); else selected.delete(n);
      renderCompare();
    }));
  }

  function renderCompare() {
    const wrap = document.getElementById("la-cmp");
    const chosen = entries.map((e, i) => ({ e, i })).filter(x => selected.has(x.e.name));
    if (!chosen.length) { wrap.style.display = "none"; return; }
    wrap.style.display = "block";
    const svg = document.getElementById("svg-compare");
    const W = 780, H = 175, padL = 44, padR = 16, padT = 18, padB = 34;
    const pW = W - padL - padR, pH = H - padT - padB;
    const cats = ["TOTAL", ...PROBLEMS];
    const maxV = Math.max(2, ...chosen.flatMap(x => [Number(x.e.total_score || 0), ...PROBLEMS.map(p => Number((x.e.problem_scores && x.e.problem_scores[p]) || 0))])) * 1.15;
    const grpW = pW / cats.length;
    const bw = Math.min(22, (grpW - 22) / chosen.length);

    let out = "";
    for (let g = 0; g <= 4; g++) {
      const gy = padT + (pH * g) / 4;
      out += `<line x1="${padL}" y1="${gy}" x2="${W - padR}" y2="${gy}" stroke="#e4e4e7"/>`;
      out += `<text x="${padL - 6}" y="${gy + 3}" text-anchor="end" font-size="9" fill="#71717a" font-family="monospace">${((maxV * (4 - g)) / 4).toFixed(2)}</text>`;
    }
    cats.forEach((c, ci) => {
      const gx = padL + ci * grpW;
      const sx = gx + (grpW - chosen.length * bw) / 2;
      chosen.forEach((x, xi) => {
        const v = c === "TOTAL" ? Number(x.e.total_score || 0) : Number((x.e.problem_scores && x.e.problem_scores[c]) || 0);
        const bh = Math.max(2, (v / maxV) * pH);
        const by = padT + pH - bh;
        out += `<rect x="${(sx + xi * bw).toFixed(1)}" y="${by.toFixed(1)}" width="${(bw - 2).toFixed(1)}" height="${bh.toFixed(1)}" fill="${colorOf(x.i)}"/>`;
        out += `<text x="${(sx + xi * bw + (bw - 2) / 2).toFixed(1)}" y="${(by - 3).toFixed(1)}" text-anchor="middle" font-size="8" font-family="monospace" fill="#111111">${v.toFixed(2)}</text>`;
      });
      out += `<text x="${(gx + grpW / 2).toFixed(1)}" y="${H - 12}" text-anchor="middle" font-size="9.5" font-weight="700" fill="#111111" font-family="monospace">${c}</text>`;
    });
    svg.innerHTML = out;
  }

  function renderAll() {
    applyI18n();
    renderStrip();
    renderIndexChart();
    renderScatter();
    renderSlicesChart();
    renderBudgetChart();
    renderCpuChart();
    renderTable();
    renderCompare();
  }

  function applyData(data, state) {
    entries = Array.isArray(data && data.entries) ? data.entries : [];
    syncState = state;
    updatedAt = (data && data.updated_at) || "";
    if (data && data.version) document.getElementById("la-ver").textContent = "v" + data.version;
    renderAll();
  }

  // Events
  document.getElementById("btn-zh").addEventListener("click", () => { lang = "zh"; renderAll(); });
  document.getElementById("btn-en").addEventListener("click", () => { lang = "en"; renderAll(); });
  document.getElementById("c1-mode-abs").addEventListener("click", () => { c1Mode = "abs"; renderIndexChart(); });
  document.getElementById("c1-mode-eff").addEventListener("click", () => { c1Mode = "eff"; renderIndexChart(); });
  document.getElementById("c2-x-params").addEventListener("click", () => { c2Axis = "max_params_used"; renderScatter(); });
  document.getElementById("c2-x-cpu").addEventListener("click", () => { c2Axis = "total_cpu_sec"; renderScatter(); });
  document.getElementById("tab-dev").addEventListener("click", () => { cmdTab = "dev"; renderCmdTab(); });
  document.getElementById("tab-agent").addEventListener("click", () => { cmdTab = "agent"; renderCmdTab(); });
  document.getElementById("la-search").addEventListener("input", renderTable);
  document.getElementById("la-sort").addEventListener("change", ev => {
    sortKey = ev.target.value;
    sortAsc = (sortKey === "max_params_used" || sortKey === "total_cpu_sec");
    renderTable();
  });
  document.querySelectorAll(".la-fbtn[data-cat]").forEach(btn => btn.addEventListener("click", () => {
    document.querySelectorAll(".la-fbtn[data-cat]").forEach(b => b.classList.remove("active"));
    btn.classList.add("active");
    cat = btn.getAttribute("data-cat");
    renderTable();
  }));
  document.querySelectorAll("table.la-tbl th[data-sort]").forEach(th => th.addEventListener("click", () => {
    const k = th.getAttribute("data-sort");
    if (sortKey === k) sortAsc = !sortAsc;
    else { sortKey = k; sortAsc = (k === "max_params_used" || k === "total_cpu_sec" || k === "name"); }
    if (document.querySelector(`#la-sort option[value="${k}"]`)) document.getElementById("la-sort").value = k;
    renderTable();
  }));
  document.getElementById("la-cmp-clear").addEventListener("click", () => { selected.clear(); renderTable(); renderCompare(); });

  if (FALLBACK_DATA && Array.isArray(FALLBACK_DATA.entries)) applyData(FALLBACK_DATA, "sync");
  else applyI18n();

  fetch(REMOTE_URL, { cache: "no-store" })
    .then(r => { if (!r.ok) throw new Error("HTTP " + r.status); return r.json(); })
    .then(d => applyData(d, "live"))
    .catch(() => { syncState = "fb"; applyI18n(); });
})();
</script>
