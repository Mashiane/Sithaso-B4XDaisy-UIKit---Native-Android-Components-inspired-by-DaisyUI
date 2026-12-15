B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=StaticCode
Version=13.4
@EndOfDesignText@
' Generated from official daisyUI v5.8.3 theme source.
' Source: https://github.com/saadeghi/daisyui/tree/v5.8.3/packages/daisyui/src/themes
' OKLCH theme colours are converted to 8-bit sRGB ARGB at generation time.
' Out-of-sRGB colours use chroma reduction to retain hue/lightness before quantization.
' The library's existing Light theme is preserved unless bIncludeOfficialLight is True.

Public Sub RegisterDaisyUIThemes(bIncludeOfficialLight As Boolean) As Int
    Dim total As Int = 0
    total = total + RegisterTheme_abyss()
    total = total + RegisterTheme_acid()
    total = total + RegisterTheme_aqua()
    total = total + RegisterTheme_autumn()
    total = total + RegisterTheme_black()
    total = total + RegisterTheme_bumblebee()
    total = total + RegisterTheme_business()
    total = total + RegisterTheme_caramellatte()
    total = total + RegisterTheme_cmyk()
    total = total + RegisterTheme_coffee()
    total = total + RegisterTheme_corporate()
    total = total + RegisterTheme_cupcake()
    total = total + RegisterTheme_cyberpunk()
    total = total + RegisterTheme_dark()
    total = total + RegisterTheme_dim()
    total = total + RegisterTheme_dracula()
    total = total + RegisterTheme_emerald()
    total = total + RegisterTheme_fantasy()
    total = total + RegisterTheme_forest()
    total = total + RegisterTheme_garden()
    total = total + RegisterTheme_halloween()
    total = total + RegisterTheme_lemonade()
    total = total + RegisterTheme_lofi()
    total = total + RegisterTheme_luxury()
    total = total + RegisterTheme_night()
    total = total + RegisterTheme_nord()
    total = total + RegisterTheme_pastel()
    total = total + RegisterTheme_retro()
    total = total + RegisterTheme_silk()
    total = total + RegisterTheme_sunset()
    total = total + RegisterTheme_synthwave()
    total = total + RegisterTheme_valentine()
    total = total + RegisterTheme_winter()
    total = total + RegisterTheme_wireframe()
    If bIncludeOfficialLight Then total = total + RegisterTheme_light()
    Return total
End Sub

