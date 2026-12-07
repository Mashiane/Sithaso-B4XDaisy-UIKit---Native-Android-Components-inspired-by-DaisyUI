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

	' Total Balance Card
	Private cardBalance As B4XDaisyCard
	Private lblBalVal   As B4XDaisyText
	Private lblBalDelta As B4XDaisyText

	' Monthly Spending Donut Card
	Private cardDonut   As B4XDaisyCard
	Private donutChart  As SithasoMPACharts
	Private badgeSlice  As B4XDaisyBadge

	' Savings Goal Progress Card
	Private cardGoal    As B4XDaisyCard
	Private lblGoal     As B4XDaisyText
	Private progGoal    As B4XDaisyProgress

	' Expense Categories List
	Private lstExpenses As B4XDaisyList

	Private lastWidth   As Int = 0
	Private lstCats     As List
	Private sCatNames() As String
	Private dCatAmts()  As Double
End Sub

Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(vRoot1 As B4XView)
	Root = vRoot1
	Root.RemoveAllViews
	B4XDaisyVariants.SetActiveTheme("light")
	Root.Color = 0xFFFDFBF7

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
	pnlHost.Color = 0xFFFDFBF7
End Sub

Private Sub BuildNavbar
	navbar.Initialize(Me, "navbar")
	navbar.AddToParent(Root, 0, 0, Root.Width, NAVBAR_H)
	navbar.BringToFront
	navbar.Title = "FinTrack"
	navbar.BackgroundColor = 0xFFFDFBF7
	navbar.TextColor = 0xFF0F172A
	navbar.Shadow = "xs"
	navbar.BackVisible = False
End Sub

