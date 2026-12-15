# Theme Component Conformance Audit

Branch: `feature/theme-engine-phase1`  
Scope: source-level audit of the registered B4XDaisyUIKit components and their theme refresh paths.  
Runtime status: **not yet compiled or exercised in B4A**.

## Executive findings

The registry work originally covered 36 components. This audit found two additional components, `B4XDaisyLoading` and `B4XDaisyOTP`, that resolve semantic theme tokens during rendering but were not registered. Both are now registered and expose `UpdateTheme` hooks.

The audit also found that inactive tab content is detached from the visible page tree by `B4XDaisyTab.Refresh`. A normal page-tree traversal therefore cannot reach registered components inside inactive tabs. The theme module now exposes `UpdateThemeTree`, and the Tab component invokes it for every cached content panel after refreshing its own tab chrome. The registry's per-pass deduplication prevents the active tab subtree from being refreshed twice during a normal page theme pass.

These changes improve source-level coverage. They do not establish runtime correctness until the B4A project is compiled and exercised.

## Conformance inventory

“Refresh path” means the component's `UpdateTheme` hook re-applies styling through its existing refresh/render/layout path. A component may delegate styling to child components and need not call token resolvers directly.

| Component | Source-level refresh path | Audit notes |
|---|---|---|
| Accordion | `UpdateTheme → Refresh` | Child Collapse controls are registered independently; parent no longer loops over child theme hooks. |
| BoomMenu | `UpdateTheme → Refresh` | Uses explicit piece/button colours and fixed white label/icon colours. No direct semantic token resolution found. Treat as a manual-palette component; theme harmonisation remains a design decision. |
| Breadcrumbs | `UpdateTheme → Refresh` | Uses base-content token for crumb text/separators. |
| Button | `UpdateTheme → Refresh` | Resolves base, semantic variant, text and border colours. Explicit component colour properties remain overrides. |
| Card | `UpdateTheme → Refresh` | Resolves base/variant colours and border token; child part text is updated by the card refresh path. |
| Carousel | `UpdateTheme → Refresh` | Background variant is resolved. Navigation overlays currently use fixed translucent-black backgrounds and white glyphs; indicator colours are explicit properties. |
| CarouselItem | `UpdateTheme → Refresh` | Refreshes its own shape/surface state; verify custom child content separately if it contains registered components. |
| Checkbox | `UpdateTheme → Refresh` | Resolves base and semantic colours for checked, unchecked, disabled and validation states. |
| Collapse | `UpdateTheme → Refresh` | Resolves surface, border, title and content colours. |
| Countdown | `UpdateTheme → Refresh` | Resolves background variant and base-300 border; CountdownItem controls are registered independently. |
| CountdownItem | `UpdateTheme → Refresh` | Resolves background, text and border colours from active tokens. |
| Diff | `UpdateTheme → Refresh` | Resolves base surface, divider and handle colours. |
| Dock | `UpdateTheme → Refresh` | Resolves base surface/text and derives border/item/badge colours. |
| Drawer | `UpdateTheme → Refresh` | Refresh path re-applies surface and semantic styling. |
| Dropdown | `UpdateTheme → Refresh` | Explicitly refreshes its Menu subtree through the registry helper; detached menu is also unregistered on parent teardown. |
| DualRange | `UpdateTheme → Refresh` | Recomputes track, progress, thumb, label and focus colours from active tokens. |
| Fab | `UpdateTheme → Refresh` | Rebuilds/synchronises trigger and action surfaces; uses base-content token for action labels. |
| FileInput | `UpdateTheme → Refresh` | Resolves base, semantic, placeholder, button, border and validation colours. |
| Filter | `UpdateTheme → Refresh` | Delegates visual state to child Buttons. Parent currently calls child `Refresh` directly, so child theme work can be repeated when the registry later visits those children. |
| Hover3d | `UpdateTheme → Refresh` | Reapplies surface styling and perspective/hover state. |
| InfoCard | `UpdateTheme → Refresh` | Recomputes token-driven display colours through resize/value-label update logic. |
| Input | `UpdateTheme → Refresh` | Resolves semantic colours for field, label, hint, placeholder, icon, border and validation states. |
| List | `UpdateTheme → ApplyStyles + RefreshAllRows` | Applies list styles and row refresh. |
| Loading | **Added in this audit**: `UpdateTheme → Base_Resize → UpdateLayout` | Registered and now re-resolves base-content/variant colour. UpdateLayout rebuilds only the loading animation's child visuals; component settings and animation time remain on the component instance. |
| Menu | `UpdateTheme → Refresh` | Re-renders menu surface, items, icons, separators and submenus using semantic tokens. |
| OTP | **Added in this audit**: `UpdateTheme → Refresh → Base_Resize` | Registered and now reapplies box, separator, focus, label, description and hint colours in place; typed values are not rebuilt by the refresh path. |
| Radio | `UpdateTheme → Refresh` | Recomputes variant and text styling during layout. |
| Range | `UpdateTheme → Refresh` | Recomputes track, progress, thumb, label, hint and focus colours. |
| Rating | `UpdateTheme → Refresh` | Recomputes rating surface and icon colours through layout. |
| Select | `UpdateTheme → Refresh` | Recomputes field, popup, option, label and validation colours. |
| SignaturePad | `UpdateTheme → Refresh` | Resolves base surface/border and hint styling; explicit background colour remains an override. |
| Stat | `UpdateTheme → Refresh` | Resolves base surface and border; parent refresh also refreshes StatItem children, which are independently registered. This can cause duplicate child refresh work. |
| StatItem | `UpdateTheme → Refresh` | Resolves variant/title/value/description/figure colours. |
| Steps | `UpdateTheme → Refresh` | Re-renders step indicators/connectors from semantic colours. |
| Tab | `UpdateTheme → Refresh + UpdateThemeTree(each content panel)` | Fixed in this audit: cached inactive panels are detached from the visible tree, so their registered descendants must be refreshed explicitly. |
| Text | `UpdateTheme → RefreshText` | Reapplies variant/text colour and visual styling. |
| TextRotate | `UpdateTheme → Refresh` | No direct token calls in the wrapper; it rebuilds its cached B4XDaisyText items and calls each item's `RefreshText`, so the child text styling resolves the active theme. |
| Toggle | `UpdateTheme → Refresh` | Recomputes track/thumb and semantic variant colours. |

