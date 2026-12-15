B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

Sub Class_Globals
    Private Root As B4XView
    Private xui As XUI
    Private pageScroll As B4XDaisyPageScroll
    Private pnlHost As B4XView
End Sub

Public Sub Initialize As Object
    Return Me
End Sub

Private Sub B4XPage_Created(Root1 As B4XView)
    Root = Root1
    Root.Color = B4XDaisyVariants.GetTokenColor("--color-base-200", 0xFFF3F4F6)
    pageScroll.Initialize(Me, "pageScroll")
    pageScroll.AddToParent(Root, 0, 0, Root.Width, Root.Height)
    pnlHost = pageScroll.Panel
    RenderExamples
End Sub

Private Sub RenderExamples
    pageScroll.Clear
    Dim pad As Int = pageScroll.PagePadding
    Dim w As Int = pageScroll.UsableWidth
    Dim y As Int = pad

    y = pageScroll.AddSectionTitle("JavaScript · Dracula", y, False)
    Dim js As B4XDaisyCodeView
    js.Initialize(Me, "js")
    js.AddToParent(pnlHost, pad, y, w, 230dip)
    js.Language = "javascript"
    js.Theme = "dracula"
    js.Code = $"function greet(name) {
    const message = "Hello, " + name;
    // Say hello
    console.log(message);
    return message;
}"$
    y = y + 250dip

    y = pageScroll.AddSectionTitle("B4X · Monokai", y, False)
    Dim bx As B4XDaisyCodeView
    bx.Initialize(Me, "bx")
    bx.AddToParent(pnlHost, pad, y, w, 250dip)
    bx.Language = "b4x"
    bx.Theme = "monokai"
    bx.Code = $"Sub Process_Globals
    Private fx As JFX
End Sub

Sub AppStart (Form1 As Form, Args() As String)
    Log("Hello from B4X")
End Sub"$
    y = y + 270dip

    y = pageScroll.AddSectionTitle("JSON · Light", y, False)
    Dim json As B4XDaisyCodeView
    json.Initialize(Me, "json")
    json.AddToParent(pnlHost, pad, y, w, 190dip)
    json.Language = "json"
    json.Theme = "light"
    json.Code = $"{
    "name": "B4XDaisyCodeView",
    "native": true,
    "webview": false,
    "languages": ["b4x", "javascript", "json"]
}"$
    y = y + 210dip

    y = pageScroll.AddSectionTitle("Controls", y, False)
    Dim btn As B4XDaisyButton
    btn.Initialize(Me, "controls")
    btn.AddToParent(pnlHost, pad, y, 120dip, 40dip)
    btn.Text = "Highlight line 3"
    btn.Variant = "primary"
    y = y + 52dip

    pnlHost.Height = y + pad
End Sub

Private Sub controls_Click(Tag As Object)
End Sub

Private Sub B4XPage_Resize(Width As Int, Height As Int)
    If pageScroll.IsInitialized Then
        pageScroll.Base_Resize(Width, Height)
        RenderExamples
    End If
End Sub

Private Sub B4XPage_Appear
    CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub
