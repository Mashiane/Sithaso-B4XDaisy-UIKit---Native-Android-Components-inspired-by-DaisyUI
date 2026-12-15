B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#Event: Copy
#DesignerProperty: Key: Language, DisplayName: Language, FieldType: String, DefaultValue: javascript, Description: Source language (javascript, b4x, java, json, xml, sql, python, php, css, html, bash).
#DesignerProperty: Key: Theme, DisplayName: Theme, FieldType: String, DefaultValue: daisyui, List: daisyui|dark|light|dracula|monokai|github, Description: Syntax and surface theme.
#DesignerProperty: Key: ShowHeader, DisplayName: Show Header, FieldType: Boolean, DefaultValue: True, Description: Show mockup-code header.
#DesignerProperty: Key: ShowLineNumbers, DisplayName: Show Line Numbers, FieldType: Boolean, DefaultValue: True, Description: Show line-number gutter.
#DesignerProperty: Key: ShowCopyButton, DisplayName: Show Copy Button, FieldType: Boolean, DefaultValue: True, Description: Show copy action in header.
#DesignerProperty: Key: FontSize, DisplayName: Font Size, FieldType: Int, DefaultValue: 14, Description: Monospaced code font size in sp.
#DesignerProperty: Key: LineHeight, DisplayName: Line Height, FieldType: Int, DefaultValue: 22, Description: Code row height in dip.
#DesignerProperty: Key: Code, DisplayName: Code, FieldType: String, DefaultValue:, Description: Source code to display.
#DesignerProperty: Key: Visible, DisplayName: Visible, FieldType: Boolean, DefaultValue: True, Description: Show or hide component.
#IgnoreWarnings:12,9

' B4XDaisyCodeView - native read-only source viewer.
' DaisyUI mockup-code inspired presentation, rendered with B4XCanvas.
' No WebView, HTML, JavaScript renderer or third-party code-viewer dependency.

Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallback As Object
    Private mEventName As String
    Private mTag As Object

    Private mCode As String = ""
    Private mLanguage As String = "javascript"
    Private mTheme As String = "daisyui"
    Private mShowHeader As Boolean = True
    Private mShowLineNumbers As Boolean = True
    Private mShowCopyButton As Boolean = True
    Private mFontSize As Int = 14
    Private mLineHeight As Int = 22
    Private mVisible As Boolean = True
    Private mHighlightLine As Int = -1
    Private mTypeface As Typeface

    Private mSurface As B4XView
    Private mHeader As B4XView
    Private mLanguageLabel As B4XView
    Private mCopyButton As B4XView
    Private mDot1 As B4XView
    Private mDot2 As B4XView
    Private mDot3 As B4XView
    Private mHScroll As HorizontalScrollView
    Private mVScroll As ScrollView
    Private mDrawPanel As B4XView
    Private mCanvas As B4XCanvas
    Private mCanvasReady As Boolean
    Private mTokenizer As B4XDaisyCodeTokenizer
    Private mCodeFont As B4XFont
    Private mLineNumberFont As B4XFont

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
    Private cType As Int
    Private cConstant As Int
    Private cOperator As Int
    Private cPunctuation As Int
    Private cHighlight As Int
    Private cBorder As Int

    Private mPadding As Int = 12dip
    Private mHeaderHeight As Int = 42dip
    Private mGutterWidth As Int = 0
    Private mContentWidth As Int
    Private mContentHeight As Int
    Private mLineCount As Int
    Private mCodeLines() As String
    Private mTokenLines As List
    Private mTokensDirty As Boolean = True
    Private mInRefresh As Boolean
End Sub

