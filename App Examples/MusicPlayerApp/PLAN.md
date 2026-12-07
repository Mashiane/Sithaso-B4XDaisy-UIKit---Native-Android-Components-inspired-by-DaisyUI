# Application Plan: MusicPlayerApp (Design #4)

## 1. Overview & Metadata
- **Project Name:** MusicPlayerApp
- **Folder:** `App Examples/MusicPlayerApp`
- **Package:** `com.b4x.daisy.musicplayer`
- **Sleek Article Reference:** #4 Music Player App (Design 1: Soft Neo-Brutalism)
- **Status:** **Implemented with SithasoMPACharts (Waveform Visualizer + Play Streak Chart)**

## 2. Original Sleek Prompt
> "Music player. Widgets for now playing card with bold track title, album artwork with thick border, playback progress bar, volume slider with chunky handle, and playlist queue counter. Waveform visualizer and play streak tracker. Create also the other screens. Mobile UI, Soft Neo-Brutalism. Dark mode, deep charcoal background, rounded cards with vivid pastel accents (lime, periwinkle, yellow). Bold all-caps sans-serif typography, chunky volume handle, waveform visualizer and play streak tracker."

## 3. Screen & Page Architecture
- `B4XMainPage.bas`: Global loader, SweetAlert, navigation lifecycle (`HomePage` + `QueuePage`).
- `B4XPageNowPlaying.bas`: Deep charcoal `#141416` Soft Neo-Brutalism player screen:
  1. Top `B4XDaisyNavbar` ("NOW PLAYING") with Queue icon trigger
  2. Thick-bordered hero `B4XDaisyCard` with album cover, `QUEUE (18)` badge, uppercase bold title & artist
  3. Live **Waveform Visualizer** (`SithasoMPACharts` `CHART_COLUMN`, 20 lime/periwinkle/yellow bars driven by playback `Timer`, paused cleanly in `B4XPage_Disappear`/`B4XPage_Background`)
  4. Seekable timeline (`B4XDaisyRange`), transport buttons (`PREV`, `PLAY`/`PAUSE` primary CTA, `NEXT`, `QUEUE`), and chunky `lg` volume slider (`B4XDaisyRange` with `DisallowParentIntercept = True`)
  5. **Play Streak Tracker** card (`SithasoMPACharts` `CHART_COLUMN`, Mon-Sun listening minutes + interactive tap readout badge).
- `B4XPageQueue.bas`: Secondary Up Next Queue screen (`B4XDaisyNavbar` with back navigation, queue count `B4XDaisyStat`, and track `B4XDaisyList` that updates active track on tap).
