# Application Plan: SwissStopwatchApp (Design #7)

## 1. Overview & Metadata
- **Project Name:** SwissStopwatchApp
- **Folder:** `App Examples/SwissStopwatchApp`
- **Package:** `com.b4x.daisy.swissstopwatch`
- **Sleek Article Reference:** #7 Stopwatch App (Swiss International Style)
- **Status:** **Planned (Ready for Scaffolding)**

## 2. Original Sleek Prompt
> "Mobile UI, Swiss International Style. Extreme minimalism, rigid grid system. Massive bold Helvetica typography as the main visual element. High whitespace, off-white background (#F5F5F5) with single primary accent color (International Red). Structural lines, no shadows, flat design.
> Stopwatch and timer. Elapsed time '00:45.32' dominates the screen in bold black text. Lap times listed below in a clean table without borders. 'Start' and 'Stop' controls are simple red and black geometric squares. Precision aesthetic."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: High-precision timer loop shell, sound chimes, state manager.
- `B4XPageSwissStopwatch.bas`:
  1. Grid Header: Swiss typography header ("CHRONO // SYSTEM 01", 1px structural dividing lines, Helvetica style).
  2. Monumental Digital Display: Giant bold elapsed time label (`00:45.32`) dominating the upper half, zero shadows, pure black on off-white (#F5F5F5).
  3. Flat Geometric Controls:
     - Pure Black Square: `[ START / STOP ]`
     - International Red Square: `[ LAP / RESET ]` (#E2001A)
     - Flat 0px corner radius, zero elevation, rigid mathematical alignment.
  4. Borderless Lap Table: `B4XDaisyTable` without grid lines, displaying Lap Index, Split Time, Total Time with high whitespace and tabular monospace numerals.
  5. Precision Metadata Footer: Structural grid markers, sample interval indicator (1/100s).

## 4. Component Mapping (B4XDaisyUIKit)
| Feature Element | B4XDaisy Component | Configuration / Styling |
| :--- | :--- | :--- |
| Screen Base | `B4XDaisyPageScroll` | Background=#F5F5F5 (Off-White), Flat, Zero elevation |
| Header Line | `B4XDaisyNavbar` | Title="CHRONOMETRIE 01", Minimal, Variant="ghost" |
| Time Display | Custom `Label` / `B4XView` | Font: Heavy Sans-Serif, 72sp, Color: #111111, Alignment: Center |
| Controls Deck | `B4XDaisyButton` | Square (Rounded="none"), Colors: International Red (#E2001A) & Black (#000000) |
| Lap History | `B4XDaisyTable` | Borderless=True, Striped=False, Compact=True, Tabular figures |
| Split Indicators | `B4XDaisyBadge` | Minimal flat tags for fastest/slowest lap |

## 5. Technical Requirements & Conformance
- Resumable sub or timer loop firing at 10ms intervals for 1/100s precision without blocking main UI thread.
- Strictly adhere to Swiss grid rules: zero shadows, 100% flat geometry, generous whitespace.