#Region Initialization
Public Sub Initialize(Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
    mBase = xui.CreatePanel("")
    mBase.SetLayoutAnimated(0, 0, 0, 300dip, 220dip)
    mBase.Color = xui.Color_Transparent
    mTypeface = Typeface.MONOSPACE
    mTokenizer.Initialize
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
    mFontSize = Max(8, Min(32, B4XDaisyVariants.GetPropInt(Props, "FontSize", mFontSize)))
    mLineHeight = Max(12, Min(64, B4XDaisyVariants.GetPropInt(Props, "LineHeight", mLineHeight)))
    mCode = B4XDaisyVariants.GetPropString(Props, "Code", mCode)
    mVisible = B4XDaisyVariants.GetPropBool(Props, "Visible", mVisible)

    mTypeface = Typeface.MONOSPACE
    mTokenizer.Initialize
    BuildView
    Refresh
End Sub

Private Sub BuildView
    If mBase.IsInitialized = False Then Return
    mBase.RemoveAllViews
    mSurface = xui.CreatePanel("")
    mBase.AddView(mSurface, 0, 0, mBase.Width, mBase.Height)

    Dim headerPanel As Panel
    headerPanel.Initialize("")
    mHeader = headerPanel
    mSurface.AddView(mHeader, 0, 0, mBase.Width, mHeaderHeight)

    Dim dot As Panel
    dot.Initialize("")
    mDot1 = dot
    mHeader.AddView(mDot1, 12dip, 15dip, 10dip, 10dip)
    Dim dotB As Panel
    dotB.Initialize("")
    mDot2 = dotB
    mHeader.AddView(mDot2, 27dip, 15dip, 10dip, 10dip)
    Dim dotC As Panel
    dotC.Initialize("")
    mDot3 = dotC
    mHeader.AddView(mDot3, 42dip, 15dip, 10dip, 10dip)

    Dim lbl As Label
    lbl.Initialize("")
    mLanguageLabel = lbl
    mHeader.AddView(mLanguageLabel, 62dip, 0, 150dip, mHeaderHeight)

    Dim btn As Label
    btn.Initialize("copy")
    mCopyButton = btn
    mHeader.AddView(mCopyButton, Max(0, mBase.Width - 58dip), 5dip, 48dip, 32dip)
    mCopyButton.Text = "Copy"
    mCopyButton.Gravity = Gravity.CENTER
    mCopyButton.TextSize = 11
    mCopyButton.Typeface = Typeface.DEFAULT_BOLD

    mHScroll.Initialize(0, "")
    mSurface.AddView(mHScroll, 0, mHeaderHeight, mBase.Width, Max(1dip, mBase.Height - mHeaderHeight))
    Dim joH As JavaObject = mHScroll
    joH.RunMethod("setHorizontalScrollBarEnabled", Array(False))
    joH.RunMethod("setVerticalScrollBarEnabled", Array(False))

    mVScroll.Initialize(0)
    Dim joV As JavaObject = mVScroll
    joV.RunMethod("setVerticalScrollBarEnabled", Array(False))
    joV.RunMethod("setHorizontalScrollBarEnabled", Array(False))
    mHScroll.Panel.AddView(mVScroll, 0, 0, mBase.Width, Max(1dip, mBase.Height - mHeaderHeight))

    Dim drawPanel As Panel
    drawPanel.Initialize("")
    mDrawPanel = drawPanel
    mVScroll.Panel.AddView(mDrawPanel, 0, 0, mBase.Width, 1dip)
    mCanvas.Initialize(mDrawPanel)
    mCanvasReady = True
    ApplyTheme
End Sub
#End Region

#Region Theme
Private Sub ApplyTheme
    Dim themeName As String = mTheme.ToLowerCase
    Dim dark As Boolean = False

    Select Case themeName
        Case "daisyui"
            ' Follow the active B4XDaisyVariants / ThemeController palette.
            cBackground = B4XDaisyVariants.GetTokenColor("--color-base-100", 0xFFFFFFFF)
            cHeader = B4XDaisyVariants.GetTokenColor("--color-base-200", 0xFFF0F1F3)
            cForeground = B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF30343B)
            cBorder = B4XDaisyVariants.GetTokenColor("--color-base-300", 0xFFD5D9DE)
            dark = IsDarkColor(cBackground)
        Case "dark"
            dark = True
            cBackground = 0xFF191E24 : cHeader = 0xFF11161C : cForeground = 0xFFE5E7EB : cBorder = 0xFF303943
        Case "dracula"
            dark = True
            cBackground = 0xFF282A36 : cHeader = 0xFF21222C : cForeground = 0xFFF8F8F2 : cBorder = 0xFF44475A
        Case "monokai"
            dark = True
            cBackground = 0xFF272822 : cHeader = 0xFF1E1F1C : cForeground = 0xFFF8F8F2 : cBorder = 0xFF49483E
        Case Else
            cBackground = 0xFFFFFFFF : cHeader = 0xFFF1F3F5 : cForeground = 0xFF24292F : cBorder = 0xFFD0D7DE
    End Select

    cGutter = IIf(dark, 0xFF202832, 0xFFF4F5F6)
    cGutterText = IIf(dark, 0xFF89939F, 0xFF858C95)
    cKeyword = IIf(themeName = "monokai", 0xFFF92672, IIf(themeName = "dracula", 0xFFFF79C6, IIf(dark, 0xFF82AAFF, 0xFFCF222E)))
    cString = IIf(themeName = "monokai", 0xFFE6DB74, IIf(themeName = "dracula", 0xFFF1FA8C, IIf(dark, 0xFFC3E88D, 0xFF0A3069)))
    cComment = IIf(dark, 0xFF78838F, 0xFF6E7781)
    cNumber = IIf(dark, 0xFFF78C6C, 0xFF0550AE)
    cFunction = IIf(dark, 0xFF82AAFF, 0xFF8250DF)
    cType = IIf(dark, 0xFFFFCB6B, 0xFF953800)
    cConstant = IIf(dark, 0xFFF78C6C, 0xFF0550AE)
    cOperator = cForeground
    cPunctuation = cForeground
    cHighlight = IIf(dark, 0x443B82F6, 0x223B82F6)

    If mSurface.IsInitialized Then
        mSurface.Color = cBackground
        mSurface.SetColorAndBorder(cBackground, 1dip, cBorder, 8dip)
    End If
    If mHeader.IsInitialized Then
        mHeader.Color = cHeader
        mHeader.SetColorAndBorder(cHeader, 0, cHeader, 8dip)
    End If
    If mDot1.IsInitialized Then mDot1.SetColorAndBorder(0xFFFF5F57, 0, 0xFFFF5F57, 100dip)
    If mDot2.IsInitialized Then mDot2.SetColorAndBorder(0xFFFFBD2E, 0, 0xFFFFBD2E, 100dip)
    If mDot3.IsInitialized Then mDot3.SetColorAndBorder(0xFF28C840, 0, 0xFF28C840, 100dip)
    UpdateHeader
