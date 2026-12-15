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

## B4X tokenizer behaviour

The B4X-family tokenizer profile is case-insensitive and recognises the common B4X language aliases: `b4x`, `b4a`, `b4i`, `b4j`, `b4r`, and `basic`.

Current B4X-specific lexical handling includes:

- B4X line comments beginning with an apostrophe, while preserving apostrophes inside quoted strings.
- Preprocessor/directive lines beginning with `#`, classified as directive-like keywords.
- B4X block/declaration/control keywords, including `Sub`, `End`, `Dim`, `If`, `For`, `Select`, `Try`, `Catch`, `Type`, `Public`, `Private`, and related terms.
- Boolean/null-like literals and `Me` classified separately from ordinary keywords.
- Built-in B4X types such as `String`, `Int`, `Long`, `Double`, `Boolean`, `Object`, `List`, and `Map`.
- User-defined type names classified as types when they follow `As`, `New`, or `Type`.
- C-style block comments are not applied to B4X-family source, avoiding false comment regions for syntax that does not use that comment form.

- B4X smart strings beginning with `$"` and ending with `"# B4XDaisyCodeView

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

## B4X tokenizer behaviour

The B4X-family tokenizer profile is case-insensitive and recognises the common B4X language aliases: `b4x`, `b4a`, `b4i`, `b4j`, `b4r`, and `basic`.

Current B4X-specific lexical handling includes:

- B4X line comments beginning with an apostrophe, while preserving apostrophes inside quoted strings.
- Preprocessor/directive lines beginning with `#`, classified as directive-like keywords.
- B4X block/declaration/control keywords, including `Sub`, `End`, `Dim`, `If`, `For`, `Select`, `Try`, `Catch`, `Type`, `Public`, `Private`, and related terms.
- Boolean/null-like literals and `Me` classified separately from ordinary keywords.
- Built-in B4X types such as `String`, `Int`, `Long`, `Double`, `Boolean`, `Object`, `List`, and `Map`.
- User-defined type names classified as types when they follow `As`, `New`, or `Type`.
- C-style block comments are not applied to B4X-family source, avoiding false comment regions for syntax that does not use that comment form.

 are recognised as string literals, including multiline bodies. The current viewer colours the complete smart string as one string token; interpolation expressions inside `${...}` are not separately tokenized.
- Standard B4X quoted strings support doubled quote characters.
- Numeric scanning recognises decimal integers, decimal fractions, scientific notation, leading-dot fractions, and `0x` hexadecimal literals.
- Multi-character operators are consumed as single tokens, including B4X relational operators (`<>`, `<=`, `>=`) and common compound/operator forms used by other supported languages.
- B4X word operators `And`, `Or`, `Xor`, `Not`, `Mod`, and `Is` receive the operator token category.
- B4X predefined constants `True`, `False`, `Null`, `Me`, `cE`, `cPI`, `CRLF`, `QUOTE`, and `TAB` receive the constant token category.
- Identifiers followed by an opening parenthesis are classified as function calls. This covers built-in B4X functions and user-defined calls without maintaining a potentially incomplete built-in-function catalogue.

This remains lexical highlighting, not semantic symbol resolution. A custom type name is only contextually recognised in the supported declaration positions; the tokenizer does not inspect project modules or library metadata.

### B4X regression examples

The B4X tokenizer should be checked against examples containing:

- `Sub ... End Sub`, `If ... Else If ... End If`, `For Each ... Next`, `Select Case`, and `Try ... Catch ... End Try`.
- `Dim` declarations using built-in and user-defined types.
- `Type` declarations and `New` expressions.
- Apostrophe comments after code and apostrophes inside string literals.
- Multiline strings where supported by the language construct being displayed.
- `#If`, `#Else If`, `#Else`, `#End If`, `#Region`, and `#End Region`.
- Mixed-case spellings of B4X keywords, operators, constants and built-in types.
- Smart strings on one line and across multiple lines, including embedded quotes and interpolation placeholders.
- Decimal, fractional, scientific-notation and hexadecimal numeric literals.
- Word operators and multi-character relational operators.
- Built-in calls such as `Log(...)`, `Array As String(...)`, `NumberFormat(...)`, and `CallSub(...)`.

## Current development status

Prototype implementation is in progress on branch `feature/b4xdaisycodeview`.

The component source and demo page have been added, and the demo is registered in the sample app's page list and dashboard. It has **not yet been compiled with B4A or validated on a physical Android device**. Do not publish it as a stable library component until it passes compilation, runtime, rendering, scroll, clipboard, theme and large-source tests.

## Research references

- DaisyUI mockup-code: https://daisyui.com/components/mockup-code/
- CodeView-Android (architecture/presentation research): https://github.com/kbiakov/codeview-android
- Sora Editor (native rendering and incremental analysis research): https://github.com/Rosemoe/sora-editor

These repositories are research references only. This implementation is written independently and does not include their source code.
