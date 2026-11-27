library(shiny)

ui = fluidPage(
  tags$head(
    # Google Fonts: Titillium Web (F1 Broadcast feel), Inter (UI), JetBrains Mono (Telemetry numbers)
    tags$link(
      rel  = "stylesheet",
      href = "https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500;600&family=Titillium+Web:wght@600;700;900&display=swap"
    ),
    tags$style(HTML("
      :root {
        --f1-red: #e10600;
        --f1-red-hover: #b80500;
        --f1-red-soft: rgba(225, 6, 0, 0.08);
        --f1-carbon: #0f1117;
        --f1-carbon-2: #181c26;
        --f1-slate: #1e2433;
        --f1-bg: #f1f3f8;
        --f1-surface: #ffffff;
        --f1-border: #e2e6f0;
        --f1-text: #141824;
        --f1-muted: #5e6678;
        --f1-radius: 12px;
        --f1-shadow: 0 4px 20px rgba(15, 17, 23, 0.05), 0 1px 3px rgba(15, 17, 23, 0.04);
      }

      /* ==========================================================
         VIEW MODE SWITCHER (Segmented Pill Control)
         ========================================================== */
      .mode-switch-group {
        display: inline-flex;
        align-items: center;
        background: rgba(255, 255, 255, 0.08);
        border: 1px solid rgba(255, 255, 255, 0.14);
        padding: 3px;
        border-radius: 999px;
        gap: 2px;
      }
      body.classic-mode .mode-switch-group {
        background: #eef0f5;
        border-color: #d5d9e2;
      }
      .btn-ui-mode {
        border: none;
        background: transparent;
        color: #c5cad6;
        padding: 6px 14px;
        font-size: 12px;
        font-weight: 600;
        letter-spacing: 0.3px;
        border-radius: 999px;
        cursor: pointer;
        transition: all 0.18s ease;
      }
      body.classic-mode .btn-ui-mode {
        color: #495057;
      }
      .btn-ui-mode.active-mode {
        background: var(--f1-red);
        color: #ffffff !important;
        box-shadow: 0 2px 8px rgba(225, 6, 0, 0.35);
      }

      /* ==========================================================
         SHARED GRID ARCHITECTURE (Zero DOM Duplication)
         ========================================================== */
      .app-shell {
        display: grid;
        gap: 22px;
        align-items: start;
      }
      .area-controls  { grid-area: controls; }
      .area-summary   { grid-area: summary; }
      .area-workspace { grid-area: workspace; min-width: 0; }

      /* ==========================================================
         CLASSIC MODE (Standard Shiny Layout & Styling)
         ========================================================== */
      body.classic-mode {
        background-color: #ffffff;
        color: #333333;
      }
      body.classic-mode .pro-only {
        display: none !important;
      }
      body.classic-mode .classic-only {
        display: block !important;
      }
      body.classic-mode .app-shell {
        grid-template-columns: 25% minmax(0, 1fr);
        grid-template-rows: auto 1fr;
        grid-template-areas:
          'controls summary'
          'controls workspace';
        margin-top: 10px;
      }
      body.classic-mode .classic-well {
        min-height: 20px;
        padding: 19px;
        margin-bottom: 20px;
        background-color: #f5f5f5;
        border: 1px solid #e3e3e3;
        border-radius: 4px;
        box-shadow: inset 0 1px 1px rgba(0,0,0,.05);
      }
      body.classic-mode .pro-tab-section {
        display: block !important;
        margin-bottom: 28px;
      }
      @media (max-width: 768px) {
        body.classic-mode .app-shell {
          grid-template-columns: 1fr;
          grid-template-areas:
            'controls'
            'summary'
            'workspace';
        }
      }

      /* ==========================================================
         PRO TELEMETRY DASHBOARD MODE
         ========================================================== */
      body.pro-mode {
        background-color: var(--f1-bg);
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
        color: var(--f1-text);
        padding-bottom: 36px;
      }
      body.pro-mode .container-fluid {
        max-width: 1560px;
        padding-left: 24px;
        padding-right: 24px;
      }
      body.pro-mode .classic-only {
        display: none !important;
      }
      body.pro-mode .pro-only {
        display: block !important;
      }

      /* --- Top Broadcast Masthead --- */
      body.pro-mode .f1-masthead {
        background:
          repeating-linear-gradient(
            -45deg,
            rgba(255, 255, 255, 0.015),
            rgba(255, 255, 255, 0.015) 6px,
            transparent 6px,
            transparent 12px
          ),
          linear-gradient(120deg, var(--f1-carbon) 0%, var(--f1-carbon-2) 65%, #221419 100%);
        color: #ffffff;
        margin: 0 -24px 24px -24px;
        padding: 20px 32px;
        border-bottom: 3px solid var(--f1-red);
        box-shadow: 0 8px 24px rgba(15, 17, 23, 0.16);
        display: flex !important;
        justify-content: space-between;
        align-items: center;
        gap: 16px;
        flex-wrap: wrap;
      }
      .f1-brand-wrap {
        display: flex;
        align-items: center;
        gap: 16px;
      }
      .f1-red-bar {
        width: 6px;
        height: 46px;
        background: var(--f1-red);
        border-radius: 3px;
        transform: skewX(-14deg);
        box-shadow: 0 0 14px rgba(225, 6, 0, 0.6);
      }
      .f1-eyebrow {
        font-family: 'Titillium Web', sans-serif;
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 2px;
        color: #ff4d47;
        margin-bottom: 2px;
      }
      .f1-masthead h1 {
        font-family: 'Titillium Web', sans-serif;
        font-size: 24px;
        font-weight: 900;
        letter-spacing: 0.4px;
        margin: 0;
        line-height: 1.15;
        color: #ffffff;
      }
      .f1-subtitle {
        font-size: 12.5px;
        color: #9da6b8;
        margin: 3px 0 0 0;
      }
      .f1-masthead-right {
        display: flex;
        align-items: center;
        gap: 14px;
      }
      .f1-course-pill {
        font-size: 11px;
        font-weight: 600;
        letter-spacing: 0.6px;
        text-transform: uppercase;
        color: #cbd2e1;
        background: rgba(255, 255, 255, 0.06);
        border: 1px solid rgba(255, 255, 255, 0.12);
        padding: 6px 12px;
        border-radius: 6px;
      }

      /* --- Pro Grid Layout: Left Pit-Wall Rail + Right Telemetry Canvas --- */
      body.pro-mode .app-shell {
        grid-template-columns: 320px minmax(0, 1fr);
        grid-template-rows: auto 1fr;
        grid-template-areas:
          'controls workspace'
          'summary  workspace';
        gap: 20px;
      }
      @media (max-width: 1080px) {
        body.pro-mode .app-shell {
          grid-template-columns: 1fr;
          grid-template-areas:
            'controls'
            'summary'
            'workspace';
        }
      }

      /* --- Surface Cards --- */
      body.pro-mode .f1-panel {
        background: var(--f1-surface);
        border: 1px solid var(--f1-border);
        border-radius: var(--f1-radius);
        padding: 20px 22px;
        box-shadow: var(--f1-shadow);
      }
      body.pro-mode .f1-panel-accent {
        border-top: 3px solid var(--f1-red);
        overflow: visible;
      }
      body.pro-mode .area-controls {
        position: relative;
        z-index: 100;
        overflow: visible !important;
      }
      body.pro-mode .area-summary {
        position: relative;
        z-index: 1;
      }
      body.pro-mode .f1-panel-dark {
        background: linear-gradient(165deg, #141821 0%, #1b202c 100%);
        border: 1px solid #2a3142;
        color: #f1f4f9;
        border-radius: var(--f1-radius);
        padding: 18px 20px;
        box-shadow: 0 8px 22px rgba(15, 17, 23, 0.12);
      }

      /* --- Card Headers --- */
      .panel-kicker {
        font-family: 'Titillium Web', sans-serif;
        font-size: 10.5px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1.5px;
        color: var(--f1-red);
        margin-bottom: 2px;
      }
      .f1-panel-dark .panel-kicker {
        color: #ff5a52;
      }
      .panel-heading {
        font-family: 'Titillium Web', sans-serif;
        font-size: 17px;
        font-weight: 700;
        color: var(--f1-text);
        margin: 0 0 14px 0;
        padding-bottom: 10px;
        border-bottom: 1px solid var(--f1-border);
        display: flex;
        align-items: center;
        justify-content: space-between;
      }
      .f1-panel-dark .panel-heading {
        color: #ffffff;
        border-bottom-color: rgba(255, 255, 255, 0.1);
      }
      .panel-badge {
        font-family: 'JetBrains Mono', monospace;
        font-size: 10.5px;
        font-weight: 500;
        color: var(--f1-muted);
        background: #f3f5fa;
        border: 1px solid var(--f1-border);
        padding: 2px 8px;
        border-radius: 999px;
      }

      /* --- Form Inputs & Primary Action Button in Pro Mode --- */
      body.pro-mode .area-controls .shiny-input-container {
        width: 100% !important;
      }
      body.pro-mode #gp_select {
        position: relative;
        z-index: 30;
      }
      body.pro-mode #driver_select {
        position: relative;
        z-index: 20;
      }
      body.pro-mode .control-label {
        font-size: 12px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        color: #464e62;
        margin-bottom: 6px;
      }
      body.pro-mode .selectize-control {
        position: relative;
      }
      body.pro-mode .selectize-input {
        border-radius: 8px !important;
        border: 1px solid #cfd6e4 !important;
        padding: 9px 12px !important;
        box-shadow: none !important;
        font-weight: 500;
        transition: border-color 0.15s ease, box-shadow 0.15s ease;
      }
      body.pro-mode .selectize-input.focus {
        border-color: var(--f1-red) !important;
        box-shadow: 0 0 0 3px rgba(225, 6, 0, 0.12) !important;
      }
      body.pro-mode .selectize-dropdown {
        z-index: 9999 !important;
        border-radius: 8px !important;
        border: 1px solid #cfd6e4 !important;
        box-shadow: 0 12px 28px rgba(15, 17, 23, 0.18) !important;
        margin-top: 4px !important;
      }
      body.pro-mode .selectize-dropdown-content {
        max-height: 260px !important;
      }
      body.pro-mode .selectize-dropdown .active {
        background-color: var(--f1-red-soft) !important;
        color: var(--f1-red) !important;
        font-weight: 600;
      }
      body.pro-mode #show_driver_btn {
        position: relative;
        z-index: 1;
        background: linear-gradient(135deg, var(--f1-red) 0%, #c80500 100%);
        border: none;
        color: #ffffff;
        font-family: 'Titillium Web', sans-serif;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1px;
        font-size: 14px;
        padding: 11px 16px;
        border-radius: 8px;
        margin-top: 6px;
        box-shadow: 0 4px 12px rgba(225, 6, 0, 0.28);
        transition: transform 0.15s ease, box-shadow 0.15s ease, filter 0.15s ease;
      }
      body.pro-mode #show_driver_btn:hover {
        filter: brightness(1.06);
        transform: translateY(-1px);
        box-shadow: 0 6px 16px rgba(225, 6, 0, 0.38);
      }
      body.pro-mode #show_driver_btn:active {
        transform: translateY(0);
      }

      /* --- Ion.RangeSlider Custom F1 Red Styling --- */
      body.pro-mode .irs--shiny .irs-bar {
        background: var(--f1-red);
        border-top-color: var(--f1-red);
        border-bottom-color: var(--f1-red);
      }
      body.pro-mode .irs--shiny .irs-single {
        background-color: var(--f1-carbon);
        font-family: 'JetBrains Mono', monospace;
        font-size: 11px;
        border-radius: 4px;
      }
      body.pro-mode .irs--shiny .irs-handle {
        border: 2px solid var(--f1-red);
        background-color: #ffffff;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
      }

      /* --- Radio & Checkbox Polish --- */
      body.pro-mode .radio label,
      body.pro-mode .checkbox label {
        font-size: 13.5px;
        font-weight: 500;
        color: #262c3d;
        padding-top: 3px;
        padding-bottom: 3px;
      }
      body.pro-mode input[type='radio'],
      body.pro-mode input[type='checkbox'] {
        accent-color: var(--f1-red);
      }
      .control-divider {
        height: 1px;
        background: var(--f1-border);
        margin: 14px 0;
      }

      /* --- GP Summary Telemetry Readout --- */
      body.pro-mode #gp_summary {
        background: rgba(10, 12, 18, 0.55);
        color: #e9edf5;
        border: 1px solid rgba(255, 255, 255, 0.08);
        border-left: 3px solid var(--f1-red);
        border-radius: 8px;
        padding: 13px 14px;
        font-family: 'JetBrains Mono', Consolas, monospace;
        font-size: 12px;
        line-height: 1.65;
        margin: 0;
        white-space: pre-wrap;
      }

      /* --- Standby Empty State (before clicking Study a driver) --- */
      .standby-card {
        text-align: center;
        padding: 54px 32px !important;
      }
      .standby-icon {
        width: 56px;
        height: 56px;
        margin: 0 auto 16px auto;
        border-radius: 14px;
        background: var(--f1-red-soft);
        color: var(--f1-red);
        display: flex;
        align-items: center;
        justify-content: center;
      }
      .standby-title {
        font-family: 'Titillium Web', sans-serif;
        font-size: 22px;
        font-weight: 700;
        margin: 0 0 8px 0;
        color: var(--f1-text);
      }
      .standby-sub {
        max-width: 540px;
        margin: 0 auto 28px auto;
        font-size: 14px;
        color: var(--f1-muted);
        line-height: 1.55;
      }
      .standby-modules {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 14px;
        text-align: left;
        max-width: 820px;
        margin: 0 auto;
      }
      .standby-mod {
        background: #f8f9fc;
        border: 1px solid var(--f1-border);
        border-radius: 10px;
        padding: 14px 16px;
      }
      .standby-mod-num {
        font-family: 'JetBrains Mono', monospace;
        font-size: 11px;
        font-weight: 600;
        color: var(--f1-red);
        margin-bottom: 4px;
      }
      .standby-mod-title {
        font-weight: 700;
        font-size: 13.5px;
        margin-bottom: 4px;
        color: var(--f1-text);
      }
      .standby-mod-desc {
        font-size: 12px;
        color: var(--f1-muted);
        line-height: 1.45;
      }
      @media (max-width: 768px) {
        .standby-modules { grid-template-columns: 1fr; }
      }

      /* --- Segmented Module Navigation Bar --- */
      .pro-tabs-bar {
        display: flex;
        gap: 8px;
        background: #e5e9f2;
        padding: 5px;
        border-radius: 11px;
        margin-bottom: 18px;
        flex-wrap: wrap;
      }
      .pro-tab-btn {
        flex: 1 1 auto;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 9px;
        border: none;
        background: transparent;
        color: #454d60;
        font-family: 'Inter', sans-serif;
        font-size: 13.5px;
        font-weight: 600;
        padding: 10px 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.16s ease;
      }
      .pro-tab-btn:hover {
        color: var(--f1-text);
        background: rgba(255, 255, 255, 0.55);
      }
      .pro-tab-num {
        font-family: 'JetBrains Mono', monospace;
        font-size: 11px;
        font-weight: 600;
        padding: 2px 6px;
        border-radius: 5px;
        background: rgba(15, 17, 23, 0.08);
        color: #3b4254;
      }
      .pro-tab-btn.active-tab {
        background: var(--f1-surface);
        color: var(--f1-text);
        box-shadow: 0 2px 8px rgba(15, 17, 23, 0.08);
      }
      .pro-tab-btn.active-tab .pro-tab-num {
        background: var(--f1-red);
        color: #ffffff;
      }

      /* --- Tab Visibility & Split Workspace --- */
      body.pro-mode .pro-tab-section {
        display: none;
      }
      body.pro-mode .pro-tab-section.active-tab-pane {
        display: block;
        animation: fadeSlideIn 0.18s ease-out;
      }
      @keyframes fadeSlideIn {
        from { opacity: 0; transform: translateY(4px); }
        to   { opacity: 1; transform: translateY(0); }
      }
      body.pro-mode .pro-split-row {
        display: grid;
        grid-template-columns: minmax(0, 2.15fr) minmax(290px, 1fr);
        gap: 20px;
        align-items: start;
      }
      body.pro-mode .pro-stack {
        display: flex;
        flex-direction: column;
        gap: 18px;
      }
      @media (max-width: 992px) {
        body.pro-mode .pro-split-row {
          grid-template-columns: 1fr;
        }
      }

      /* --- Telemetry Tables (Mean/Quartiles & Correlations) --- */
      body.pro-mode table.table {
        width: 100%;
        margin-bottom: 0;
        border-collapse: separate;
        border-spacing: 0;
        font-size: 13px;
        border: 1px solid var(--f1-border);
        border-radius: 8px;
        overflow: hidden;
      }
      body.pro-mode table.table thead th {
        background: #f5f7fb;
        color: #4a5368;
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.6px;
        padding: 10px 12px;
        border-bottom: 1px solid var(--f1-border);
      }
      body.pro-mode table.table tbody td {
        padding: 9px 12px;
        border-top: 1px solid #eef1f7;
        font-family: 'JetBrains Mono', monospace;
        font-size: 12.5px;
        font-variant-numeric: tabular-nums;
      }
      body.pro-mode table.table tbody td:first-child {
        font-family: 'Inter', sans-serif;
        font-weight: 600;
        color: var(--f1-text);
      }
      body.pro-mode #simpson_table table.table tbody tr:first-child {
        background-color: rgba(225, 6, 0, 0.05);
      }

      /* --- Pedagogical Insight Callout --- */
      .insight-callout {
        background: linear-gradient(180deg, #f8f9fc 0%, #f2f5fa 100%);
        border: 1px solid var(--f1-border);
        border-left: 3px solid var(--f1-carbon);
        padding: 12px 14px;
        border-radius: 8px;
        font-size: 12.5px;
        line-height: 1.55;
        color: #434b5e;
        margin-top: 14px;
      }
      .insight-title {
        font-weight: 700;
        font-size: 11.5px;
        text-transform: uppercase;
        letter-spacing: 0.6px;
        color: var(--f1-carbon);
        margin-bottom: 4px;
      }
    ")),
    tags$script(HTML("
      function setUiMode(mode) {
        document.body.classList.remove('classic-mode', 'pro-mode');
        document.body.classList.add(mode + '-mode');
        document.querySelectorAll('.btn-ui-mode').forEach(function(btn) {
          btn.classList.toggle('active-mode', btn.getAttribute('data-mode') === mode);
        });
        if (window.jQuery) {
          $('.shiny-bound-output').trigger('shown');
        }
        window.dispatchEvent(new Event('resize'));
      }
      function setProTab(tabId) {
        document.querySelectorAll('.pro-tab-section').forEach(function(sec) {
          sec.classList.toggle('active-tab-pane', sec.id === tabId);
        });
        document.querySelectorAll('.pro-tab-btn').forEach(function(btn) {
          btn.classList.toggle('active-tab', btn.getAttribute('data-target') === tabId);
        });
        if (window.jQuery) {
          $('.shiny-bound-output').trigger('shown');
        }
        window.dispatchEvent(new Event('resize'));
      }
      document.addEventListener('DOMContentLoaded', function() {
        setUiMode('pro');
      });
    "))
  ),

  # ============================================================
  # 1. CLASSIC HEADER (Visible only in Classic UI mode)
  # ============================================================
  div(class = "classic-only",
      div(style = "display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; padding: 10px 0;",
          h2(style = "margin: 0;", "🏎️ 2025 Formula One Championship"),
          div(class = "mode-switch-group",
              tags$button(class = "btn-ui-mode", `data-mode` = "classic",
                          onclick = "setUiMode('classic')", "Classic UI"),
              tags$button(class = "btn-ui-mode active-mode", `data-mode` = "pro",
                          onclick = "setUiMode('pro')", "Pro Telemetry")
          )
      )
  ),

  # ============================================================
  # 2. PRO BROADCAST MASTHEAD (Visible only in Pro Telemetry mode)
  # ============================================================
  div(class = "f1-masthead pro-only",
      div(class = "f1-brand-wrap",
          div(class = "f1-red-bar"),
          div(
            div(class = "f1-eyebrow", "2025 FIA Formula One World Championship"),
            h1("Telemetry & Statistical Visualization Lab"),
            p(class = "f1-subtitle",
              "Scale Perception · Non-Parametric Kernel Density & Boxplot · Simpson's Paradox in Tyre Stints")
          )
      ),
      div(class = "f1-masthead-right",
          span(class = "f1-course-pill", "UniPd · Data Visualization"),
          div(class = "mode-switch-group",
              tags$button(class = "btn-ui-mode", `data-mode` = "classic",
                          onclick = "setUiMode('classic')", "Classic UI"),
              tags$button(class = "btn-ui-mode active-mode", `data-mode` = "pro",
                          onclick = "setUiMode('pro')", "Pro Telemetry")
          )
      )
  ),

  # ============================================================
  # 3. ADAPTIVE CSS-GRID SHELL
  #    - Pro Mode:     Left rail = [Controls + GP Summary], Right = [Tabbed Workspace]
  #    - Classic Mode: Left = [Controls], Right = [GP Summary + Stacked Plots]
  # ============================================================
  div(class = "app-shell",

      # --- AREA A: SESSION & DRIVER CONTROLS ---
      div(class = "area-controls classic-well f1-panel f1-panel-accent",
          div(class = "pro-only",
              div(class = "panel-kicker", "Pit-Wall Controls"),
              h4(class = "panel-heading",
                 "Session & Driver",
                 span(class = "panel-badge", "2025 Season"))
          ),
          uiOutput("gp_select"),
          uiOutput("driver_select"),
          actionButton("show_driver_btn", "Study a driver",
                       class = "btn-primary btn-block")
      ),

      # --- AREA B: GRAND PRIX CLASSIFICATION & PODIUM ---
      div(class = "area-summary f1-panel-dark",
          div(class = "pro-only",
              div(class = "panel-kicker", "Race Classification"),
              h4(class = "panel-heading", "Grand Prix Overview")
          ),
          verbatimTextOutput("gp_summary")
      ),

      # --- AREA C: ANALYTICAL WORKSPACE ---
      div(class = "area-workspace",

          # Standby screen in Pro Mode before clicking "Study a driver"
          conditionalPanel(
            "input.show_driver_btn == 0",
            div(class = "pro-only f1-panel standby-card",
                div(class = "standby-icon",
                    HTML("<svg width='28' height='28' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><polyline points='22 12 18 12 15 21 9 3 6 12 2 12'></polyline></svg>")
                ),
                h3(class = "standby-title", "Telemetry Stream Ready"),
                p(class = "standby-sub",
                  "Select a Grand Prix and Driver on the left pit-wall panel, then click 'Study a driver' to initialize lap-by-lap timing, kernel density estimation, and stint regressions."),
                div(class = "standby-modules",
                    div(class = "standby-mod",
                        div(class = "standby-mod-num", "MODULE 01"),
                        div(class = "standby-mod-title", "Scale & Strategy"),
                        div(class = "standby-mod-desc", "Inspect compound stints, Pit/SC rug events, and zero-baseline vs auto-scaled Y-axis distortion.")
                    ),
                    div(class = "standby-mod",
                        div(class = "standby-mod-num", "MODULE 02"),
                        div(class = "standby-mod-title", "KDE & Robustness"),
                        div(class = "standby-mod-desc", "Compare Gaussian, Rectangular, and |u| kernels, aligned boxplot, and Mean vs Quartile sensitivity.")
                    ),
                    div(class = "standby-mod",
                        div(class = "standby-mod-num", "MODULE 03"),
                        div(class = "standby-mod-title", "Simpson's Paradox"),
                        div(class = "standby-mod-desc", "Contrast negative overall fuel-burn trends against positive tyre-wear slopes within individual stints.")
                    )
                )
            )
          ),

          # Segmented Tab Navigation (Pro Mode only, once driver is loaded)
          conditionalPanel(
            "input.show_driver_btn > 0",
            div(class = "pro-only",
                div(class = "pro-tabs-bar",
                    tags$button(class = "pro-tab-btn active-tab", `data-target` = "tab-lap",
                                onclick = "setProTab('tab-lap')",
                                span(class = "pro-tab-num", "01"),
                                "Lap Telemetry & Scale"),
                    tags$button(class = "pro-tab-btn", `data-target` = "tab-kde",
                                onclick = "setProTab('tab-kde')",
                                span(class = "pro-tab-num", "02"),
                                "Race Pace KDE & Boxplot"),
                    tags$button(class = "pro-tab-btn", `data-target` = "tab-simpson",
                                onclick = "setProTab('tab-simpson')",
                                span(class = "pro-tab-num", "03"),
                                "Simpson's Paradox (Stints)")
                )
            )
          ),

          # ======================================================
          # MODULE 01: LAP TIME SCATTER PLOT & SCALE DISTORTION
          # ======================================================
          conditionalPanel(
            "input.show_driver_btn > 0",
            div(id = "tab-lap", class = "pro-tab-section active-tab-pane",
                div(class = "pro-split-row",
                    div(class = "f1-panel f1-panel-accent",
                        div(class = "pro-only",
                            div(class = "panel-kicker", "Chronological Telemetry"),
                            h4(class = "panel-heading",
                               "Lap-by-Lap Pace & Tyre Strategy",
                               span(class = "panel-badge", "Scatter + Rug"))
                        ),
                        plotOutput("lap_time_plot", height = "480px")
                    ),
                    div(class = "f1-panel",
                        div(class = "pro-only",
                            div(class = "panel-kicker", "Visual Perception"),
                            h4(class = "panel-heading", "Axis Scale Parameters")
                        ),
                        radioButtons("lap_time_plot_scale", "Choose the scale: ",
                                     choiceValues = c("Default", "Non default"),
                                     choiceNames  = c("Auto-scaled (min to max)", "Zero-baseline (0 to max)")),
                        div(class = "pro-only insight-callout",
                            div(class = "insight-title", "Perceptual Insight"),
                            tags$b("Auto-scaled"), " focuses on the active racing band (~80–100 s) so fuel burn, tyre degradation, and Safety Car spikes are legible.", br(), br(),
                            tags$b("Zero-baseline"), " anchors Y at 0 s: truthful to absolute magnitude, yet compresses lap-to-lap variance into a nearly flat line."
                        )
                    )
                )
            )
          ),

          # ======================================================
          # MODULE 02: RACE PACE KDE, BOXPLOT & ROBUSTNESS
          # ======================================================
          conditionalPanel(
            "input.show_driver_btn > 0",
            div(id = "tab-kde", class = "pro-tab-section",
                div(class = "pro-split-row",
                    div(class = "pro-stack",
                        div(class = "f1-panel f1-panel-accent",
                            div(class = "pro-only",
                                div(class = "panel-kicker", "Non-Parametric Distribution"),
                                h4(class = "panel-heading",
                                   "Kernel Density Estimate & Aligned Boxplot",
                                   span(class = "panel-badge", "KDE + Boxplot"))
                            ),
                            plotOutput("race_pace_plot", height = "510px")
                        ),
                        div(class = "f1-panel",
                            div(class = "pro-only",
                                div(class = "panel-kicker", "Order Statistics vs Moment Estimators"),
                                h4(class = "panel-heading",
                                   "Location & Spread Summary",
                                   span(class = "panel-badge", "Seconds"))
                            ),
                            tableOutput("race_pace_stats")
                        )
                    ),
                    div(class = "f1-panel",
                        div(class = "pro-only",
                            div(class = "panel-kicker", "Estimator Controls"),
                            h4(class = "panel-heading", "Kernel & Contamination")
                        ),
                        radioButtons("race_pace_kernel", "Choose the kernel:",
                                     choiceValues = c("gaussian", "rectangular", "custom"),
                                     choiceNames  = c("Gaussian (Normal)", "Rectangular", "Custom (|u| - Activity 8.1)")),
                        div(class = "pro-only control-divider"),
                        sliderInput("bandwidth", "Choose the bandwidth multiplier (adjust): ",
                                    min = 0.1, max = 3, value = 1, step = 0.1),
                        div(class = "pro-only control-divider"),
                        checkboxInput("show_individual_kernels", "Show individual kernel contributions", value = FALSE),
                        checkboxInput("include_contamination", "Include Pit/SC/VSC laps", value = FALSE),
                        div(class = "pro-only insight-callout",
                            div(class = "insight-title", "Outlier Sensitivity"),
                            "Including Pit/SC/VSC laps injects extreme right-tail outliers (~110–150 s). Notice how ",
                            tags$code("bw.nrd0"), " inflates and oversmooths the main race pace mode, while the ",
                            tags$b("Mean"), " shifts substantially compared to the ",
                            tags$b("Quartiles (Q1, Median, Q3)"), " and aligned boxplot."
                        )
                    )
                )
            )
          ),

          # ======================================================
          # MODULE 03: SIMPSON'S PARADOX (STINTS)
          # ======================================================
          conditionalPanel(
            "input.show_driver_btn > 0",
            div(id = "tab-simpson", class = "pro-tab-section",
                div(class = "pro-split-row",
                    div(class = "f1-panel f1-panel-accent",
                        div(class = "pro-only",
                            div(class = "panel-kicker", "Marginal vs Conditional Association"),
                            h4(class = "panel-heading",
                               "Overall Normal Laps vs Stratified Tyre Stints",
                               span(class = "panel-badge", "Lap > 1"))
                        ),
                        plotOutput("simpson_plot", height = "580px")
                    ),
                    div(class = "f1-panel",
                        div(class = "pro-only",
                            div(class = "panel-kicker", "Linear Trend & Confounding"),
                            h4(class = "panel-heading", "OLS Fit & Pearson's r")
                        ),
                        checkboxInput("show_simpson_lm", "Show linear regression lines (lm)", value = FALSE),
                        div(class = "pro-only control-divider"),
                        tableOutput("simpson_table"),
                        div(class = "pro-only insight-callout",
                            div(class = "insight-title", "Why does the sign flip?"),
                            tags$b("Marginal (Overall):"), " burning ~100 kg of fuel lightens the car (~0.03 s/lap faster) and pit stops fit fresh rubber, often yielding ", tags$b("r < 0"), ".", br(), br(),
                            tags$b("Conditional (By Stint):"), " holding the tyre set fixed exposes thermal & mechanical wear, often reversing the slope to ", tags$b("r > 0"), "."
                        )
                    )
                )
            )
          )
      )
  )
)