End Sub

Private Sub IsDarkColor(Value As Int) As Boolean
    Dim colorClass As JavaObject
    colorClass.InitializeStatic("android.graphics.Color")
    Dim red As Int = colorClass.RunMethod("red", Array(Value))
    Dim green As Int = colorClass.RunMethod("green", Array(Value))
    Dim blue As Int = colorClass.RunMethod("blue", Array(Value))
    Dim luminance As Float = (0.299 * red + 0.587 * green + 0.114 * blue) / 255
    Return luminance < 0.5
End Sub

Private Sub UpdateHeader
    If mLanguageLabel.IsInitialized Then
        mLanguageLabel.Text = mLanguage.ToUpperCase
        mLanguageLabel.TextColor = cForeground
        mLanguageLabel.TextSize = 11
        mLanguageLabel.Gravity = Gravity.CENTER_VERTICAL
        mLanguageLabel.Typeface = Typeface.DEFAULT_BOLD
    End If
    If mCopyButton.IsInitialized Then
        mCopyButton.TextColor = cForeground
        mCopyButton.Color = xui.Color_Transparent
        mCopyButton.Visible = mShowCopyButton And mShowHeader
    End If
End Sub
#End Region

#Region Rendering
Public Sub Refresh
    If mBase.IsInitialized = False Or mInRefresh Then Return
    mInRefresh = True
    ApplyTheme
    mBase.Visible = mVisible
    mSurface.SetLayoutAnimated(0, 0, 0, mBase.Width, mBase.Height)
    mHeader.SetLayoutAnimated(0, 0, 0, mBase.Width, mHeaderHeight)
    mLanguageLabel.SetLayoutAnimated(0, 62dip, 0, Max(80dip, mBase.Width - 130dip), mHeaderHeight)
    mCopyButton.SetLayoutAnimated(0, Max(0, mBase.Width - 58dip), 5dip, 48dip, 32dip)
    mHeader.Visible = mShowHeader
    Dim top As Int = IIf(mShowHeader, mHeaderHeight, 0)
    Dim hostHeight As Int = Max(1dip, mBase.Height - top)
    mHScroll.SetLayoutAnimated(0, 0, top, mBase.Width, hostHeight)
    UpdateHeader
    DrawCode
    mInRefresh = False
