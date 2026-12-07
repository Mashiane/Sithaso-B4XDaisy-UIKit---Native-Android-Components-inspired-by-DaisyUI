B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.70
@EndOfDesignText@

#IgnoreWarnings:12,9
Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI

	' Page Navigation & Layout
	Private pageScroll As B4XDaisyPageScroll
	Private pnlHost    As B4XView
	Private navbar     As B4XDaisyNavbar

	Private pad        As Int
	Private gap        As Int
	Private maxW       As Int
	Private y          As Int
	Private NAVBAR_H   As Int = 56dip

	Private queueStat  As B4XDaisyStat
	Private queueCount As B4XDaisyStatItem
	Private lstQueue   As B4XDaisyList
	Private lstTracks  As List
	Private lastWidth  As Int = 0
End Sub

Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(vRoot1 As B4XView)
	Root = vRoot1
	Root.RemoveAllViews
	B4XDaisyVariants.SetActiveTheme("dark")
	Root.Color = 0xFF141416

	BuildScroll
	BuildNavbar
	lastWidth = Root.Width
	RenderContent
End Sub

Private Sub B4XPage_Appear
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

Private Sub B4XPage_Resize(iWidth As Int, iHeight As Int)
	If navbar.IsInitialized Then navbar.SetLayoutAnimated(0, 0, 0, iWidth, NAVBAR_H)
	If pageScroll.IsInitialized Then
		pageScroll.Base_Resize(iWidth, iHeight - NAVBAR_H)
		If lastWidth <> iWidth Or pnlHost.NumberOfViews = 0 Then
			lastWidth = iWidth
			RenderContent
		End If
	End If
End Sub

Private Sub BuildScroll
	Dim iScrollTop As Int = NAVBAR_H
	Dim iScrollH   As Int = Root.Height - NAVBAR_H
	pageScroll.Initialize(Me, "pageScroll")
	pageScroll.AddToParent(Root, 0, iScrollTop, Root.Width, iScrollH)
	pageScroll.SendToBack
	pnlHost = pageScroll.Panel
	pnlHost.Color = 0xFF141416
End Sub

Private Sub BuildNavbar
	navbar.Initialize(Me, "navbar")
	navbar.AddToParent(Root, 0, 0, Root.Width, NAVBAR_H)
	navbar.BringToFront
	navbar.Title = "UP NEXT QUEUE"
	navbar.BackgroundColor = 0xFF141416
	navbar.TextColor = 0xFFD9F99D
	navbar.BackVisible = True
	navbar.BackLabel = ""
	navbar.BackSize = "md"
End Sub

Private Sub RenderContent
	If pageScroll.IsInitialized = False Then Return
	pageScroll.Clear

	pad  = pageScroll.PagePadding
	gap  = pageScroll.YGap
	maxW = pageScroll.UsableWidth
	y    = pad

	Try
		queueStat.Initialize(Me, "queueStat")
		queueStat.Orientation = "horizontal"
		queueStat.EqualWidths = True
		queueStat.Rounded = "rounded-box"
		queueStat.AddToParent(pnlHost, pad, y, maxW, 88dip)

		queueCount.Initialize(Me, "")
		queueCount.Title = "PLAYLIST QUEUE"
		queueCount.Value = "18"
		queueCount.Suffix = " tracks"
		queueCount.Description = "Tap any track to play now"
		queueCount.Variant = "neutral"
		queueCount.ValueColor = "accent"
		queueStat.AddItem(queueCount)
		queueStat.Refresh
		y = y + queueStat.GetComputedHeight + gap

		lstTracks.Initialize
		lstTracks.Add(CreateMap("tag": 0, "_height": 68, "track": "Midnight City", "artist": "M83 - 04:03"))
		lstTracks.Add(CreateMap("tag": 1, "_height": 68, "track": "Reunion", "artist": "M83 - 03:55"))
		lstTracks.Add(CreateMap("tag": 2, "_height": 68, "track": "Wait", "artist": "M83 - 05:43"))
		lstTracks.Add(CreateMap("tag": 3, "_height": 68, "track": "Intro", "artist": "M83 & Zola Jesus - 05:22"))
		lstTracks.Add(CreateMap("tag": 4, "_height": 68, "track": "Steve McQueen", "artist": "M83 - 03:48"))

		lstQueue.Initialize(Me, "lstQueue")
		lstQueue.Rounded = "rounded-box"
		lstQueue.Shadow = "sm"
		lstQueue.BackgroundColor = "base-200"
		lstQueue.Padding = 0
		lstQueue.RowPadding = 12
		lstQueue.Divider = True
		lstQueue.AutoHeight = True
		lstQueue.AddToParent(pnlHost, pad, y, maxW, 340dip)
		lstQueue.AddRowDataBatch(lstTracks)
		y = y + lstQueue.GetComputedHeight + gap

	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageQueue.RenderContent: " & LastException.Message)
	End Try

	pageScroll.AutoFit
End Sub

Private Sub lstQueue_CreateRowContent(iIndex As Int)
	Dim vRow As B4XView = lstQueue.GetCurrentRowPanel
	Dim mData As Map = lstQueue.GetCurrentRowData
	If vRow = Null Or vRow.IsInitialized = False Or mData = Null Or mData.IsInitialized = False Then Return

	Dim iW As Int = vRow.Width
	Dim lblName As B4XDaisyText
	lblName.Initialize(Me, "")
	lblName.AddToParent(vRow, 12dip, 10dip, iW - 24dip, 24dip)
	lblName.Text = mData.GetDefault("track", "").As(String).ToUpperCase
	lblName.TextSize = "text-base"
	lblName.FontBold = True
	lblName.TextColor = 0xFFD9F99D
	lblName.SingleLine = True
	lblName.setClickable(False)

	Dim lblMeta As B4XDaisyText
	lblMeta.Initialize(Me, "")
	lblMeta.AddToParent(vRow, 12dip, 36dip, iW - 24dip, 18dip)
	lblMeta.Text = mData.GetDefault("artist", "")
	lblMeta.TextSize = "text-xs"
	lblMeta.TextColor = 0xFFA5B4FC
	lblMeta.SingleLine = True
	lblMeta.setClickable(False)
End Sub

Private Sub lstQueue_ItemClick (iIndex As Int, oTag As Object)
	Try
		If iIndex >= 0 And iIndex < lstTracks.Size Then
			Dim mRow As Map = lstTracks.Get(iIndex)
			Dim mp As B4XMainPage = B4XPages.MainPage
			mp.HomePage.SetActiveTrack(mRow.Get("track"), mRow.Get("artist"))
			mp.ClosePageWithLoader(Me)
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageQueue.lstQueue_ItemClick: " & LastException.Message)
	End Try
End Sub

Private Sub navbar_Back (oTag As Object)
	Dim mp As B4XMainPage = B4XPages.MainPage
	mp.ClosePageWithLoader(Me)
End Sub