Private Sub RegisterTheme_abyss As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF001A1E)
    tokens.Put("--color-base-200", 0xFF000E11)
    tokens.Put("--color-base-300", 0xFF000405)
    tokens.Put("--color-base-content", 0xFFFFD6A7)
    tokens.Put("--color-primary", 0xFFC2FD00)
    tokens.Put("--color-primary-content", 0xFF536F00)
    tokens.Put("--color-secondary", 0xFFCEBEF4)
    tokens.Put("--color-secondary-content", 0xFF564775)
    tokens.Put("--color-accent", 0xFF505050)
    tokens.Put("--color-accent-content", 0xFFF8F8F8)
    tokens.Put("--color-neutral", 0xFF00353C)
    tokens.Put("--color-neutral-content", 0xFFFFD6A7)
    tokens.Put("--color-info", 0xFF00B9FA)
    tokens.Put("--color-info-content", 0xFF042E49)
    tokens.Put("--color-success", 0xFF01DF72)
    tokens.Put("--color-success-content", 0xFF022D14)
    tokens.Put("--color-warning", 0xFFFFC326)
    tokens.Put("--color-warning-content", 0xFF6C5000)
    tokens.Put("--color-error", 0xFFF04E4F)
    tokens.Put("--color-error-content", 0xFF4F0008)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "2rem")
    tokens.Put("--radius-field", "0.25rem")
    tokens.Put("--radius-box", "0.5rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("abyss", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_acid As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFF8F8F8)
    tokens.Put("--color-base-200", 0xFFEEEEEE)
    tokens.Put("--color-base-300", 0xFFE1E1E1)
    tokens.Put("--color-base-content", 0xFF000000)
    tokens.Put("--color-primary", 0xFFFF42F4)
    tokens.Put("--color-primary-content", 0xFF170016)
    tokens.Put("--color-secondary", 0xFFFF8031)
    tokens.Put("--color-secondary-content", 0xFF170500)
    tokens.Put("--color-accent", 0xFFCCFE00)
    tokens.Put("--color-accent-content", 0xFF0F1600)
    tokens.Put("--color-neutral", 0xFF140151)
    tokens.Put("--color-neutral-content", 0xFFC7CADC)
    tokens.Put("--color-info", 0xFF0083EA)
    tokens.Put("--color-info-content", 0xFF000613)
    tokens.Put("--color-success", 0xFF00F69E)
    tokens.Put("--color-success-content", 0xFF001509)
    tokens.Put("--color-warning", 0xFFFEE300)
    tokens.Put("--color-warning-content", 0xFF161200)
    tokens.Put("--color-error", 0xFFFF3426)
    tokens.Put("--color-error-content", 0xFF170000)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "1rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("acid", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_aqua As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF1A368B)
    tokens.Put("--color-base-200", 0xFF162455)
    tokens.Put("--color-base-300", 0xFF091444)
    tokens.Put("--color-base-content", 0xFFB8E6FE)
    tokens.Put("--color-primary", 0xFF13ECF3)
    tokens.Put("--color-primary-content", 0xFF015355)
    tokens.Put("--color-secondary", 0xFF966FB3)
    tokens.Put("--color-secondary-content", 0xFFF2F0FC)
    tokens.Put("--color-accent", 0xFFFFE999)
    tokens.Put("--color-accent-content", 0xFF161309)
    tokens.Put("--color-neutral", 0xFF05176C)
    tokens.Put("--color-neutral-content", 0xFF9FBDFF)
    tokens.Put("--color-info", 0xFF2563EB)
    tokens.Put("--color-info-content", 0xFFD2E2FF)
    tokens.Put("--color-success", 0xFF18A34A)
    tokens.Put("--color-success-content", 0xFF000A02)
    tokens.Put("--color-warning", 0xFFD97708)
    tokens.Put("--color-warning-content", 0xFF431700)
    tokens.Put("--color-error", 0xFFFF7F72)
    tokens.Put("--color-error-content", 0xFF180403)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("aqua", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_autumn As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFF1F1F1)
    tokens.Put("--color-base-200", 0xFFDBDBDB)
    tokens.Put("--color-base-300", 0xFFC5C5C5)
    tokens.Put("--color-base-content", 0xFF141414)
    tokens.Put("--color-primary", 0xFF8C0327)
    tokens.Put("--color-primary-content", 0xFFEDD0D0)
    tokens.Put("--color-secondary", 0xFFD85251)
    tokens.Put("--color-secondary-content", 0xFF110202)
    tokens.Put("--color-accent", 0xFFD59B6B)
    tokens.Put("--color-accent-content", 0xFF100904)
    tokens.Put("--color-neutral", 0xFF826A5C)
    tokens.Put("--color-neutral-content", 0xFFE5E0DD)
    tokens.Put("--color-info", 0xFF44ADBB)
    tokens.Put("--color-info-content", 0xFF020B0D)
    tokens.Put("--color-success", 0xFF499380)
    tokens.Put("--color-success-content", 0xFF020806)
    tokens.Put("--color-warning", 0xFFE97F16)
    tokens.Put("--color-warning-content", 0xFF130600)
    tokens.Put("--color-error", 0xFFCB0024)
    tokens.Put("--color-error-content", 0xFFFFD4D1)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("autumn", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_black As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF000000)
    tokens.Put("--color-base-200", 0xFF141414)
    tokens.Put("--color-base-300", 0xFF1B1B1B)
    tokens.Put("--color-base-content", 0xFFD6D6D6)
    tokens.Put("--color-primary", 0xFF3A3A3A)
    tokens.Put("--color-primary-content", 0xFFFFFFFF)
    tokens.Put("--color-secondary", 0xFF3A3A3A)
    tokens.Put("--color-secondary-content", 0xFFFFFFFF)
    tokens.Put("--color-accent", 0xFF3A3A3A)
    tokens.Put("--color-accent-content", 0xFFFFFFFF)
    tokens.Put("--color-neutral", 0xFF3A3A3A)
    tokens.Put("--color-neutral-content", 0xFFFFFFFF)
    tokens.Put("--color-info", 0xFF0031E5)
    tokens.Put("--color-info-content", 0xFFC9DBFF)
    tokens.Put("--color-success", 0xFF028002)
    tokens.Put("--color-success-content", 0xFFD3E6D0)
    tokens.Put("--color-warning", 0xFFFFFF00)
    tokens.Put("--color-warning-content", 0xFF161600)
    tokens.Put("--color-error", 0xFFFF0301)
    tokens.Put("--color-error-content", 0xFF160000)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "0rem")
    tokens.Put("--radius-field", "0rem")
    tokens.Put("--radius-box", "0rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("black", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_bumblebee As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFFFFF)
    tokens.Put("--color-base-200", 0xFFF5F5F5)
    tokens.Put("--color-base-300", 0xFFE4E4E4)
    tokens.Put("--color-base-content", 0xFF161616)
    tokens.Put("--color-primary", 0xFFF7C800)
    tokens.Put("--color-primary-content", 0xFF733E0A)
    tokens.Put("--color-secondary", 0xFFFF8B1F)
    tokens.Put("--color-secondary-content", 0xFF7C2808)
    tokens.Put("--color-accent", 0xFF000000)
    tokens.Put("--color-accent-content", 0xFFFFFFFF)
    tokens.Put("--color-neutral", 0xFF433F3A)
    tokens.Put("--color-neutral-content", 0xFFE6E4E3)
    tokens.Put("--color-info", 0xFF00B9FA)
    tokens.Put("--color-info-content", 0xFF014A70)
    tokens.Put("--color-success", 0xFF00D093)
    tokens.Put("--color-success-content", 0xFF004C39)
    tokens.Put("--color-warning", 0xFFF6B900)
    tokens.Put("--color-warning-content", 0xFF793205)
    tokens.Put("--color-error", 0xFFFF6266)
    tokens.Put("--color-error-content", 0xFF801518)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("bumblebee", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_business As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF202020)
    tokens.Put("--color-base-200", 0xFF1C1C1C)
    tokens.Put("--color-base-300", 0xFF181818)
    tokens.Put("--color-base-content", 0xFFCDCDCD)
    tokens.Put("--color-primary", 0xFF1C4E80)
    tokens.Put("--color-primary-content", 0xFFD0DAE5)
    tokens.Put("--color-secondary", 0xFF7C909A)
    tokens.Put("--color-secondary-content", 0xFF050708)
    tokens.Put("--color-accent", 0xFFEA6947)
    tokens.Put("--color-accent-content", 0xFF130402)
    tokens.Put("--color-neutral", 0xFF23282E)
    tokens.Put("--color-neutral-content", 0xFFCECFD0)
    tokens.Put("--color-info", 0xFF0291D5)
    tokens.Put("--color-info-content", 0xFF000710)
    tokens.Put("--color-success", 0xFF6BB187)
    tokens.Put("--color-success-content", 0xFF040B07)
    tokens.Put("--color-warning", 0xFFDBAE5A)
    tokens.Put("--color-warning-content", 0xFF110B03)
    tokens.Put("--color-error", 0xFFAC3E31)
    tokens.Put("--color-error-content", 0xFFF2D8D4)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "0rem")
    tokens.Put("--radius-field", "0.25rem")
    tokens.Put("--radius-box", "0.25rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("business", tokens) Then
        Return 1
    End If
    Return 0
End Sub
