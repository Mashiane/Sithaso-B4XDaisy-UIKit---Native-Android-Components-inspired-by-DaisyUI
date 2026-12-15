B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#Event: Copy
#Event: LineClick (Line As Int)
#DesignerProperty: Key: Language, DisplayName: Language, FieldType: String, DefaultValue: javascript, Description: Source language (javascript, b4x, java, json, xml, sql, python, php, css, html, bash).
#DesignerProperty: Key: Theme, DisplayName: Theme, FieldType: String, DefaultValue: dark, List: dark|light|dracula|monokai|github, Description: Syntax and surface theme.
#DesignerProperty: Key: ShowHeader, DisplayName: Show Header, FieldType: Boolean, DefaultValue: True, Description: Show mockup-code header.
#DesignerProperty: Key: ShowLineNumbers, DisplayName: Show Line Numbers, FieldType: Boolean, DefaultValue: True, Description: Show line-number gutter.
#DesignerProperty: Key: ShowCopyButton, DisplayName: Show Copy Button, FieldType: Boolean, DefaultValue: True, Description: Show copy action in header.
#DesignerProperty: Key: FontSize, DisplayName: Font Size, FieldType: Int, DefaultValue: 14, Description: Monospaced code font size in sp.
#DesignerProperty: Key: LineHeight, DisplayName: Line Height, FieldType: Int, DefaultValue: 22, Description: Code row height in dip.
#DesignerProperty: Key: Code, DisplayName: Code, FieldType: String, DefaultValue:, Description: Source code to display.
#DesignerProperty: Key: Visible, DisplayName: Visible, FieldType: Boolean, DefaultValue: True, Description: Show or hide component.
#IgnoreWarnings:12,9

' B4XDaisyCodeView
' Native, read-only DaisyUI mockup-code inspired source viewer.
' Rendering is performed with B4XCanvas; no WebView or HTML rendering is used.

Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallback As Object
    Private mEventName As String
    Private mTag As Object

    Private mCode As String = ""
    Private mLanguage As String = "javascript"
    Private mTheme As String = "dark"
    Private mShowHeader As Boolean = True
    Private mShowLineNumbers As Boolean = True
    Private mShowCopyButton As Boolean = True
    Private mFontSize As Int = 14
    Private mLineHeight As Int = 22
    Private mVisible As Boolean = True
    Private mHighlightLine As Int = -1

    Private mSurface As B4XView
    Private mHeader As B4XView
    Private mCodeHost As B4XView
    Private mScroll As ScrollView
    Private mCodePanel As B4XView
    Private mCanvas As B4XCanvas
    Private mCopyButton As B4XView
    Private mLanguageLabel As B4XView

    Private cBackground As Int
    Private cHeader As Int
    Private cForeground As Int
    Private cGutter As Int
    Private cGutterText As Int
    Private cKeyword As Int
    Private cString As Int
    Private cComment As Int
    Private cNumber As Int
    Private cFunction As Int
    Private cOperator As Int
    Private cHighlight As Int

    Private mPadding As Int = 12dip
    Private mHeaderHeight As Int = 42dip
    Private mGutterWidth As Int = 42dip
    Private mMeasuredCodeWidth As Int
    Private mLineCount As Int
End Sub

Public Sub Initialize(Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
    mBase = xui.CreatePanel("")
    mBase.SetLayoutAnimated(0, 0, 0, 300dip, 220dip)
    mBase.Color = xui.Color_Transparent
    BuildView
End Sub

Public Sub DesignerCreateView(Base As Object, Lbl As Label, Props As Map)
    mBase = Base
    mTag = mBase.Tag
    mBase.Tag = Me
    mBase.Color = xui.Color_Transparent

    mLanguage = B4XDaisyVariants.GetPropString(Props, "Language", mLanguage)
    mTheme = B4XDaisyVariants.GetPropString(Props, "Theme", mTheme)
    mShowHeader = B4XDaisyVariants.GetPropBool(Props, "ShowHeader", mShowHeader)
    mShowLineNumbers = B4XDaisyVariants.GetPropBool(Props, "ShowLineNumbers", mShowLineNumbers)
    mShowCopyButton = B4XDaisyVariants.GetPropBool(Props, "ShowCopyButton", mShowCopyButton)
    mFontSize = B4XDaisyVariants.GetPropInt(Props, "FontSize", mFontSize)
    mLineHeight = B4XDaisyVariants.GetPropInt(Props, "LineHeight", mLineHeight)
    mCode = B4XDaisyVariants.GetPropString(Props, "Code", mCode)
    mVisible = B4XDaisyVariants.GetPropBool(Props, "Visible", mVisible)

    BuildView
    Refresh
End Sub

Private Sub BuildView
    mSurface = xui.CreatePanel("")
    mBase.AddView(mSurface, 0, 0, mBase.Width, mBase.Height)

    Dim pnlHeader As Panel
    pnlHeader.Initialize("")
    mHeader = pnlHeader
    mSurface.AddView(mHeader, 0, 0, mBase.Width, mHeaderHeight)

    Dim pnlScroll As Panel
    pnlScroll.Initialize("")
    mCodeHost = pnlScroll
    mSurface.AddView(mCodeHost, 0, mHeaderHeight, mBase.Width, Max(1dip, mBase.Height - mHeaderHeight))

    mScroll.Initialize(Max(1dip, mBase.Height - mHeaderHeight))
    mCodeHost.AddView(mScroll, 0, 0, mCodeHost.Width, mCodeHost.Height)
    mCodePanel = mScroll.Panel
    mCodePanel.Color = xui.Color_Transparent

    Dim lbl As Label
    lbl.Initialize("")
    mLanguageLabel = lbl
    mHeader.AddView(mLanguageLabel, 14dip, 0, 150dip, mHeaderHeight)

    Dim btn As Label
    btn.Initialize("copy")
    mCopyButton = btn
    mHeader.AddView(mCopyButton, Max(0, mHeader.Width - 52dip), 5dip, 42dip, 32dip)
    mCopyButton.Text = "Copy"
    mCopyButton.Gravity = Gravity.CENTER
    mCopyButton.TextSize = 11
    mCopyButton.Typeface = Typeface.DEFAULT_BOLD

    ApplyTheme
End Sub

Private Sub ApplyTheme
    Dim dark As Boolean = (mTheme.ToLowerCase = "dark" Or mTheme.ToLowerCase = "dracula" Or mTheme.ToLowerCase = "monokai")
    cBackground = IIf(dark, 0xFF191E24, 0xFFF7F7F7)
    cHeader = IIf(dark, 0xFF11161C, 0xFFECECEC)
    cForeground = IIf(dark, 0xFFE5E7EB, 0xFF30343B)
    cGutter = IIf(dark, 0xFF202832, 0xFFF0F1F3)
    cGutterText = IIf(dark, 0xFF89939F, 0xFF89909A)
    cKeyword = IIf(mTheme.ToLowerCase = "monokai", 0xFFF92672, IIf(mTheme.ToLowerCase = "dracula", 0xFFFF79C6, 0xFF82AAFF))
    cString = IIf(mTheme.ToLowerCase = "monokai", 0xFFE6DB74, IIf(mTheme.ToLowerCase = "dracula", 0xFFF1FA8C, 0xFFC3E88D))
    cComment = IIf(dark, 0xFF78838F, 0xFF7B8490)
    cNumber = IIf(dark, 0xFFF78C6C, 0xFFB45F32)
    cFunction = IIf(dark, 0xFF82AAFF, 0xFF356FC2)
    cOperator = cForeground
    cHighlight = IIf(dark, 0x333B82F6, 0x223B82F6)

    mSurface.Color = cBackground
    mSurface.SetColorAndBorder(cBackground, 1dip, IIf(dark, 0xFF303943, 0xFFD5D9DE), 8dip)
    mHeader.Color = cHeader
    mHeaderLabelUpdate
End Sub

Private Sub mHeaderLabelUpdate
    If mLanguageLabel.IsInitialized Then
        mLanguageLabel.Text = mLanguage.ToUpperCase
        mLanguageLabel.TextColor = cForeground
        mLanguageLabel.TextSize = 12
        mLanguageLabel.Gravity = Gravity.CENTER_VERTICAL
        mLanguageLabel.Typeface = Typeface.DEFAULT_BOLD
    End If
    If mCopyButton.IsInitialized Then
        mCopyButton.TextColor = cForeground
        mCopyButton.Color = xui.Color_Transparent
        mCopyButton.Visible = mShowCopyButton
    End If
End Sub

Public Sub Refresh
    If mBase.IsInitialized = False Then Return
    ApplyTheme
    mBase.Visible = mVisible
    mHeader.Visible = mShowHeader
    Dim top As Int = IIf(mShowHeader, mHeaderHeight, 0)
    mCodeHost.SetLayoutAnimated(0, 0, top, mBase.Width, Max(1dip, mBase.Height - top))
    mScroll.SetLayout(0, 0, mCodeHost.Width, mCodeHost.Height)
    DrawCode
End Sub

Public Sub SetCode(Source As String)
    mCode = Source
    DrawCode
End Sub

Public Sub getCode As String
    Return mCode
End Sub

Public Sub setCode(Value As String)
    SetCode(Value)
End Sub

Public Sub setLanguage(Value As String)
    mLanguage = Value
    mHeaderLabelUpdate
    DrawCode
End Sub

Public Sub getLanguage As String
    Return mLanguage
End Sub

Public Sub setTheme(Value As String)
    mTheme = Value
    Refresh
End Sub

Public Sub getTheme As String
    Return mTheme
End Sub

Public Sub setShowLineNumbers(Value As Boolean)
    mShowLineNumbers = Value
    DrawCode
End Sub

Public Sub getShowLineNumbers As Boolean
    Return mShowLineNumbers
End Sub

Public Sub setShowHeader(Value As Boolean)
    mShowHeader = Value
    Refresh
End Sub

Public Sub getShowHeader As Boolean
    Return mShowHeader
End Sub

Public Sub setShowCopyButton(Value As Boolean)
    mShowCopyButton = Value
    mHeaderLabelUpdate
End Sub

Public Sub getShowCopyButton As Boolean
    Return mShowCopyButton
End Sub

Public Sub setFontSize(Value As Int)
    mFontSize = Max(8, Min(32, Value))
    DrawCode
End Sub

Public Sub getFontSize As Int
    Return mFontSize
End Sub

Public Sub setLineHeight(Value As Int)
    mLineHeight = Max(12, Min(64, Value))
    DrawCode
End Sub

Public Sub getLineHeight As Int
    Return mLineHeight
End Sub

Public Sub setVisible(Value As Boolean)
    mVisible = Value
    If mBase.IsInitialized Then mBase.Visible = Value
End Sub

Public Sub getVisible As Boolean
    Return mVisible
End Sub

Public Sub HighlightLine(LineNumber As Int)
    mHighlightLine = LineNumber
    DrawCode
End Sub

Public Sub ClearHighlight
    mHighlightLine = -1
    DrawCode
End Sub

Public Sub ScrollToLine(LineNumber As Int)
    If mScroll.IsInitialized = False Then Return
    Dim target As Int = Max(0, (LineNumber - 1) * mLineHeight)
    mScroll.ScrollPosition = target
End Sub

Public Sub CopyToClipboard
    Dim jo As JavaObject
    jo.InitializeContext
    Dim clipboard As JavaObject = jo.RunMethod("getSystemService", Array("clipboard"))
    Dim clip As JavaObject = clipboard.RunMethod("newPlainText", Array("code", mCode))
    clipboard.RunMethod("setPrimaryClip", Array(clip))
    If SubExists(mCallback, mEventName & "_Copy") Then CallSub(mCallback, mEventName & "_Copy")
End Sub

Private Sub copy_Click
    CopyToClipboard
End Sub

Private Sub DrawCode
    If mCodePanel.IsInitialized = False Then Return
    mCodePanel.RemoveAllViews
    mLineCount = 1
    For i = 0 To mCode.Length - 1
        If mCode.CharAt(i) = Chr(10) Then mLineCount = mLineCount + 1
    Next
    Dim longest As Int = 0
    Dim lines() As String = Regex.Split(CRLF, mCode.Replace(CRLF, Chr(10)))
    If lines.Length = 0 Then Dim lines() As String = Array As String("")
    For Each line As String In lines
        longest = Max(longest, line.Length)
    Next
    Dim charWidth As Int = Max(1dip, mFontSize * 0.62)
    mGutterWidth = IIf(mShowLineNumbers, Max(38dip, (mLineCount.ToString.Length + 2) * 10dip), 0)
    mMeasuredCodeWidth = Max(mCodeHost.Width, mPadding * 2 + mGutterWidth + longest * charWidth)
    Dim totalHeight As Int = Max(mCodeHost.Height, lines.Length * mLineHeight + mPadding * 2)
    mCodePanel.SetLayoutAnimated(0, 0, 0, mMeasuredCodeWidth, totalHeight)
    mCodePanel.Color = cBackground
    mCanvas.Initialize(mCodePanel)
    Dim y As Int = mPadding
    For i = 0 To lines.Length - 1
        Dim line As String = lines(i)
        If i + 1 = mHighlightLine Then
            mCanvas.DrawRect(0, y - 2dip, mMeasuredCodeWidth, y + mLineHeight, cHighlight, True, 0)
        End If
        If mShowLineNumbers Then
            mCanvas.DrawText((i + 1).As(String), mPadding, y + mLineHeight - 5dip, Typeface.MONOSPACE, 11, cGutterText, "RIGHT")
        End If
        DrawHighlightedLine(line, y, i)
        y = y + mLineHeight
    Next
    mCanvas.Invalidate
End Sub

Private Sub DrawHighlightedLine(Line As String, Y As Int, LineIndex As Int)
    Dim x As Int = mPadding + mGutterWidth
    Dim tokens As List = TokenizeLine(Line, mLanguage)
    For Each token As Map In tokens
        Dim value As String = token.Get("text")
        Dim color As Int = token.Get("color")
        mCanvas.DrawText(value, x, Y + mLineHeight - 5dip, Typeface.MONOSPACE, mFontSize, color, "LEFT")
        x = x + value.Length * Max(1dip, mFontSize * 0.62)
    Next
End Sub

Private Sub TokenizeLine(Line As String, Language As String) As List
    Dim result As List
    result.Initialize
    Dim i As Int = 0
    Do While i < Line.Length
        Dim ch As String = Line.SubString2(i, i + 1)
        Dim token As Map
        token.Initialize
        Dim value As String = ch
        Dim color As Int = cForeground

        If ch = "'" Or ch = Chr(34) Then
            Dim quote As String = ch
            i = i + 1
            Do While i < Line.Length
                Dim nextChar As String = Line.SubString2(i, i + 1)
                value = value & nextChar
                i = i + 1
                If nextChar = quote Then Exit
            Loop
            color = cString
            token.Put("text", ch & value)
            token.Put("color", color)
            result.Add(token)
            Continue
        Else If ch = "/" And i + 1 < Line.Length And Line.SubString2(i, i + 2) = "//" Then
            value = Line.SubString(i)
            color = cComment
            i = Line.Length
        Else If ch = "'" And Language.ToLowerCase = "b4x" And i + 1 < Line.Length And Line.SubString2(i, i + 2) = "'" Then
            value = Line.SubString(i)
            color = cComment
            i = Line.Length
        Else If ch >= "0" And ch <= "9" Then
            Do While i + 1 < Line.Length
                Dim nc As String = Line.SubString2(i + 1, i + 2)
                If (nc >= "0" And nc <= "9") Or nc = "." Then
                    value = value & nc
                    i = i + 1
                Else
                    Exit
                End If
            Loop
            color = cNumber
        Else If IsIdentifierStart(ch) Then
            Do While i + 1 < Line.Length
                Dim nc As String = Line.SubString2(i + 1, i + 2)
                If IsIdentifierPart(nc) Then
                    value = value & nc
                    i = i + 1
                Else
                    Exit
                End If
            Loop
            color = ClassifyIdentifier(value, Language)
        End If

        token.Put("text", value)
        token.Put("color", color)
        result.Add(token)
        i = i + 1
    Loop
    Return result
End Sub

Private Sub IsIdentifierStart(Value As String) As Boolean
    Return (Value >= "a" And Value <= "z") Or (Value >= "A" And Value <= "Z") Or Value = "_"
End Sub

Private Sub IsIdentifierPart(Value As String) As Boolean
    Return IsIdentifierStart(Value) Or (Value >= "0" And Value <= "9")
End Sub

Private Sub ClassifyIdentifier(Value As String, Language As String) As Int
    Dim keywords As String = " function return var let const if else for while switch case break new class extends import export try catch throw async await public private static void int string boolean sub end if then dim as each in next do loop select case type module process global local "
    If Language.ToLowerCase = "b4x" Or Language.ToLowerCase = "basic" Then
        keywords = " sub end if then else for each in next do loop select case dim as public private static type class return try catch finally raise log wait for callsub "
    End If
    If keywords.Contains(" " & Value.ToLowerCase & " ") Then Return cKeyword
    If Value.Length > 0 And Value.CharAt(0) >= "A" And Value.CharAt(0) <= "Z" Then Return cFunction
    Return cForeground
End Sub

Public Sub Base_Resize(Width As Double, Height As Double)
    If mBase.IsInitialized = False Then Return
    If mSurface.IsInitialized = False Then Return
    mSurface.SetLayoutAnimated(0, 0, 0, Width, Height)
    Refresh
End Sub

Public Sub AddToParent(Parent As B4XView, Left As Int, Top As Int, Width As Int, Height As Int) As B4XView
    If Parent.IsInitialized = False Then Return mBase
    Parent.AddView(mBase, Left, Top, Width, Height)
    Refresh
    Return mBase
End Sub

Public Sub getView As B4XView
    Return mBase
End Sub

Public Sub getTag As Object
    Return mTag
End Sub

Public Sub setTag(Value As Object)
    mTag = Value
End Sub