End Sub

Private Sub DrawCode
    If mCanvasReady = False Or mBase.IsInitialized = False Then Return

    mLineHeight = Max(mLineHeight, Ceil(mFontSize * 1.4))
    mCodeFont = xui.CreateFont(mTypeface, mFontSize)
    mLineNumberFont = xui.CreateFont(Typeface.MONOSPACE, 10)
    Dim normalized As String = mCode.Replace(CRLF, Chr(10)).Replace(CR, Chr(10))
    mCodeLines = Regex.Split(Chr(10), normalized)
    If mCodeLines.Length = 0 Then
        Dim emptyLines(1) As String
        emptyLines(0) = ""
        mCodeLines = emptyLines
    End If
    mLineCount = mCodeLines.Length
    If mTokensDirty Or mTokenLines.IsInitialized = False Then
        mTokenLines = mTokenizer.Tokenize(mCode, mLanguage)
        mTokensDirty = False
    End If

    Dim gutterDigits As Int = NumberFormat(mLineCount, 1, 0).Length
    mGutterWidth = IIf(mShowLineNumbers, Max(38dip, (gutterDigits + 2) * 9dip), 0)
    Dim maxTextWidth As Float = 0
    For Each line As String In mCodeLines
        Dim bounds As B4XRect = mCanvas.MeasureText(ExpandTabs(line), mCodeFont)
        maxTextWidth = Max(maxTextWidth, bounds.Width)
    Next

    Dim codeWidth As Int = Ceil(maxTextWidth) + mPadding * 2 + mGutterWidth + 8dip
    mContentWidth = Max(mBase.Width, codeWidth)
    Dim top As Int = IIf(mShowHeader, mHeaderHeight, 0)
    Dim viewportHeight As Int = Max(1dip, mBase.Height - top)
    mContentHeight = Max(viewportHeight, mPadding * 2 + mLineCount * mLineHeight)

    ' The outer HorizontalScrollView owns the content width. The inner ScrollView
    ' owns vertical movement. This avoids WebView and keeps both axes native.
    mHScroll.Panel.Width = mContentWidth
    mHScroll.Panel.Height = viewportHeight
    mVScroll.SetLayoutAnimated(0, 0, 0, mContentWidth, viewportHeight)
    mVScroll.Panel.Width = mContentWidth
    mVScroll.Panel.Height = mContentHeight
    mDrawPanel.SetLayoutAnimated(0, 0, 0, mContentWidth, mContentHeight)
    mDrawPanel.Color = cBackground

    mCanvas.Initialize(mDrawPanel)
    mCanvas.ClearRect(mCanvas.TargetRect)
    mCanvas.DrawRect(mCanvas.TargetRect, cBackground, True, 0)

    Dim gutterRect As B4XRect
    gutterRect.Initialize(0, 0, mGutterWidth, mContentHeight)
    If mShowLineNumbers Then mCanvas.DrawRect(gutterRect, cGutter, True, 0)

    Dim sampleBounds As B4XRect = mCanvas.MeasureText("Mg", mCodeFont)
    Dim numberBounds As B4XRect = mCanvas.MeasureText("1", mLineNumberFont)
    Dim baselineOffset As Float = -sampleBounds.Top
    Dim numberBaselineOffset As Float = -numberBounds.Top

    For i = 0 To mLineCount - 1
        Dim lineTop As Int = mPadding + i * mLineHeight
        Dim baseline As Float = lineTop + (mLineHeight - sampleBounds.Height) / 2 + baselineOffset
        If i + 1 = mHighlightLine Then
            Dim highlightRect As B4XRect
            highlightRect.Initialize(mGutterWidth, lineTop, mContentWidth, lineTop + mLineHeight)
            mCanvas.DrawRect(highlightRect, cHighlight, True, 0)
        End If
        If mShowLineNumbers Then
            Dim numberBaseline As Float = lineTop + (mLineHeight - numberBounds.Height) / 2 + numberBaselineOffset
            mCanvas.DrawText((i + 1).As(String), mGutterWidth - 9dip, numberBaseline, mLineNumberFont, cGutterText, "RIGHT")
        End If
        Dim lineTokens As List = mTokenLines.Get(i)
        DrawTokenLine(lineTokens, mPadding + mGutterWidth, baseline)
    Next
    mCanvas.Invalidate
