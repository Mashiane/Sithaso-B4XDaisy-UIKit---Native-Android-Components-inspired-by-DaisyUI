B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Globals
Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI
	Private mainDrawer As B4XDaisyDrawer
	Private sideMenu As B4XDaisyMenu
	Private topNavbar As B4XDaisyNavbar
	Private dock As B4XDaisyDock
	Private pnlPageHost As B4XView
	Private homePage As B4XPageDrawerDockHome
	Private activityPage As B4XPageDrawerDockActivity
	Private settingsPage As B4XPageDrawerDockSettings
	Private currentPage As String = "home"
	Private NAVBAR_H As Int = 56dip
	Private DOCK_H As Int = 64dip
	Private PAGE_PAD As Int = 16dip
End Sub
#End Region

#Region Initialization
Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(Root1 As B4XView)
	Root = Root1
	Root.Color = B4XDaisyVariants.GetTokenColor("--color-base-200", xui.Color_RGB(245, 247, 250))
	BuildShell(Root.Width, Root.Height)
	SelectDestination(currentPage)
End Sub
#End Region

#Region Shell
Private Sub BuildShell(Width As Int, Height As Int)
	Root.RemoveAllViews
	mainDrawer.Initialize(Me, "mainDrawer")
	mainDrawer.AddToParent(Root, 0, 0, Width, Height)

	BuildSideMenu(Height)

	topNavbar.Initialize(Me, "topNavbar")
	topNavbar.AddToParent(mainDrawer.CenterPanel, 0, 0, Width, NAVBAR_H)
	topNavbar.Variant = "base-100"
	topNavbar.Shadow = "sm"
	topNavbar.TitlePosition = "center"
	topNavbar.HamburgerVisible = True

	pnlPageHost = xui.CreatePanel("")
	mainDrawer.CenterPanel.AddView(pnlPageHost, 0, NAVBAR_H, Width, Max(1dip, Height - NAVBAR_H - DOCK_H))
	BuildPages(Width, Max(1dip, Height - NAVBAR_H - DOCK_H))

	dock.Initialize(Me, "dock")
	dock.Size = "md"
	dock.ActiveIndex = 0
	dock.AddToParent(mainDrawer.CenterPanel, 0, Height - DOCK_H, Width, DOCK_H)
	dock.AddItem("home", "Home", "dock-home.svg")
	dock.AddItem("activity", "Activity", "dock-inbox.svg")
	dock.AddItem("settings", "Settings", "dock-settings.svg")
End Sub

Private Sub BuildPages(Width As Int, Height As Int)
	homePage.Initialize
	homePage.AddToParent(pnlPageHost, 0, 0, Width, Height)
	activityPage.Initialize
	activityPage.AddToParent(pnlPageHost, 0, 0, Width, Height)
	settingsPage.Initialize
	settingsPage.AddToParent(pnlPageHost, 0, 0, Width, Height)
End Sub

Private Sub BuildSideMenu(Height As Int)
	sideMenu.Initialize(Me, "sideMenu")
	sideMenu.AutoResize = False
	sideMenu.Dividers = False
	sideMenu.Padding = "p-3"
	sideMenu.BeginUpdate
	sideMenu.AddTitle("Main pages")
	sideMenu.AddIconItem("home", "Home", "dock-home.svg")
	sideMenu.AddIconItem("activity", "Activity", "dock-inbox.svg")
	sideMenu.AddIconItem("settings", "Settings", "dock-settings.svg")
	sideMenu.EndUpdate
	sideMenu.AddToParent(mainDrawer.LeftPanel, 0, 0, mainDrawer.LeftPanel.Width, Height)
End Sub
#End Region

#Region Page Content
Private Sub SelectDestination(PageId As String)
	Select PageId
		Case "home"
			currentPage = "home"
			dock.ActiveIndex = 0
			topNavbar.Title = "Home"
		Case "activity"
			currentPage = "activity"
			dock.ActiveIndex = 1
			topNavbar.Title = "Activity"
		Case "settings"
			currentPage = "settings"
			dock.ActiveIndex = 2
			topNavbar.Title = "Settings"
		Case Else
			Return
	End Select
	sideMenu.ClearActive
	sideMenu.SetItemActive(PageId, True)
	homePage.SetVisible(PageId = "home")
	activityPage.SetVisible(PageId = "activity")
	settingsPage.SetVisible(PageId = "settings")
	B4XPages.SetTitle(Me, topNavbar.Title)
End Sub
#End Region

#Region Events
Private Sub dock_ItemClick(ItemId As String)
	SelectDestination(ItemId)
End Sub

Private Sub sideMenu_ItemClick(Tag As Object, Text As String)
	Select Text
		Case "Home"
			SelectDestination("home")
		Case "Activity"
			SelectDestination("activity")
		Case "Settings"
			SelectDestination("settings")
	End Select
	mainDrawer.Close
End Sub

Private Sub topNavbar_Opened
	mainDrawer.Open
End Sub

Private Sub topNavbar_Closed
	mainDrawer.Close
End Sub

Private Sub mainDrawer_Opened
	If topNavbar.IsInitialized And topNavbar.HamburgerChecked = False Then
		topNavbar.HamburgerChecked = True
	End If
End Sub

Private Sub mainDrawer_Closed
	If topNavbar.IsInitialized And topNavbar.HamburgerChecked = True Then
		topNavbar.HamburgerChecked = False
	End If
End Sub
#End Region

#Region Lifecycle
Private Sub B4XPage_Appear
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

Private Sub B4XPage_Resize(Width As Int, Height As Int)
	If mainDrawer.IsInitialized = False Then Return
	mainDrawer.Resize(Width, Height)
	topNavbar.SetLayoutAnimated(0, 0, 0, Width, NAVBAR_H)
	Dim pageHeight As Int = Max(1dip, Height - NAVBAR_H - DOCK_H)
	pnlPageHost.SetLayoutAnimated(0, 0, NAVBAR_H, Width, pageHeight)
	homePage.Resize(Width, pageHeight)
	activityPage.Resize(Width, pageHeight)
	settingsPage.Resize(Width, pageHeight)
	dock.SetLayoutAnimated(0, 0, Height - DOCK_H, Width, DOCK_H)
End Sub
#End Region