Private Sub RenderContent
	If pageScroll.IsInitialized = False Then Return
	pageScroll.Clear

	pad  = pageScroll.PagePadding
	gap  = pageScroll.YGap
	maxW = pageScroll.UsableWidth
	y    = pad

	sCatNames = Array As String("Housing", "Food & Dining", "Utilities", "Leisure")
	dCatAmts = Array As Double(1480, 890, 540, 510)

	Try
		Dim iBodyW As Int = Max(120dip, maxW - 32dip)

		' === 1. Total Balance Card (Compact, Deep Teal) ===
		cardBalance.Initialize(Me, "cardBalance")
		cardBalance.AddToParent(pnlHost, pad, y, maxW, 0)
		cardBalance.Title = "Total Balance"
		cardBalance.Rounded = "rounded-box"
		cardBalance.Shadow = "sm"
		cardBalance.BackgroundColor = 0xFFFFFFFF
		cardBalance.TextColor = 0xFF0F172A

		lblBalVal.Initialize(Me, "")
		lblBalVal.AddToParent(cardBalance.getBodyContainer, 0, 0, iBodyW, 38dip)
		lblBalVal.Text = "$24,850.40"
		lblBalVal.TextSize = "text-3xl"
		lblBalVal.FontBold = True
		lblBalVal.TextColor = 0xFF0D9488
		lblBalVal.setClickable(False)

		lblBalDelta.Initialize(Me, "")
		lblBalDelta.AddToParent(cardBalance.getBodyContainer, 0, 42dip, iBodyW, 20dip)
		lblBalDelta.Text = "+12.4% vs last month"
		lblBalDelta.TextSize = "text-xs"
		lblBalDelta.FontBold = True
		lblBalDelta.TextColor = 0xFF059669
		lblBalDelta.setClickable(False)

		cardBalance.Refresh
		Dim iBalH As Int = Max(112dip, cardBalance.GetActualHeight)
		cardBalance.Base_Resize(maxW, iBalH)
		y = y + iBalH + gap

		' === 2. Monthly Spending Breakdown Donut Chart (Compact Card) ===
		cardDonut.Initialize(Me, "cardDonut")
		cardDonut.AddToParent(pnlHost, pad, y, maxW, 0)
		cardDonut.Title = "Monthly Spending Breakdown"
		cardDonut.Rounded = "rounded-box"
		cardDonut.Shadow = "sm"
		cardDonut.BackgroundColor = 0xFFFFFFFF
		cardDonut.TextColor = 0xFF0F172A

		donutChart.Initialize("donutChart")
		cardDonut.getBodyContainer.AddView(donutChart, 0, 0, iBodyW, 210dip)
		ConfigureDonutChart

		badgeSlice.Initialize(Me, "badgeSlice")
		badgeSlice.AddToParent(cardDonut.getBodyContainer, 0, 218dip, iBodyW, 28dip)
		badgeSlice.Text = "Tap a slice or category row for details"
		badgeSlice.Variant = "accent"
		badgeSlice.Style = "soft"
		badgeSlice.Size = "sm"
		badgeSlice.Rounded = "rounded-box"
		badgeSlice.Clickable = False

		cardDonut.Refresh
		Dim iDonutH As Int = Max(290dip, cardDonut.GetActualHeight)
		cardDonut.Base_Resize(maxW, iDonutH)
		y = y + iDonutH + gap

		' === 3. Savings Goal Progress Bar ===
		cardGoal.Initialize(Me, "cardGoal")
		cardGoal.AddToParent(pnlHost, pad, y, maxW, 0)
		cardGoal.Title = "Savings Goal - Emergency Fund"
		cardGoal.Rounded = "rounded-box"
		cardGoal.Shadow = "sm"
		cardGoal.BackgroundColor = 0xFFFFFFFF
		cardGoal.TextColor = 0xFF0F172A

		lblGoal.Initialize(Me, "")
		lblGoal.AddToParent(cardGoal.getBodyContainer, 0, 0, iBodyW, 22dip)
		lblGoal.Text = "$14,200 saved of $20,000 goal (71%)"
		lblGoal.TextSize = "text-sm"
		lblGoal.FontBold = True
		lblGoal.TextColor = 0xFF0D9488
		lblGoal.setClickable(False)

		progGoal.Initialize(Me, "progGoal")
		progGoal.AddToParent(cardGoal.getBodyContainer, 0, 28dip, iBodyW, 12dip)
		progGoal.MaxValue = 100
		progGoal.Value = 71
		progGoal.Animated = True
		progGoal.SetValueColor(0xFF0D9488)
		progGoal.SetTrackColor(0xFFE2E8F0)
		#If B4A
		Dim vProg As B4XView = progGoal.View
		For i = 0 To vProg.NumberOfViews - 1
			Dim joChild As JavaObject = vProg.GetView(i)
			joChild.RunMethod("setClickable", Array(False))
		Next
		Dim joProgBase As JavaObject = vProg
		joProgBase.RunMethod("setClickable", Array(False))
		#End If

		cardGoal.Refresh
		Dim iGoalH As Int = Max(96dip, cardGoal.GetActualHeight)
		cardGoal.Base_Resize(maxW, iGoalH)
		y = y + iGoalH + gap

		' === 4. Expense Categories List at Bottom ===
		y = pageScroll.AddSectionTitle("Expense Categories", y, False) + 6dip

		lstCats.Initialize
		lstCats.Add(CreateMap("tag": 0, "_height": 68, "title": "Housing & Rent", "sub": "43% of budget", "amt": "-$1,480.00", "icon": "calendar-days-regular-full.svg", "bg": 0xFFFFE4E6, "fg": 0xFFF43F5E))
		lstCats.Add(CreateMap("tag": 1, "_height": 68, "title": "Food & Dining", "sub": "26% of budget", "amt": "-$890.00", "icon": "heart-solid.svg", "bg": 0xFFCCFBF1, "fg": 0xFF0D9488))
		lstCats.Add(CreateMap("tag": 2, "_height": 68, "title": "Utilities & bills", "sub": "16% of budget", "amt": "-$540.00", "icon": "clock-regular-full.svg", "bg": 0xFFFEF3C7, "fg": 0xFFD97706))
		lstCats.Add(CreateMap("tag": 3, "_height": 68, "title": "Leisure & Travel", "sub": "15% of budget", "amt": "-$510.00", "icon": "palette-solid-full.svg", "bg": 0xFFE0E7FF, "fg": 0xFF4F46E5))

		lstExpenses.Initialize(Me, "lstExpenses")
		lstExpenses.Rounded = "rounded-box"
		lstExpenses.Shadow = "sm"
		lstExpenses.BackgroundColor = "base-100"
		lstExpenses.Padding = 0
		lstExpenses.RowPadding = 12
		lstExpenses.Divider = True
		lstExpenses.AutoHeight = True
		lstExpenses.AddToParent(pnlHost, pad, y, maxW, 272dip)
		lstExpenses.AddRowDataBatch(lstCats)
		y = y + lstExpenses.GetComputedHeight + gap

	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageFinanceDashboard.RenderContent: " & LastException.Message)
	End Try

	pageScroll.AutoFit
End Sub