End Sub

Private Sub ExpandTabs(Value As String) As String
    Return Value.Replace(Chr(9), "    ")
End Sub

Private Sub DrawTokenLine(Tokens As List, StartX As Float, Baseline As Float)
    Dim x As Float = StartX
    For Each token As Map In Tokens
        Dim value As String = token.Get("Text")
        Dim kind As String = token.Get("Kind")
        Dim color As Int = ResolveTokenColor(kind)
        mCanvas.DrawText(value, x, Baseline, mCodeFont, color, "LEFT")
        Dim bounds As B4XRect = mCanvas.MeasureText(value, mCodeFont)
        x = x + bounds.Width
    Next
End Sub

Private Sub ResolveTokenColor(Kind As String) As Int
    Select Case Kind
        Case "keyword"
            Return cKeyword
        Case "string"
            Return cString
        Case "comment"
            Return cComment
        Case "number"
            Return cNumber
        Case "function"
            Return cFunction
        Case "type"
            Return cType
        Case "constant"
            Return cConstant
        Case "operator"
            Return cOperator
        Case "punctuation"
            Return cPunctuation
        Case Else
            Return cForeground
    End Select
End Sub
#End Region

#Region Public API
Public Sub SetCode(Source As String)
    mCode = Source
    mTokensDirty = True
    If mVScroll.IsInitialized Then mVScroll.ScrollPosition = 0
    If mHScroll.IsInitialized Then mHScroll.ScrollPosition = 0
    DrawCode
End Sub

Public Sub getCode As String
    Return mCode
End Sub

Public Sub setCode(Value As String)
    SetCode(Value)
End Sub

Public Sub setLanguage(Value As String)
    mLanguage = Value.Trim.ToLowerCase
    mTokensDirty = True
    UpdateHeader
    DrawCode
End Sub

Public Sub getLanguage As String
    Return mLanguage
End Sub

Public Sub setTheme(Value As String)
    mTheme = Value.Trim.ToLowerCase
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
    UpdateHeader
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

Public Sub SetTypeface(Value As Typeface)
    mTypeface = Value
    DrawCode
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
    If mVScroll.IsInitialized = False Then Return
    Dim target As Int = Max(0, mPadding + (LineNumber - 1) * mLineHeight)
    mVScroll.ScrollPosition = target
End Sub

Public Sub ScrollToStart
    If mVScroll.IsInitialized Then mVScroll.ScrollPosition = 0
    If mHScroll.IsInitialized Then mHScroll.ScrollPosition = 0
End Sub

Public Sub CopyToClipboard
    Try
        Dim context As JavaObject
        context.InitializeContext
        Dim clipboard As JavaObject = context.RunMethod("getSystemService", Array("clipboard"))
        Dim clipClass As JavaObject
        clipClass.InitializeStatic("android.content.ClipData")
        Dim clip As JavaObject = clipClass.RunMethod("newPlainText", Array("code", mCode))
        clipboard.RunMethod("setPrimaryClip", Array(clip))
        If SubExists(mCallback, mEventName & "_Copy") Then CallSub(mCallback, mEventName & "_Copy")
    Catch
        Log("B4XDaisyCodeView.CopyToClipboard: " & LastException.Message)
    End Try
End Sub

Private Sub copy_Click
    CopyToClipboard
End Sub
#End Region

#Region Layout
Public Sub Base_Resize(Width As Double, Height As Double)
    If mBase.IsInitialized = False Or mSurface.IsInitialized = False Then Return
    mSurface.SetLayoutAnimated(0, 0, 0, Width, Height)
    mHeader.SetLayoutAnimated(0, 0, 0, Width, mHeaderHeight)
    mLanguageLabel.SetLayoutAnimated(0, 62dip, 0, Max(80dip, Width - 130dip), mHeaderHeight)
    mCopyButton.SetLayoutAnimated(0, Max(0, Width - 58dip), 5dip, 48dip, 32dip)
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
#End Region
