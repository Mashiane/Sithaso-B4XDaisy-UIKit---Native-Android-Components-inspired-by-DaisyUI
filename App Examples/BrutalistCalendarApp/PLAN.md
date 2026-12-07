# Application Plan: BrutalistCalendarApp (Design #10)

## 1. Overview & Metadata
- **Project Name:** BrutalistCalendarApp
- **Folder:** `App Examples/BrutalistCalendarApp`
- **Package:** `com.b4x.daisy.brutalistcalendar`
- **Sleek Article Reference:** #10 Calendar App (Brutalist Chaos)
- **Status:** **Planned (Ready for Scaffolding)**

## 2. Original Sleek Prompt
> "Calendar app month view. Grid showing dates for the current month, events/appointments as colored blocks, small event dots for busy days, today highlighted, mini month navigation, event list below. Mobile app, single screen.
> **Style:** Brutalist Chaos style, asymmetric layout, overlapping elements, intentionally broken hierarchy, clashing fonts (mix of bold sans-serif and mono), raw and harsh aesthetic. Bold black outlines (2-3px), limited color palette (2-3 bold colors: black, white, and one bright accent like red or yellow), hard drop shadows, no alignment to standard grid, some rotated text elements. Unpolished, rebellious, anti-design, but more restrained with color."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: Entry shell, harsh audio alerts, anti-design theme wrapper.
- `B4XPageBrutalistCalendar.bas`:
  1. Raw Asymmetric Header: Pinned title "CALENDAR // RAW_v1", 3px solid black border with 4px 4px 0px #000000 hard drop shadow, neon yellow badge.
  2. Mini Month Navigator: Intentionally unaligned buttons `[ << PREV ]` and `[ NEXT >> ]` with brutalist mono font.
  3. Brutalist Month Grid: 7-column calendar matrix with thick 2px black outlines, clashing mono numbers, stark white/black cells, and neon red/yellow event indicator blocks.
  4. Today Spotlight: Offset, rotated date block with hard black shadow and high-contrast yellow background (#FFE500).
  5. Chaotic Agenda Stack: Overlapping appointment cards with intentionally staggered margins:
     - "09:30 AM - BOARDROOM CLASH" (Heavy black border, hard shadow)
     - "01:15 PM - PRODUCT LAUNCH // NO EXCUSES" (Red background, white mono text)
     - "06:00 PM - UNDERGROUND MUSIC EVENT" (Neon yellow, rotated tag)
  6. Action CTA: Chunky square button `[ + INJECT EVENT ]`.

## 4. Component Mapping (B4XDaisyUIKit)
| Feature Element | B4XDaisy Component | Configuration / Styling |
| :--- | :--- | :--- |
| Scroll Container | `B4XDaisyPageScroll` | Background=#FFFFFF, Raw borders, asymmetric padding |
| Top Navbar | `B4XDaisyNavbar` | Title="CHAOS // CALENDAR", Border=3px Black, Hard shadow |
| Month Navigator | `B4XDaisyButton` | Square (Rounded="none"), Border=2px Black, Background=#FFE500 |
| Month Matrix | Custom Grid / `B4XDaisyTable` | 2px solid black cell borders, Monospace date numbers |
| Today Highlight | `B4XDaisyCard` | Background=#FFE500 (Neon Yellow), 3px Black border, Hard shadow |
| Event Blocks | `B4XDaisyCard` | Hard drop shadow (4px 4px 0px #000), Overlapping offsets |
| Event Badges | `B4XDaisyBadge` | Rounded="none", Background=#FF2A00 (Raw Red), TextColor=#FFFFFF |
| Add Event Button | `B4XDaisyButton` | Text="+ INJECT EVENT", Bold uppercase, 3px Black border |

## 5. Technical Requirements & Conformance
- Anti-design Brutalist aesthetic: Hard 4px 4px 0px black drop shadows, 2-3px solid borders, zero corner radius.
- Color palette limited to Pure White (#FFFFFF), Deep Black (#000000), Raw Red (#FF2A00), and Toxic Yellow (#FFE500).
- Conforms to Hungarian naming conventions and standard B4X error trapping.
