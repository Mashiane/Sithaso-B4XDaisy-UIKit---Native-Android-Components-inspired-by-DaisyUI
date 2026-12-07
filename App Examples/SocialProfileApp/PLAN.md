# Application Plan: SocialProfileApp (Design #3)

## 1. Overview & Metadata
- **Project Name:** SocialProfileApp
- **Folder:** `App Examples/SocialProfileApp`
- **Package:** `com.b4x.daisy.socialprofile`
- **Sleek Article Reference:** #3 Social Media Profile (Three Style Variations)
- **Status:** **Planned (Ready for Scaffolding)**

## 2. Original Sleek Prompt
> "Social media profile screen. Profile photo at top center, username below, bio text, follower/following/posts counts in a row, 'Follow' and 'Message' buttons, posts grid (3x3) below. Tab navigation (grid, saved, tagged).
> **Style Variations:**
> 1. *Pastel Friendly:* Soft cream/white background, rounded elements, pastel accent colors (soft pink, lavender, mint), approachable and warm.
> 2. *Clean Minimal:* Soft white background, rounded pill-shaped liquid glass navigation bar at bottom (dark charcoal/black with white icons), semi-transparent blur effect, modern iOS aesthetic.
> 3. *Dark Mode Sleek:* Deep charcoal background (#1a1a1a), subtle card surfaces, clean sans-serif typography, white text, soft purple or blue accent for buttons/highlights."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: Central shell with dynamic theme switcher (Pastel Friendly, Clean Minimal, Dark Sleek).
- `B4XPageProfile.bas`:
  1. Profile Header: Centered avatar (`B4XDaisyAvatar`) with verification badge and online status ring.
  2. Bio Section: Name, handle (@alex.creates), bio description with hashtags, and website link.
  3. Metrics Row: 3-column stats (`B4XDaisyStat`: Posts: 142, Followers: 28.5K, Following: 412).
  4. Actions: Primary "Follow" button + Outline "Message" button + Share icon button.
  5. Content Tabs: `B4XDaisyTabs` (Grid, Saved, Tagged).
  6. Media Grid: 3x3 responsive gallery cards showcasing image posts with like/view counts.
  7. Bottom Bar: Floating pill navigation dock (`B4XDaisyDock` / `B4XDaisyBottomNavigation`).

## 4. Component Mapping (B4XDaisyUIKit)
| Feature Element | B4XDaisy Component | Configuration / Styling |
| :--- | :--- | :--- |
| Scroll View | `B4XDaisyPageScroll` | Responsive padding, auto-centering |
| Avatar | `B4XDaisyAvatar` | Size="xl", Ring=True, RingColor="primary", Shape="circle" |
| Stat Row | `B4XDaisyStat` | Orientation="horizontal", EqualWidths=True, Shadow="none" |
| Action Buttons | `B4XDaisyButton` | Follow (Variant="primary"), Message (Variant="outline") |
| Navigation Tabs | `B4XDaisyTabs` | TabType="bordered" or "lifted", Items=["Grid", "Saved", "Tagged"] |
| Posts Grid | `B4XDaisyCard` | 3-column grid layout, square aspect ratio |
| Floating Dock | `B4XDaisyDock` / `BottomNavigation` | Rounded="rounded-full", Glassmorphic or charcoal blur |

## 5. Technical Requirements & Conformance
- Grid images dynamically resize based on `UsableWidth / 3`.
- Theme switcher updates colors instantly without reloading page stack.
