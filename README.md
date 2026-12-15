# ⚡ B4XDaisyUIKit

> **Native Android UI components for B4A (Basic4Android) - inspired by DaisyUI & Tailwind CSS semantics. 104 native classes, zero WebView, pure B4A.**

[![B4A](https://img.shields.io/badge/B4A-13.70%2B-blue.svg)](https://www.b4x.com/b4a.html)
[![Library](https://img.shields.io/badge/Library-v0.99-brightgreen.svg)](https://github.com/Mashiane/Sithaso-B4XDaisy-UIKit---Native-Android-Components-inspired-by-DaisyUI/releases)
[![Components](https://img.shields.io/badge/Components-104_Classes-success.svg)](#-component-catalog)
[![Skills](https://img.shields.io/badge/Skills-v15.00-purple.svg)](https://github.com/Mashiane/B4XDaisyUIKit-Skills)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![B4X Forum](https://img.shields.io/badge/B4X_Forum-Thread_171762-007ACC.svg)](https://www.b4x.com/android/forum/threads/ai-skills-b4xdaisyuikit-skills-supercharge-claude-to-code-b4xdaisyuikit-instantly-beta.171762/)

---

## 📖 Overview

**B4XDaisyUIKit** is a production-grade B4A library that brings **DaisyUI/Tailwind design semantics** to fully native Android views. Every component is a real `B4XView` - no HTML, no CSS, no WebView - with Tailwind tokens (rounded-box, primary/error/warning, shadow) mapped to native properties.

| | |
|---|---|
| **Target** | B4A Android only |
| **Artifact** | All contents of `Libraries/` folder -> drop in `Additional Libraries` |
| **Components** | 104 native `B4XDaisy*` classes |
| **Demos** | 89 live `B4XPage*.bas` reference pages (B4A) |
| **Themes** | 30+ DaisyUI themes + light/dark at runtime |
| **AI Skills** | [`B4XDaisyUIKit-Skills v15.00`](https://github.com/Mashiane/B4XDaisyUIKit-Skills) - Claude/Codex orchestration |

---

## 🚀 Quick Start

### 1. Get B4A (Free)

Download B4A + JDK/SDK bundle: **https://www.b4x.com/b4a.html** -> follow [installation guide](https://www.b4x.com/android/forum/threads/b4a-installation-instructions.124497/)

### 2. Install the Libraries

Download the latest release files from:

- **GitHub Releases** -> [Sithaso-B4XDaisy-UIKit Releases](https://github.com/Mashiane/Sithaso-B4XDaisy-UIKit---Native-Android-Components-inspired-by-DaisyUI/releases)
- **Google Drive Archive** -> [B4XDaisyUIKit Downloads](https://drive.google.com/drive/folders/1Ccr4SiPYugPCsN0juwwwqAZGewMW-xZj?usp=sharing)

Copy **all contents of the `Libraries` folder** (`B4XDaisyUIKit.b4xlib` and required dependencies) into your **Additional Libraries** folder (Tools -> Configure Paths).

### 3. Use a Component

```vb
' In B4XPage_Created
Dim card As B4XDaisyCard
card.Initialize(Me, "card")
card.AddToParent(Root, 16dip, 16dip, Root.Width - 32dip, 180dip)
card.Title = "Stock Count"
card.Variant = "neutral"
```

Browse verified recipes: `B4A/B4XPage*.bas` (89 pages, B4A) + `b4xdaisyuikit-skills/components/<name>.md`

---

## 🧩 Component Catalog

104 classes - full list in [`b4xdaisyuikit-skills/skills/b4xdaisyuikit/references/component-manifest.md`](b4xdaisyuikit-skills/skills/b4xdaisyuikit/references/component-manifest.md).

**Core UI:** Avatar · Badge · Button · Card · Checkbox · Radio · Toggle · Input · Select · Textarea · Range · RadialProgress · Progress · Loading · Alert · Hero · Stat · Timeline · Steps · Divider · List · Pagination · Drawer · Dock · Navbar · FAB · Carousel · Collapse · Tabs · Table · Calendar · ChatBubble · ThemeController · Countdown · ColorWheel · Signature · PdfView · CodeBlock · FileInput · OTP · Rating · Skeleton · and 60+ more.

> **In development:** `B4XDaisyCodeView` — a native Canvas-rendered, read-only source viewer inspired by DaisyUI `mockup-code` (not yet part of a released b4xlib).\n\n> Includes 4 **banned** layout primitives (FlexItem/FlexLayout/FlexPanel/Grid) - blocked by `b4x-verify` negative guardrails; use `B4XDaisyPageScroll` + `y` cursor instead.

---

## 🤖 AI Skills - Build via Prompts

Pair with **[Jerryk133/b4x-skill](https://github.com/Jerryk133/b4x-skill)** (prerequisite foundational B4X skill) and **[B4XDaisyUIKit-Skills](https://github.com/Mashiane/B4XDaisyUIKit-Skills)** to let Claude Code / Codex / Antigravity generate native B4A apps:

```bash
# 1. Install prerequisite core B4X language & framework skill
/plugin marketplace add Jerryk133/b4x-skill
/plugin install b4x@b4x-marketplace

# 2. Install B4XDaisyUIKit native UI/UX skills suite
/plugin marketplace add Mashiane/B4XDaisyUIKit-Skills
/plugin install b4xdaisyuikit-skills@b4xdaisyuikit-skills
```

Orchestrated loop: `bootstrap -> b4xdaisyuikit -> b4x-verify (pre-scan -> verify-conformance) -> install.ps1 -> build-watch -> capture -> ux-review`

---

## 📦 Releases

| Version | Date | Highlights | Download |
|---------|------|------------|----------|
| **v0.99** | 2026-12-07 | 3 new, 92 modified components | [b4xlib](Releases/v0.99/Libraries/B4XDaisyUIKit.b4xlib) · [APK](Releases/v0.99/B4XDaisyUIKitDist.apk) · [Changelog](Releases/v0.99/CHANGELOG%20v0.99.md) |
| v0.98 | 2026-09-16 | 21 modified components · Polish and stabilization | [b4xlib](Releases/v0.98/Libraries/B4XDaisyUIKit.b4xlib) · [APK](Releases/v0.98/B4XDaisyUIKitDist.apk) · [Changelog](Releases/v0.98/CHANGELOG%20v0.98.md) |
| v0.97 | 2026-09-15 | 7 modified components · Polish and stabilization | [b4xlib](Releases/v0.97/Libraries/B4XDaisyUIKit.b4xlib) · [APK](Releases/v0.97/B4XDaisyUIKitDist.apk) · [Changelog](Releases/v0.97/CHANGELOG%20v0.97.md) |
| v0.96 | 2026-09-11 | 59 modified components · Touch handling & events | [b4xlib](Releases/v0.96/Libraries/B4XDaisyUIKit.b4xlib) · [APK](Releases/v0.96/B4XDaisyUIKitDist.apk) · [Changelog](Releases/v0.96/CHANGELOG%20v0.96.md) |
| v0.95 | 2026-09-07 | Toast notification fix · Alert null safety · Demo stabilization | [b4xlib](Releases/v0.95/Libraries/B4XDaisyUIKit.b4xlib) · [APK](Releases/v0.95/B4XDaisyUIKitDist.apk) · [Changelog](Releases/v0.95/CHANGELOG%20v0.95.md) |
| v0.94 | 2026-08-29 | `B4XDaisyVariants.bas` update · Skills `v1.2.3` sync | [b4xlib](Releases/v0.94/Libraries/B4XDaisyUIKit.b4xlib) · [APK](Releases/v0.94/B4XDaisyUIKitDist.apk) · [Changelog](Releases/v0.94/CHANGELOG%20v0.94.md) |
| v0.92-v0.1 | - | See `Releases/v0.xx/` folders | `Releases/` |

Full changelogs: [`Releases/v0.99/CHANGELOG v0.99.md`](Releases/v0.99/CHANGELOG%20v0.99.md) · [`Releases/v0.98/CHANGELOG v0.98.md`](Releases/v0.98/CHANGELOG%20v0.98.md) · [`Releases/v0.97/CHANGELOG v0.97.md`](Releases/v0.97/CHANGELOG%20v0.97.md) · [`Releases/v0.96/CHANGELOG v0.96.md`](Releases/v0.96/CHANGELOG%20v0.96.md)

> 📦 Mirrors: [Google Drive Archive](https://drive.google.com/drive/folders/1Ccr4SiPYugPCsN0juwwwqAZGewMW-xZj?usp=sharing) · 🤖 Skills: [B4XDaisyUIKit-Skills](https://github.com/Mashiane/B4XDaisyUIKit-Skills)

---

## 📚 Links

- 💬 **B4X Forum Thread:** [AI Skills - Supercharge Claude to Code B4XDaisyUIKit](https://www.b4x.com/android/forum/threads/ai-skills-b4xdaisyuikit-skills-supercharge-claude-to-code-b4xdaisyuikit-instantly-beta.171762/)
- 🧠 **Skills Repo:** https://github.com/Mashiane/B4XDaisyUIKit-Skills
- 📦 **Library Repo (this repo):** https://github.com/Mashiane/Sithaso-B4XDaisy-UIKit---Native-Android-Components-inspired-by-DaisyUI
- ☁️ **Downloads:** https://drive.google.com/drive/folders/1Ccr4SiPYugPCsN0juwwwqAZGewMW-xZj?usp=sharing

---

## 📄 License

MIT - see [LICENSE](LICENSE).
