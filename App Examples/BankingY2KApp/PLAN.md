# Application Plan: BankingY2KApp (Design #6)

## 1. Overview & Metadata
- **Project Name:** BankingY2KApp
- **Folder:** `App Examples/BankingY2KApp`
- **Package:** `com.b4x.daisy.bankingy2k`
- **Sleek Article Reference:** #6 Banking App (Y2K Nostalgic Style)
- **Status:** **Planned (Ready for Scaffolding)**

## 2. Original Sleek Prompt
> "Banking app home screen. Account balance at top, credit/debit cards displayed (card carousel), quick actions buttons (transfer, pay, deposit), recent transactions list with icons and amounts. Bottom navigation bar. Mobile app, single screen.
> **Style:** Y2K/Early 2000s aesthetic. Glossy gradient buttons with metallic shine, skeuomorphic elements (beveled edges, embossed text, drop shadows), bright saturated colors (hot pink, electric blue, lime green, chrome silver). Bubbly rounded shapes, glassy reflections, gradients everywhere, nostalgic Windows XP/early smartphone vibes. Playful and nostalgic but overwhelming, borderline tacky."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: Shell with retro sound effect hooks, Y2K chrome styling.
- `B4XPageBankingHome.bas`:
  1. Glossy Retro Header: Chrome gradient banner, "CYBER//BANK 2000", animated marquee text.
  2. Glossy Balance Card: Beveled card with metallic gradient, embossed balance text ("$18,450.92"), neon green indicator.
  3. Holographic Card Carousel: `B4XDaisyCarousel` displaying skeuomorphic holographic credit cards (Cyber Platinum, Neon Vapor Debit).
  4. Bubbly Quick Actions: 4 pill buttons with glossy reflection gradients (Send Money, Pay Bills, ATM Cash, Top-Up).
  5. Recent Transactions List: High-contrast retro cards with saturated category badges (Arcade, Cyber Cafe, Music Store).
  6. Y2K Bottom Navigation: Glossy bottom bar with beveled bubble icons (Vault, Cards, Transfer, Help).

## 4. Component Mapping (B4XDaisyUIKit)
| Feature Element | B4XDaisy Component | Configuration / Styling |
| :--- | :--- | :--- |
| Scroll Container | `B4XDaisyPageScroll` | Background: Electric Cyan / Silver gradient |
| Header Banner | `B4XDaisyNavbar` | Title="CyberBank 2000", Variant="secondary", Glossy |
| Balance Container | `B4XDaisyCard` | Bordered=True, Beveled borders, Shadow="2xl", Hot Pink/Cyan |
| Card Carousel | `B4XDaisyCarousel` | Swipeable holographic card container, DisallowParentIntercept |
| Action Buttons | `B4XDaisyButton` | Pill shapes, saturated colors (Lime Green, Hot Pink, Electric Blue) |
| Transaction Badges | `B4XDaisyBadge` | Variant="accent", Glossy reflection effect |
| Bottom Bar | `B4XDaisyBottomNavigation` | Y2K bubble icons with embossed border |

## 5. Technical Requirements & Conformance
- Carousel swipe gestures must invoke `DisallowParentIntercept` to prevent vertical scroll takeover.
- High-contrast nostalgic colors: Hot Pink (#FF1493), Electric Blue (#00F0FF), Lime (#39FF14), Chrome (#E0E0E0).