Private Sub ConfigureDonutChart
	donutChart.ResetProperties
	donutChart.BeginUpdate
	donutChart.ApplyNightfallTheme
	donutChart.BackgroundColor = 0xFFFFFFFF
	donutChart.ChartType = donutChart.CHART_PIE
	donutChart.IsDonut = True
	donutChart.HoleRadius = 60
	donutChart.TransparentCircleRadius = 64
	donutChart.SliceSpace = 3
	donutChart.SliceCornerRadius = 6
	donutChart.PadAngle = 2
	donutChart.CenterText = "$3,420"
	donutChart.CenterSubtext = "March Spend"
	donutChart.UsePercentValues = True
	donutChart.DrawEntryLabels = False
	donutChart.ShowTitle = False
	donutChart.LegendEnabled = donutChart.LEGEND_BOTTOM
	donutChart.LegendTextColor = 0xFF334155
	donutChart.AllowZoom = False
	donutChart.DragEnabled = False

	Dim iSpendDs As Int = donutChart.AddDataSet("Monthly Spending", 0xFFF43F5E)
	donutChart.SetDataSetColors(iSpendDs, Array As Int(0xFFF43F5E, 0xFF0D9488, 0xFFF59E0B, 0xFF6366F1))
	donutChart.AddLabels(sCatNames)
	donutChart.AddValues(iSpendDs, dCatAmts)
	donutChart.EndUpdate
End Sub

Private Sub donutChart_ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float)
	UpdateSelectedCategory(EntryIndex)
End Sub

Private Sub lstExpenses_CreateRowContent(iIndex As Int)
	Dim vRow As B4XView = lstExpenses.GetCurrentRowPanel
	Dim mData As Map = lstExpenses.GetCurrentRowData
	If vRow = Null Or vRow.IsInitialized = False Or mData = Null Or mData.IsInitialized = False Then Return

	Dim iW As Int = vRow.Width
	Dim iH As Int = vRow.Height

	Dim btnIcon As B4XDaisyIconButton
	btnIcon.Initialize(Me, "")
	btnIcon.setShape("square")
	btnIcon.setSize("md")
	btnIcon.setStyle("soft")
	btnIcon.setIconAsset(mData.GetDefault("icon", "heart-solid.svg"))
	btnIcon.setIconColor(mData.GetDefault("fg", 0xFF0D9488))
	btnIcon.setBackgroundColor(mData.GetDefault("bg", 0xFFCCFBF1))
	btnIcon.AddToParent(vRow, 8dip, (iH - 40dip) / 2, 40dip, 40dip)
	btnIcon.setClickable(False)

	Dim lblTitle As B4XDaisyText
	lblTitle.Initialize(Me, "")
	lblTitle.AddToParent(vRow, 58dip, 10dip, iW - 164dip, 22dip)
	lblTitle.Text = mData.GetDefault("title", "")
	lblTitle.TextSize = "text-sm"
	lblTitle.FontBold = True
	lblTitle.TextColor = 0xFF0F172A
	lblTitle.SingleLine = True
	lblTitle.setClickable(False)

	Dim lblSub As B4XDaisyText
	lblSub.Initialize(Me, "")
	lblSub.AddToParent(vRow, 58dip, 34dip, iW - 164dip, 18dip)
	lblSub.Text = mData.GetDefault("sub", "")
	lblSub.TextSize = "text-xs"
	lblSub.TextColor = 0xFF64748B
	lblSub.SingleLine = True
	lblSub.setClickable(False)

	Dim lblAmt As B4XDaisyText
	lblAmt.Initialize(Me, "")
	lblAmt.AddToParent(vRow, iW - 104dip, 20dip, 96dip, 24dip)
	lblAmt.Text = mData.GetDefault("amt", "")
	lblAmt.TextSize = "text-sm"
	lblAmt.FontBold = True
	lblAmt.HAlign = "RIGHT"
	lblAmt.TextColor = mData.GetDefault("fg", 0xFFF43F5E)
	lblAmt.SingleLine = True
	lblAmt.setClickable(False)
End Sub

Private Sub lstExpenses_ItemClick (iIndex As Int, oTag As Object)
	UpdateSelectedCategory(iIndex)
End Sub

Private Sub UpdateSelectedCategory(iCatIndex As Int)
	Try
		If badgeSlice.IsInitialized = False Then Return
		If iCatIndex < 0 Or iCatIndex >= sCatNames.Length Then Return
		Dim sName As String = sCatNames(iCatIndex)
		Dim dAmt As Double = dCatAmts(iCatIndex)
		Dim iPct As Int = Round((dAmt / 3420) * 100)
		badgeSlice.Text = $"${sName}: $${NumberFormat2(dAmt, 1, 0, 0, True)} (${iPct}% of spend)"$
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageFinanceDashboard.UpdateSelectedCategory: " & LastException.Message)
	End Try
End Sub
