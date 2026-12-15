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
    js.Code = "function greet(name) {" & CRLF & _
        "    const message = " & Chr(34) & "Hello, " & Chr(34) & " + name;" & CRLF & _
        "    // Say hello" & CRLF & _
        "    console.log(message);" & CRLF & _
        "    return message;" & CRLF & _
        "}"
    y = y + 250dip

    y = pageScroll.AddSectionTitle("B4X · Monokai", y, False)
    Dim bx As B4XDaisyCodeView
    bx.Initialize(Me, "bx")
    bx.AddToParent(pnlHost, pad, y, w, 250dip)
    bx.Language = "b4x"
    bx.Theme = "monokai"
    bx.Code = "Sub Process_Globals" & CRLF & _
        "    Private fx As JFX" & CRLF & _
        "End Sub" & CRLF & CRLF & _
        "Sub AppStart (Form1 As Form, Args() As String)" & CRLF & _
        "    Log(" & Chr(34) & "Hello from B4X" & Chr(34) & ")" & CRLF & _
        "End Sub"
    y = y + 270dip

    y = pageScroll.AddSectionTitle("B4X · Lexical regression sample", y, False)
    Dim bxLex As B4XDaisyCodeView
    bxLex.Initialize(Me, "bxLex")
    bxLex.AddToParent(pnlHost, pad, y, w, 280dip)
    bxLex.Language = "b4x"
    bxLex.Theme = "daisyui"
    bxLex.Code = "Sub LexicalExamples" & CRLF & _
        "    Dim user As String = $" & Chr(34) & "Hello ${Name}" & Chr(34) & "$" & CRLF & _
        "    Dim query As String = $" & Chr(34) & CRLF & _
        "SELECT * FROM users" & CRLF & _
        "WHERE id >= 10" & CRLF & _
        Chr(34) & "$" & CRLF & _
        "    Dim ratio As Double = 1.25E-3" & CRLF & _
        "    Dim mask As Int = 0xFF00FF00" & CRLF & _
        "    If ratio > 0 And mask <> 0 Then" & CRLF & _
        "        Log(NumberFormat(ratio, 1, 4))" & CRLF & _
        "    End If" & CRLF & _
        "End Sub"
    y = y + 300dip

    y = pageScroll.AddSectionTitle("B4X · User-defined types and declarations", y, False)
    Dim bxTypes As B4XDaisyCodeView
    bxTypes.Initialize(Me, "bxTypes")
    bxTypes.AddToParent(pnlHost, pad, y, w, 260dip)
    bxTypes.Language = "b4x"
    bxTypes.Theme = "daisyui"
    bxTypes.Code = "Sub Process_Globals" & CRLF & _
        "    Type TPerson (Name As String, Age As Int)" & CRLF & _
        "    Private currentPerson As TPerson" & CRLF & _
        "End Sub" & CRLF & CRLF & _
        "Sub SavePerson(person As TPerson, retryCount As Int)" & CRLF & _
        "    Dim backup As TPerson" & CRLF & _
        "    backup = person" & CRLF & _
        "    For Each item As TPerson In people" & CRLF & _
        "        Log(item.Name)" & CRLF & _
        "    Next" & CRLF & _
        "End Sub"
    y = y + 280dip

    y = pageScroll.AddSectionTitle("JSON · DaisyUI active theme", y, False)
    Dim json As B4XDaisyCodeView
    json.Initialize(Me, "json")
    json.AddToParent(pnlHost, pad, y, w, 190dip)
    json.Language = "json"
    json.Theme = "daisyui"
    json.Code = "{" & CRLF & _
        "    " & Chr(34) & "name" & Chr(34) & ": " & Chr(34) & "B4XDaisyCodeView" & Chr(34) & "," & CRLF & _
        "    " & Chr(34) & "native" & Chr(34) & ": true," & CRLF & _
        "    " & Chr(34) & "webview" & Chr(34) & ": false," & CRLF & _
        "    " & Chr(34) & "languages" & Chr(34) & ": [" & Chr(34) & "b4x" & Chr(34) & ", " & Chr(34) & "javascript" & Chr(34) & ", " & Chr(34) & "json" & Chr(34) & "]" & CRLF & _
        "}"
    y = y + 210dip


    pnlHost.Height = y + pad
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
