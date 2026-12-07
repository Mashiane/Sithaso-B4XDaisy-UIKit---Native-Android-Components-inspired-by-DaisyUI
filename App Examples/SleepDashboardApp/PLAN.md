# Application Plan: SleepDashboardApp (Design #1)

## 1. Overview & Metadata
- **Project Name:** SleepDashboardApp
- **Folder:** `App Examples/SleepDashboardApp`
- **Package:** `com.sithaso.sleepdashboardapp`
- **Sleek Article Reference:** #1 Sleep Tracking App (Ethereal Glassmorphism)
- **Status:** **Implemented with SithasoMPACharts (Wave + Radial)**

## 2. Original Sleek Prompt
> "Sleep dashboard home screen. Sleep quality score, sleep stages visualization (deep, light, REM with wave chart), smart alarm widget.
> **Visual Style:** Ethereal glassmorphism. Deep indigo to purple gradient background, frosted glass cards with soft blur effect, glowing breathing circle with subtle aurora shimmer, semi-transparent white text, iridescent accent colors (soft lavender, mint, pale gold), flowing organic shapes, soft shadows and glows.
> **Mood:** Transcendent and calming. Like floating in a peaceful cosmic space. Dreamlike, mystical, deeply relaxing. Premium meditation aesthetic that feels otherworldly yet grounded."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: Global shell, SweetAlert, AppLoader, and navigation coordinator.
- `B4XPageSleepDashboard.bas`: Dark cosmic sleep dashboard with pinned navbar, aurora-wrapped radial sleep score (`CHART_RADIAL`), Deep/Light/REM breakdown tiles (`B4XDaisyStat`), cubic Bezier wave chart (`SithasoMPACharts` `CHART_LINE`) with interactive point inspection, and Smart Alarm widget + CTA.
- `B4XPageSmartAlarm.bas`: Sub-page for scheduling wakeup cycles based on REM phases.

## 4. Component Mapping (B4XDaisyUIKit + SithasoMPACharts)
| Feature Element | Component | Configuration / Props |
| :--- | :--- | :--- |
| Screen Frame | `B4XDaisyPageScroll` | Dark indigo surface `#13112E`, `AutoFit` at end of `RenderContent` |
| Pinned Navigation | `B4XDaisyNavbar` | Title="Sleep Sanctuary", deep indigo `#1E1B4B`, Height=56dip |
| Glowing Breathing Ring | `B4XDaisyAura` + `SithasoMPACharts` | `Style="holo"`, `CHART_RADIAL`, `87%`, `7h 45m Rest`, soft lavender `#C084FC` |
| Sleep Stages Breakdown | `B4XDaisyStat`, `B4XDaisyStatItem` | Deep (23%), Light (52%), REM (25%) metrics |
| Sleep Stages Wave Chart | `SithasoMPACharts` (`CHART_LINE`) | `LineMode = 2` (Cubic Bezier), `DrawFilledEnabled = True`, `FillGradient = True`, Deep/Light/REM series |
| Wave Point Readout | `B4XDaisyBadge` | Updates dynamically via `waveChart_ValueSelected` |
| Smart Alarm Widget | `B4XDaisyAlert` + `B4XDaisyButton` | `warning`/`soft` preview card + single primary CTA navigating to `smart_alarm` |
