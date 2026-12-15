# daisyUI 5 built-in theme pack

## Source and version

The theme pack is generated from the official daisyUI source at the immutable release tag **v5.8.3**:

- Repository: https://github.com/saadeghi/daisyui
- Source directory: https://github.com/saadeghi/daisyui/tree/v5.8.3/packages/daisyui/src/themes
- Release: https://github.com/saadeghi/daisyui/releases/tag/v5.8.3

The source directory contains 35 built-in theme files. The generated B4X palette module is `B4XDaisyUIKit/B4XDaisyThemes.bas`.

## Included themes

`abyss`, `acid`, `aqua`, `autumn`, `black`, `bumblebee`, `business`, `caramellatte`, `cmyk`, `coffee`, `corporate`, `cupcake`, `cyberpunk`, `dark`, `dim`, `dracula`, `emerald`, `fantasy`, `forest`, `garden`, `halloween`, `lemonade`, `light`, `lofi`, `luxury`, `night`, `nord`, `pastel`, `retro`, `silk`, `sunset`, `synthwave`, `valentine`, `winter`, `wireframe`.

## Registration

Call this once during application startup, before selecting a daisyUI theme:

```vb
' Register all daisyUI themes except official Light.
' The existing B4XDaisyUIKit Light palette remains unchanged.
Dim registered As Int = B4XDaisyThemes.RegisterDaisyUIThemes(False)
Log("Registered daisyUI themes: " & registered)
```

The call returns 34 because the library's existing `light` theme is deliberately preserved by default.

To opt into the official daisyUI Light palette as well:

```vb
Dim registered As Int = B4XDaisyThemes.RegisterDaisyUIThemes(True)
```

This registers all 35 themes and replaces the library's existing `light` palette with the official daisyUI v5.8.3 Light palette. This replacement is explicit to avoid silently changing the default appearance of existing applications.

Registration is idempotent: calling it again replaces the same named themes rather than creating duplicate entries.

## Apply a theme

Use the strict page API so an unknown or incomplete theme cannot silently fall back:

```vb
If B4XDaisyVariants.TryApplyThemeToPage("dracula", Root) = False Then
    Log("Theme could not be applied.")
End If
```

The theme pack registers through `TryRegisterTheme`, so each generated theme is checked for all 20 required semantic colour tokens before it enters the registry.

## Native colour conversion

daisyUI v5 source theme colours are expressed in OKLCH. B4XDaisyUIKit resolves colours as native numeric ARGB values, so the generated module converts the source colours to 8-bit sRGB ARGB at generation time. No CSS parser or OKLCH conversion runs on the Android device.

The conversion:
- preserves source lightness and hue;
- reduces chroma where needed to bring out-of-sRGB colours into the sRGB gamut;
- quantizes the result to 8-bit ARGB.

A few saturated colours may differ slightly from browser rendering because browser CSS colour management and this native sRGB conversion do not necessarily use identical gamut mapping. The original theme identity and semantic token structure are retained.

## Preserved metadata

Each theme stores:
- `--color-scheme` (light/dark);
- `--radius-selector`, `--radius-field`, `--radius-box`;
- `--size-selector`, `--size-field`;
- `--border`, `--depth`, `--noise`;
- `--theme-source` and `--theme-source-version`.

The per-theme CSS files do not define daisyUI configuration flags such as `--default` or `--prefersdark`; these are configuration choices and are not inferred by this palette pack.

## Scope

This pack adds the official v5.8.3 built-in theme definitions. It does not change the default active theme automatically and does not register themes until `RegisterDaisyUIThemes` is called. Custom application themes can continue to use `RegisterTheme` or the strict `TryRegisterTheme` API.
