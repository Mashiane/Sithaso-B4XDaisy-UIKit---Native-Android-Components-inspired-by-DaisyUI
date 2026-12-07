# Application Plan: FlightTrackerApp (Design #8)

## 1. Overview & Metadata
- **Project Name:** FlightTrackerApp
- **Folder:** `App Examples/FlightTrackerApp`
- **Package:** `com.b4x.daisy.flighttracker`
- **Sleek Article Reference:** #8 Flight Tracker App (Travel-Ready Aesthetic)
- **Status:** **Planned (Ready for Scaffolding)**

## 2. Original Sleek Prompt
> "Design a flight tracker app with clean, modern, travel-ready aesthetics.
> **Visual Style:** Palette: Soft light mode, off-white base (#f5f5f7), pure white cards (#ffffff), vibrant blue primary (#007aff). Typography: Clean geometric sans-serif (SF Pro, Inter), bold flight codes, medium info text, light metadata. Cards: Rounded corners (16-20px), soft shadows for elevation, white on light gray background. Route timeline: Clean horizontal line with plane icon, progress indicator in blue. Airport codes: Extra large bold (JFK, LAX style). Status badges: Rounded pill shape with colored background and white text. Icons: Minimal line style, airline logos in brand colors. Spacing: Generous padding, clear section separation, breathable layout. Interactive elements: Blue accent for tappable items, subtle press states.
> **Mood:** Travel-ready confidence, organized, trustworthy, stress-reducing. Makes tracking flights feel effortless."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: Entry shell, flight alerts, SweetAlert baggage notifications.
- `B4XPageFlightTracker.bas`:
  1. Header & Search: Pinned navbar + flight number input (`B4XDaisyInput`: "Search flight, e.g. BA 178").
  2. Hero Active Flight Card:
     - Prominent extra-large airport codes: **LHR** (11:25 AM) ✈️ ➔ **JFK** (02:40 PM).
     - Flight Status Pill: `B4XDaisyBadge` ("ON TIME" - Vibrant Blue #007aff / Emerald Green).
     - Route Timeline Bar: Horizontal path with plane progress icon (65% completed, 2h 15m remaining).
  3. Key Airport Info Grid: `B4XDaisyStat` (Terminal: 5, Gate: B22, Baggage: Carousel 4, Aircraft: B777).
  4. Live Destination Weather: JFK arrival conditions (21°C, Sunny, Mild winds).
  5. Digital Boarding Pass Preview: Card with barcode placeholder, Seat 14A, Group 2.
  6. Notification Switch: `B4XDaisyToggle` ("Live flight delay alerts").

## 4. Component Mapping (B4XDaisyUIKit)
| Feature Element | B4XDaisy Component | Configuration / Styling |
| :--- | :--- | :--- |
| Scroll Container | `B4XDaisyPageScroll` | Base=#F5F5F7, PagePadding=16dip, YGap=14dip |
| Top App Bar | `B4XDaisyNavbar` | Title="SkyTrack", Variant="ghost", Subtitle="Active Flights" |
| Flight Search | `B4XDaisyInput` | Rounded="rounded-xl", LeadingIcon="search", Placeholder="Search flight..." |
| Hero Flight Card | `B4XDaisyCard` | Background=#FFFFFF, Rounded="rounded-2xl", Shadow="md" |
| Status Pill | `B4XDaisyBadge` | Variant="info" or "success", Rounded="rounded-full", Text="ON TIME" |
| Flight Timeline | `B4XDaisyProgress` | Value=65, Max=100, Variant="info" (#007aff) |
| Flight Details | `B4XDaisyStat`, `B4XDaisyStatItem` | EqualWidths=True, Terminal, Gate, Carousel, Aircraft |
| Notification Toggle | `B4XDaisyToggle` | Variant="primary", Checked=True |

## 5. Technical Requirements & Conformance
- Clean, stress-reducing travel UI with breathable whitespace.
- Conforms to Hungarian naming conventions and structured logging.
