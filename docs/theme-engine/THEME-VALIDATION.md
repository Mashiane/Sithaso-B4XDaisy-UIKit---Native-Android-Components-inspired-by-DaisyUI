# Theme Validation and Strict Selection

## Compatibility model

The existing permissive APIs remain available:

- `RegisterTheme(name, tokens)` continues to register a theme without rejecting incomplete maps.
- `SetActiveTheme(name)` continues to fall back to `light` when the requested name is unknown.
- `ApplyThemeToPage(name, root)` retains that legacy selection behaviour and refreshes the page.

New strict APIs are opt-in. They reject unknown or incomplete themes and do not silently fall back.

## Required semantic colour tokens

A complete theme must supply these 20 tokens as numeric ARGB values (`Int`, `Float` or `Double`):

- Base: `--color-base-100`, `--color-base-200`, `--color-base-300`, `--color-base-content`.
- Primary: `--color-primary`, `--color-primary-content`.
- Secondary: `--color-secondary`, `--color-secondary-content`.
- Accent: `--color-accent`, `--color-accent-content`.
- Neutral: `--color-neutral`, `--color-neutral-content`.
- Info: `--color-info`, `--color-info-content`.
- Success: `--color-success`, `--color-success-content`.
- Warning: `--color-warning`, `--color-warning-content`.
- Error: `--color-error`, `--color-error-content`.

Colour values are native B4X ARGB integers, not CSS strings such as `"#ffffff"`, `"oklch(...)"` or `"rgb(...)"`. The runtime resolver expects numeric colour values.

Token key matching is case-insensitive and accepts either `--color-primary` or `color-primary`. Registered keys are stored in normalized `--token-name` form.

## Optional geometry/effect tokens

The following tokens are optional and produce warnings when omitted. Existing component fallbacks continue to apply:

- `--radius-selector`, `--radius-field`, `--radius-box`
- `--size-selector`, `--size-field`
- `--spacing`, `--border`
- `--depth`, `--noise`

The values for these tokens retain their current component-specific representation (for example, CSS-like length strings for radius/spacing and numeric depth/noise values). This validation stage does not parse or enforce those formats.

## API usage

### Validate before registering

```vb
Dim validation As Map = B4XDaisyVariants.ValidateTheme(mThemeTokens)
If validation.Get("Valid") Then
    B4XDaisyVariants.TryRegisterTheme("obsidian", mThemeTokens)
Else
    Dim missing As List = validation.Get("MissingTokens")
    Dim invalid As List = validation.Get("InvalidTokens")
    Log("Theme rejected. Missing: " & missing & "; invalid: " & invalid)
End If
```

### Register strictly

```vb
If B4XDaisyVariants.TryRegisterTheme("obsidian", mThemeTokens) = False Then
    Log("Theme registration failed validation.")
    Return
End If
```

### Apply strictly to a page

```vb
If B4XDaisyVariants.TryApplyThemeToPage("obsidian", Root) = False Then
    Log("Unknown or incomplete theme. Current theme and page were left unchanged.")
End If
```

### Select without refreshing a page

```vb
If B4XDaisyVariants.TrySetActiveTheme("obsidian") Then
    ' The active global palette has changed.
    ' Call ApplyThemeToPage or TryApplyThemeToPage to refresh a page.
End If
```

## Validation result

`ValidateTheme(tokens)` returns a Map with:

| Key | Type | Meaning |
|---|---|---|
| `Valid` | Boolean | True only when all required semantic colour tokens exist and are numeric. |
| `MissingTokens` | List | Required token names that were not supplied. |
| `InvalidTokens` | List | Required token names whose values are not numeric ARGB values. |
| `Warnings` | List | Optional geometry/effect tokens that were omitted. |

## Important behaviour

- `TryRegisterTheme` rejects incomplete or invalid maps and does not add them to the theme registry.
- `TrySetActiveTheme` returns False for unknown or invalid registered themes and leaves the current active theme unchanged.
- `TryApplyThemeToPage` validates and selects first; if that fails, it returns False without refreshing the page.
- `SetActiveTheme`, `RegisterTheme` and `ApplyThemeToPage` remain permissive for backward compatibility. Existing applications are not forced to migrate.
- Validation currently checks required colour-token presence and numeric type only. It does not assess contrast ratios, semantic contrast pairing, CSS colour syntax, radius syntax or cross-platform rendering.