## Follow-up findings

### 1. Cached/detached component subtrees

The registry's page application walks the supplied root view tree. It cannot discover components that are no longer descendants of that root. Dropdown already handled its detached Menu explicitly. Tab was another case: inactive content panels are removed from the content host and only the active panel is attached.

Implemented response:
- Added public `B4XDaisyVariants.UpdateThemeTree(vRootView)`.
- Updated `B4XDaisyTab.UpdateTheme` to refresh every cached content panel after refreshing the tab chrome.
- The existing per-pass `ThemeUpdatedViews` list deduplicates active descendants reached both by the tab helper and the outer page traversal.

Any future composite that caches detached component trees must either call `UpdateThemeTree` on those roots or keep them attached (hidden) within the page tree.

### 2. Duplicate child refresh work

Two parent components currently refresh children directly while the registry also visits registered descendants:
- Filter refreshes its option/reset Buttons.
- Stat refreshes its StatItem children.

This is not known to change output, but it performs redundant work. A later optimisation can separate parent layout from child theme refresh or add a narrowly scoped “theme pass” guard. Do not remove the direct refresh calls without verifying that ordinary property changes still update child layout.

Accordion and Countdown were already adjusted in the registry work to avoid manually invoking child theme hooks.

### 3. Components with intentional fixed/custom palettes

BoomMenu and Carousel need an explicit design decision rather than an automatic colour substitution:
- BoomMenu exposes designer-supplied button/piece colours and currently uses white text/icon defaults. It does not resolve semantic theme tokens directly.
- Carousel exposes indicator colour properties and uses fixed translucent-black navigation surfaces with white glyphs.

Preserve explicit user overrides. If theme-aware defaults are desired, introduce documented “automatic/theme” defaults rather than silently overriding existing configured colours.

### 4. Explicit component colours

A component may resolve a theme token and still retain an explicitly supplied colour property. This is intentional precedence, not necessarily a conformance defect. The test matrix must cover both:
- default/automatic component colours follow the active theme;
- explicit user colours remain unchanged across theme switches.

## Recommended B4A verification

1. Compile the complete B4A project.
2. Create a page containing all 38 components, including Loading, OTP, Tab with content controls on multiple tabs, Dropdown with its detached Menu, Filter, Stat, Accordion and Countdown.
3. Populate OTP boxes, select a tab, open/close dropdowns, and start Loading/Countdown/InfoCard animations before switching themes.
4. Switch Light → Dark → Light using `ApplyThemeToPage`.
5. Confirm default colours change, explicit colour overrides remain unchanged, values/selections/focus are retained, and no detached content appears with stale colours when its tab/menu is shown.
6. Repeat with a page discarded and recreated; call `UnregisterThemePage` before discarding the old root to verify registry cleanup.

## Validation boundary

- Source-level review completed for the 36 original registered components plus Loading and OTP.
- Added source fixes for Loading, OTP and detached Tab content.
- No B4A compilation, emulator run or physical-device test has been performed in this audit.
- Cross-platform B4X compilation and runtime behaviour remain unverified.
