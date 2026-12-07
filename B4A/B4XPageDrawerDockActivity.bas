B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

Sub Class_Globals
	Private xui As XUI
	Private Root As B4XView
	Private pageScroll As B4XDaisyPageScroll
	Private PAGE_PAD As Int = 16dip
End Sub

Public Sub Initialize As Object
	Return Me
End Sub

Public Sub AddToParent(Parent As B4XView, Left As Int, Top As Int, Width As Int, Height As Int)
	Root = xui.CreatePanel("")
	Parent.AddView(Root, Left, Top, Width, Height)
	pageScroll.Initialize(Me, "pageScroll")
	pageScroll.AddToParent(Root, 0, 0, Width, Height)
	pageScroll.Transparent = True
	pageScroll.PagePadding = PAGE_PAD
	RenderPage
End Sub

Public Sub SetVisible(Visible As Boolean)
	If Root.IsInitialized Then Root.Visible = Visible
End Sub

Public Sub Resize(Width As Int, Height As Int)
	If Root.IsInitialized = False Then Return
	Root.SetLayoutAnimated(0, Root.Left, Root.Top, Width, Height)
	pageScroll.SetLayoutAnimated(0, 0, 0, Width, Height)
	RenderPage
End Sub

Private Sub RenderPage
	pageScroll.Clear
	Dim width As Int = pageScroll.UsableWidth
	Dim y As Int = pageScroll.PagePadding
	y = pageScroll.AddSectionTitle("Activity", y, False)
	y = AddInfoCard("Recent activity", "Your latest updates appear here." & CRLF & CRLF & "• Project brief updated" & CRLF & "• Two tasks completed" & CRLF & "• New message received", y, width)
	y = AddInfoCard("Navigation state", "The selected dock item follows the page currently shown.", y, width)
	AddPageAction("Mark Activity Reviewed", y, width)
	pageScroll.AutoFit
End Sub

Private Sub AddInfoCard(Title As String, Body As String, Top As Int, Width As Int) As Int
	Dim card As B4XDaisyCard
	card.Initialize(Me, "card")
	Dim cardView As B4XView = card.AddToParent(pageScroll.Panel, pageScroll.PagePadding, Top, Width, 0)
	card.Title = Title
	card.Style = "border"
	card.Shadow = "sm"
	card.LayoutMode = "none"
	card.CardBody.RemoveAllViews

	Dim bodyText As B4XDaisyText
	bodyText.Initialize(Me, "")
	bodyText.AddToParent(card.CardBody, 0, 0, Width - 32dip, 0)
	bodyText.Text = Body
	bodyText.TextSize = 14
	bodyText.AutoResize = True
	card.Refresh
	Return Top + cardView.Height + 14dip
End Sub

Private Sub AddPageAction(Text As String, Top As Int, Width As Int)
	Dim action As B4XDaisyButton
	action.Initialize(Me, "pageAction")
	action.AddToParent(pageScroll.Panel, pageScroll.PagePadding, Top, Width, 40dip)
	action.Text = Text
	action.Variant = "primary"
	action.Size = "sm"
End Sub

Private Sub pageAction_Click(Tag As Object)
	B4XPages.MainPage.ShowToast("Activity page handled this event.", False)
End Sub
