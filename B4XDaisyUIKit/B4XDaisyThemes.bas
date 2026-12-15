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

Private Sub RegisterTheme_caramellatte As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFF7ED)
    tokens.Put("--color-base-200", 0xFFFEECD3)
    tokens.Put("--color-base-300", 0xFFFFD6A7)
    tokens.Put("--color-base-content", 0xFF7C2808)
    tokens.Put("--color-primary", 0xFF000000)
    tokens.Put("--color-primary-content", 0xFFFFFFFF)
    tokens.Put("--color-secondary", 0xFF360A00)
    tokens.Put("--color-secondary-content", 0xFFFFD6A7)
    tokens.Put("--color-accent", 0xFF8C3F27)
    tokens.Put("--color-accent-content", 0xFFFFD6A7)
    tokens.Put("--color-neutral", 0xFFC33D00)
    tokens.Put("--color-neutral-content", 0xFFFFF7ED)
    tokens.Put("--color-info", 0xFF193AB7)
    tokens.Put("--color-info-content", 0xFFFFD6A7)
    tokens.Put("--color-success", 0xFF005F45)
    tokens.Put("--color-success-content", 0xFFFFD6A7)
    tokens.Put("--color-warning", 0xFFF6B900)
    tokens.Put("--color-warning-content", 0xFF793205)
    tokens.Put("--color-error", 0xFFFF6266)
    tokens.Put("--color-error-content", 0xFF801518)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "2rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "2px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 1)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("caramellatte", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_cmyk As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFFFFF)
    tokens.Put("--color-base-200", 0xFFEEEEEE)
    tokens.Put("--color-base-300", 0xFFDEDEDE)
    tokens.Put("--color-base-content", 0xFF161616)
    tokens.Put("--color-primary", 0xFF45AEEE)
    tokens.Put("--color-primary-content", 0xFF020B13)
    tokens.Put("--color-secondary", 0xFFE8488A)
    tokens.Put("--color-secondary-content", 0xFF130207)
    tokens.Put("--color-accent", 0xFFFFF234)
    tokens.Put("--color-accent-content", 0xFF161401)
    tokens.Put("--color-neutral", 0xFF1A1A1A)
    tokens.Put("--color-neutral-content", 0xFFCBCBCB)
    tokens.Put("--color-info", 0xFF4BA8C0)
    tokens.Put("--color-info-content", 0xFF020A0D)
    tokens.Put("--color-success", 0xFF823290)
    tokens.Put("--color-success-content", 0xFFE6D5E9)
    tokens.Put("--color-warning", 0xFFEE8134)
    tokens.Put("--color-warning-content", 0xFF130601)
    tokens.Put("--color-error", 0xFFE93F33)
    tokens.Put("--color-error-content", 0xFF130101)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("cmyk", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_coffee As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF261B25)
    tokens.Put("--color-base-200", 0xFF1E151D)
    tokens.Put("--color-base-300", 0xFF120A11)
    tokens.Put("--color-base-content", 0xFFC59F61)
    tokens.Put("--color-primary", 0xFFDB924C)
    tokens.Put("--color-primary-content", 0xFF110802)
    tokens.Put("--color-secondary", 0xFF273E3F)
    tokens.Put("--color-secondary-content", 0xFFD0D5D5)
    tokens.Put("--color-accent", 0xFF11576D)
    tokens.Put("--color-accent-content", 0xFFD0DBE0)
    tokens.Put("--color-neutral", 0xFF120C12)
    tokens.Put("--color-neutral-content", 0xFFC9C7C9)
    tokens.Put("--color-info", 0xFF8ECAC1)
    tokens.Put("--color-info-content", 0xFF070F0E)
    tokens.Put("--color-success", 0xFF9DB787)
    tokens.Put("--color-success-content", 0xFF090C07)
    tokens.Put("--color-warning", 0xFFFFD260)
    tokens.Put("--color-warning-content", 0xFF161003)
    tokens.Put("--color-error", 0xFFFC9581)
    tokens.Put("--color-error-content", 0xFF150806)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("coffee", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_corporate As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFFFFF)
    tokens.Put("--color-base-200", 0xFFE8E8E8)
    tokens.Put("--color-base-300", 0xFFD1D1D1)
    tokens.Put("--color-base-content", 0xFF181A2A)
    tokens.Put("--color-primary", 0xFF0082C4)
    tokens.Put("--color-primary-content", 0xFFFFFFFF)
    tokens.Put("--color-secondary", 0xFF61738D)
    tokens.Put("--color-secondary-content", 0xFFFFFFFF)
    tokens.Put("--color-accent", 0xFF009488)
    tokens.Put("--color-accent-content", 0xFFFFFFFF)
    tokens.Put("--color-neutral", 0xFF000000)
    tokens.Put("--color-neutral-content", 0xFFFFFFFF)
    tokens.Put("--color-info", 0xFF008EAF)
    tokens.Put("--color-info-content", 0xFFFFFFFF)
    tokens.Put("--color-success", 0xFF00A146)
    tokens.Put("--color-success-content", 0xFFFFFFFF)
    tokens.Put("--color-warning", 0xFFF7C800)
    tokens.Put("--color-warning-content", 0xFF000000)
    tokens.Put("--color-error", 0xFFFF6266)
    tokens.Put("--color-error-content", 0xFF000000)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "0.25rem")
    tokens.Put("--radius-field", "0.25rem")
    tokens.Put("--radius-box", "0.25rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("corporate", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_cupcake As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFAF7F5)
    tokens.Put("--color-base-200", 0xFFEFEAE6)
    tokens.Put("--color-base-300", 0xFFE7E2DF)
    tokens.Put("--color-base-content", 0xFF291334)
    tokens.Put("--color-primary", 0xFF44EBD3)
    tokens.Put("--color-primary-content", 0xFF005D58)
    tokens.Put("--color-secondary", 0xFFF9CBE5)
    tokens.Put("--color-secondary-content", 0xFF9E004A)
    tokens.Put("--color-accent", 0xFFFFD6A7)
    tokens.Put("--color-accent-content", 0xFF9F2D00)
    tokens.Put("--color-neutral", 0xFF262629)
    tokens.Put("--color-neutral-content", 0xFFE4E4E7)
    tokens.Put("--color-info", 0xFF00A4E8)
    tokens.Put("--color-info-content", 0xFF042E49)
    tokens.Put("--color-success", 0xFF00B77F)
    tokens.Put("--color-success-content", 0xFF002C21)
    tokens.Put("--color-warning", 0xFFE8B100)
    tokens.Put("--color-warning-content", 0xFF411E03)
    tokens.Put("--color-error", 0xFFFE1C55)
    tokens.Put("--color-error-content", 0xFF4D0218)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "2rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "2px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("cupcake", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_cyberpunk As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFF25E)
    tokens.Put("--color-base-200", 0xFFF7E83A)
    tokens.Put("--color-base-300", 0xFFE3D40E)
    tokens.Put("--color-base-content", 0xFF000000)
    tokens.Put("--color-primary", 0xFFFF7A9B)
    tokens.Put("--color-primary-content", 0xFF180408)
    tokens.Put("--color-secondary", 0xFF00E2F4)
    tokens.Put("--color-secondary-content", 0xFF001214)
    tokens.Put("--color-accent", 0xFFCB7AFF)
    tokens.Put("--color-accent-content", 0xFF0F0517)
    tokens.Put("--color-neutral", 0xFF111A3B)
    tokens.Put("--color-neutral-content", 0xFFFFF25E)
    tokens.Put("--color-info", 0xFF00B3F0)
    tokens.Put("--color-info-content", 0xFF000000)
    tokens.Put("--color-success", 0xFF00A96F)
    tokens.Put("--color-success-content", 0xFF000000)
    tokens.Put("--color-warning", 0xFFFFC22D)
    tokens.Put("--color-warning-content", 0xFF000000)
    tokens.Put("--color-error", 0xFFFF6F70)
    tokens.Put("--color-error-content", 0xFF000000)
    tokens.Put("--color-scheme", "light")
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
    If B4XDaisyVariants.TryRegisterTheme("cyberpunk", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_dark As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF1D232A)
    tokens.Put("--color-base-200", 0xFF191E24)
    tokens.Put("--color-base-300", 0xFF15191E)
    tokens.Put("--color-base-content", 0xFFF3F8FF)
    tokens.Put("--color-primary", 0xFF605DFF)
    tokens.Put("--color-primary-content", 0xFFEDF1FE)
    tokens.Put("--color-secondary", 0xFFF43098)
    tokens.Put("--color-secondary-content", 0xFFF9E4F0)
    tokens.Put("--color-accent", 0xFF00D0BB)
    tokens.Put("--color-accent-content", 0xFF084D49)
    tokens.Put("--color-neutral", 0xFF09090B)
    tokens.Put("--color-neutral-content", 0xFFE4E4E7)
    tokens.Put("--color-info", 0xFF00B9FA)
    tokens.Put("--color-info-content", 0xFF042E49)
    tokens.Put("--color-success", 0xFF00D093)
    tokens.Put("--color-success-content", 0xFF004C39)
    tokens.Put("--color-warning", 0xFFF6B900)
    tokens.Put("--color-warning-content", 0xFF793205)
    tokens.Put("--color-error", 0xFFFF667F)
    tokens.Put("--color-error-content", 0xFF4D0218)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "0.5rem")
    tokens.Put("--radius-field", "0.25rem")
    tokens.Put("--radius-box", "0.5rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 1)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("dark", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_dim As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF2A303C)
    tokens.Put("--color-base-200", 0xFF242933)
    tokens.Put("--color-base-300", 0xFF20252E)
    tokens.Put("--color-base-content", 0xFFB2CCD6)
    tokens.Put("--color-primary", 0xFF9FE88D)
    tokens.Put("--color-primary-content", 0xFF091307)
    tokens.Put("--color-secondary", 0xFFFF7D5D)
    tokens.Put("--color-secondary-content", 0xFF160503)
    tokens.Put("--color-accent", 0xFFC792E9)
    tokens.Put("--color-accent-content", 0xFF0E0813)
    tokens.Put("--color-neutral", 0xFF1C212B)
    tokens.Put("--color-neutral-content", 0xFFB2CCD6)
    tokens.Put("--color-info", 0xFF28EBFF)
    tokens.Put("--color-info-content", 0xFF011316)
    tokens.Put("--color-success", 0xFF62EFBD)
    tokens.Put("--color-success-content", 0xFF03140D)
    tokens.Put("--color-warning", 0xFFEFD057)
    tokens.Put("--color-warning-content", 0xFF141003)
    tokens.Put("--color-error", 0xFFFFAE9B)
    tokens.Put("--color-error-content", 0xFF160B09)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("dim", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_dracula As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF282A36)
    tokens.Put("--color-base-200", 0xFF232530)
    tokens.Put("--color-base-300", 0xFF1F202A)
    tokens.Put("--color-base-content", 0xFFF8F8F3)
    tokens.Put("--color-primary", 0xFFFF79C6)
    tokens.Put("--color-primary-content", 0xFF16050E)
    tokens.Put("--color-secondary", 0xFFBD93F9)
    tokens.Put("--color-secondary-content", 0xFF0D0815)
    tokens.Put("--color-accent", 0xFFFFB86C)
    tokens.Put("--color-accent-content", 0xFF160D04)
    tokens.Put("--color-neutral", 0xFF414558)
    tokens.Put("--color-neutral-content", 0xFFD6D7DB)
    tokens.Put("--color-info", 0xFF8BE9FD)
    tokens.Put("--color-info-content", 0xFF071316)
    tokens.Put("--color-success", 0xFF51FA7B)
    tokens.Put("--color-success-content", 0xFF021505)
    tokens.Put("--color-warning", 0xFFF1FA8C)
    tokens.Put("--color-warning-content", 0xFF141507)
    tokens.Put("--color-error", 0xFFFF5555)
    tokens.Put("--color-error-content", 0xFF160202)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("dracula", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_emerald As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFFFFF)
    tokens.Put("--color-base-200", 0xFFE8E8E8)
    tokens.Put("--color-base-300", 0xFFD1D1D1)
    tokens.Put("--color-base-content", 0xFF333C4D)
    tokens.Put("--color-primary", 0xFF66CC8A)
    tokens.Put("--color-primary-content", 0xFF223D30)
    tokens.Put("--color-secondary", 0xFF377CFB)
    tokens.Put("--color-secondary-content", 0xFFFFFFFF)
    tokens.Put("--color-accent", 0xFFF68067)
    tokens.Put("--color-accent-content", 0xFF000000)
    tokens.Put("--color-neutral", 0xFF333C4D)
    tokens.Put("--color-neutral-content", 0xFFF9FAFB)
    tokens.Put("--color-info", 0xFF00B3F0)
    tokens.Put("--color-info-content", 0xFF000000)
    tokens.Put("--color-success", 0xFF00A96F)
    tokens.Put("--color-success-content", 0xFF000000)
    tokens.Put("--color-warning", 0xFFFFC22D)
    tokens.Put("--color-warning-content", 0xFF000000)
    tokens.Put("--color-error", 0xFFFF6F70)
    tokens.Put("--color-error-content", 0xFF000000)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("emerald", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_fantasy As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFFFFFFF)
    tokens.Put("--color-base-200", 0xFFE8E8E8)
    tokens.Put("--color-base-300", 0xFFD1D1D1)
    tokens.Put("--color-base-content", 0xFF1F2937)
    tokens.Put("--color-primary", 0xFF6B0072)
    tokens.Put("--color-primary-content", 0xFFE3CEE4)
    tokens.Put("--color-secondary", 0xFF0075B0)
    tokens.Put("--color-secondary-content", 0xFFCFE4F4)
    tokens.Put("--color-accent", 0xFFFF912E)
    tokens.Put("--color-accent-content", 0xFF170700)
    tokens.Put("--color-neutral", 0xFF1F2937)
    tokens.Put("--color-neutral-content", 0xFFCDD0D3)
    tokens.Put("--color-info", 0xFF00B3F0)
    tokens.Put("--color-info-content", 0xFF000000)
    tokens.Put("--color-success", 0xFF00A96F)
    tokens.Put("--color-success-content", 0xFF000000)
    tokens.Put("--color-warning", 0xFFFFC22D)
    tokens.Put("--color-warning-content", 0xFF000000)
    tokens.Put("--color-error", 0xFFFF6F70)
    tokens.Put("--color-error-content", 0xFF000000)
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
    If B4XDaisyVariants.TryRegisterTheme("fantasy", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_forest As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF1B1717)
    tokens.Put("--color-base-200", 0xFF161212)
    tokens.Put("--color-base-300", 0xFF110D0D)
    tokens.Put("--color-base-content", 0xFFCAC9C9)
    tokens.Put("--color-primary", 0xFF1FB854)
    tokens.Put("--color-primary-content", 0xFF000000)
    tokens.Put("--color-secondary", 0xFF1EB88E)
    tokens.Put("--color-secondary-content", 0xFF000C07)
    tokens.Put("--color-accent", 0xFF1FB8AB)
    tokens.Put("--color-accent-content", 0xFF010C0B)
    tokens.Put("--color-neutral", 0xFF19362D)
    tokens.Put("--color-neutral-content", 0xFFCDD3D1)
    tokens.Put("--color-info", 0xFF00B3F0)
    tokens.Put("--color-info-content", 0xFF000000)
    tokens.Put("--color-success", 0xFF00A96F)
    tokens.Put("--color-success-content", 0xFF000000)
    tokens.Put("--color-warning", 0xFFFFC22D)
    tokens.Put("--color-warning-content", 0xFF000000)
    tokens.Put("--color-error", 0xFFFF6F70)
    tokens.Put("--color-error-content", 0xFF000000)
    tokens.Put("--color-scheme", "dark")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "2rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("forest", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_garden As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFFE9E7E7)
    tokens.Put("--color-base-200", 0xFFD4D2D2)
    tokens.Put("--color-base-300", 0xFFBEBDBD)
    tokens.Put("--color-base-content", 0xFF100F0F)
    tokens.Put("--color-primary", 0xFFF50076)
    tokens.Put("--color-primary-content", 0xFFFFFFFF)
    tokens.Put("--color-secondary", 0xFF8E4162)
    tokens.Put("--color-secondary-content", 0xFFEAD7DE)
    tokens.Put("--color-accent", 0xFF5C7F67)
    tokens.Put("--color-accent-content", 0xFFFFFFFF)
    tokens.Put("--color-neutral", 0xFF291E00)
    tokens.Put("--color-neutral-content", 0xFFE9E7E7)
    tokens.Put("--color-info", 0xFF00B3F0)
    tokens.Put("--color-info-content", 0xFF000000)
    tokens.Put("--color-success", 0xFF00A96F)
    tokens.Put("--color-success-content", 0xFF000000)
    tokens.Put("--color-warning", 0xFFFFC22D)
    tokens.Put("--color-warning-content", 0xFF000000)
    tokens.Put("--color-error", 0xFFFF6F70)
    tokens.Put("--color-error-content", 0xFF000000)
    tokens.Put("--color-scheme", "light")
    tokens.Put("--radius-selector", "1rem")
    tokens.Put("--radius-field", "0.5rem")
    tokens.Put("--radius-box", "1rem")
    tokens.Put("--size-selector", "0.25rem")
    tokens.Put("--size-field", "0.25rem")
    tokens.Put("--border", "1px")
    tokens.Put("--depth", 0)
    tokens.Put("--noise", 0)
    tokens.Put("--theme-source", "daisyui")
    tokens.Put("--theme-source-version", "v5.8.3")
    If B4XDaisyVariants.TryRegisterTheme("garden", tokens) Then
        Return 1
    End If
    Return 0
End Sub

Private Sub RegisterTheme_halloween As Int
    Dim tokens As Map
    tokens.Initialize
    tokens.Put("--color-base-100", 0xFF1B1816)
    tokens.Put("--color-base-200", 0xFF0B0908)
    tokens.Put("--color-base-300", 0xFF000000)
    tokens.Put("--color-base-content", 0xFFCDCDCD)
    tokens.Put("--color-primary", 0xFFFF9A33)
    tokens.Put("--color-primary-content", 0xFF131616)
    tokens.Put("--color-secondary", 0xFF7900BE)
    tokens.Put("--color-secondary-content", 0xFFE3D4F6)
    tokens.Put("--color-accent", 0xFF50A700)
    tokens.Put("--color-accent-content", 0xFF000000)
    tokens.Put("--color-neutral", 0xFF2F1B05)
    tokens.Put("--color-neutral-content", 0xFFD2CCC7)
    tokens.Put("--color-info", 0xFF2563EB)
    tokens.Put("--color-info-content", 0xFFD2E2FF)
    tokens.Put("--color-success", 0xFF18A34A)
    tokens.Put("--color-success-content", 0xFF000A02)
    tokens.Put("--color-warning", 0xFFD97708)
    tokens.Put("--color-warning-content", 0xFF110500)
    tokens.Put("--color-error", 0xFFF35248)
    tokens.Put("--color-error-content", 0xFF140202)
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
    If B4XDaisyVariants.TryRegisterTheme("halloween", tokens) Then
        Return 1
    End If
    Return 0
End Sub
