# B4XDaisyCodeView

A native, read-only Android source-code viewer inspired by DaisyUI's `mockup-code` component.

## Design constraints

- Native B4A views and `B4XCanvas` rendering only.
- No WebView, HTML, browser engine, JavaScript rendering, or wrapped third-party code viewer.
- Read-only source display; this is not an editor.
- Syntax classification is separate from visual rendering.
- DaisyUI's active palette is used by the `daisyui` theme.

## Source files

| File | Responsibility |
|---|---|
| `B4XDaisyCodeView.bas` | Public custom-view API, native scrolling, theme resolution and Canvas renderer |
| `B4XDaisyCodeTokenizer.bas` | Stateful, line-oriented lexical tokenization |

The renderer uses a horizontal scroll container with an inner vertical scroll view. A single canvas-backed panel paints the code surface, gutter, line numbers, line highlights and syntax-coloured token runs. Text widths are measured using the active monospaced B4X font rather than a fixed character-width approximation.

## Quick start

```vb
Dim code As B4XDaisyCodeView
code.Initialize(Me, "code")
code.AddToParent(Root, 16dip, 16dip, Root.Width - 32dip, 260dip)
code.Language = "b4x"
code.Theme = "daisyui"
code.ShowLineNumbers = True
code.ShowHeader = True
code.ShowCopyButton = True
code.FontSize = 14
code.Code = "Sub AppStart" & CRLF & _
    "    Log(" & Chr(34) & "Hello" & Chr(34) & ")" & CRLF & _
    "End Sub"
```

## Public properties

- `Code As String`
- `Language As String`
- `Theme As String`
- `ShowHeader As Boolean`
- `ShowLineNumbers As Boolean`
- `ShowCopyButton As Boolean`
- `FontSize As Int`
- `LineHeight As Int`
- `Visible As Boolean`

## Public methods

- `SetCode(Source As String)`
- `SetTypeface(Value As Typeface)`
- `HighlightLine(LineNumber As Int)`
- `ClearHighlight`
- `ScrollToLine(LineNumber As Int)`
- `ScrollToStart`
- `CopyToClipboard`
- `Refresh` — call after the application's DaisyUI theme changes.

The component raises the `Copy` event after successfully copying the source to the Android clipboard.

## Themes

- `daisyui` — follows the active B4XDaisyVariants colour tokens.
- `dark`
- `light`
- `dracula`
- `monokai`
- `github`

## Tokenizer coverage

The tokenizer currently contains initial lexical rules for B4X/Basic, Java, Kotlin, JavaScript/TypeScript, JSON, XML/HTML/SVG, CSS, SQL, Python, PHP and shell-style comments.

This is a lightweight lexical highlighter, not a compiler or full grammar implementation. Nested language grammars, embedded languages, full escape semantics, regular-expression literals, JSX/TSX, and language-specific edge cases remain future work. B4X is the first-class target and should receive the strongest regression coverage.

## Current development status

Prototype implementation is in progress on branch `feature/b4xdaisycodeview`.

The component source and demo page have been added, and the demo is registered in the sample app's page list and dashboard. It has **not yet been compiled with B4A or validated on a physical Android device**. Do not publish it as a stable library component until it passes compilation, runtime, rendering, scroll, clipboard, theme and large-source tests.

## Research references

- DaisyUI mockup-code: https://daisyui.com/components/mockup-code/
- CodeView-Android (architecture/presentation research): https://github.com/kbiakov/codeview-android
- Sora Editor (native rendering and incremental analysis research): https://github.com/Rosemoe/sora-editor

These repositories are research references only. This implementation is written independently and does not include their source code.
