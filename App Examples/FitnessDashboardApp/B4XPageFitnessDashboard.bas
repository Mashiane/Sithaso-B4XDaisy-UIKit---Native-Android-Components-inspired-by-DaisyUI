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
	Private badgePeriod As B4XDaisyBadge

	Private pad        As Int
	Private gap        As Int
	Private maxW       As Int
	Private y          As Int
	Private NAVBAR_H   As Int = 56dip

	' Weekly Activity Summary (Compact)
	Private activityStat  As B4XDaisyStat
	Private distItem      As B4XDaisyStatItem
	Private minsItem      As B4XDaisyStatItem
	Private sessionsItem  As B4XDaisyStatItem

	' Calories Burned Circular Ring Card
	Private cardCalories  As B4XDaisyCard
	Private ringChart     As SithasoMPACharts

	' Workout Streak Counter
	Private alertStreak   As B4XDaisyAlert

	' Weekly Workout Bar Chart
	Private cardWeekly    As B4XDaisyCard
	Private barChart      As SithasoMPACharts
	Private lblBarXTitle  As B4XDaisyText
	Private badgeDay      As B4XDaisyBadge
	Private btnLogWorkout As B4XDaisyButton

	Private lastWidth     As Int = 0
	Private sDays()       As String
	Private dMins()       As Double
	Private sFocus()      As String
	Private dTotalKm      As Double = 34.8
	Private iTotalMin     As Int = 410
	Private iWorkouts     As Int = 7
	Private iCalBurned    As Int = 1840
	Private iCalPct       As Int = 84
	Private iGoalPct      As Int = 76
	Private iHighlightDay As Int = 5
	Private bWorkoutLogged As Boolean = False
End Sub

Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(vRoot1 As B4XView)
	Root = vRoot1
	Root.RemoveAllViews
	B4XDaisyVariants.SetActiveTheme("light")
	Root.Color = 0xFFFAF8F5

	BuildScroll
	BuildNavbar
	lastWidth = Root.Width
	RenderContent
End Sub

Private Sub B4XPage_Appear
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

Private Sub B4XPage_Resize(iWidth As Int, iHeight As Int)
	If navbar.IsInitialized Then navbar.Base_Resize(iWidth, NAVBAR_H)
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
	pageScroll.PagePadding = 16dip
	pageScroll.YGap = 16dip
	pageScroll.SendToBack
	pnlHost = pageScroll.Panel
	pnlHost.Color = 0xFFFAF8F5
End Sub

Private Sub BuildNavbar
	navbar.Initialize(Me, "navbar")
	navbar.AddToParent(Root, 0, 0, Root.Width, NAVBAR_H)
	navbar.BringToFront
	navbar.Title = "ActivePulse"
	navbar.BackgroundColor = 0xFFFAF8F5
	navbar.TextColor = 0xFF0F172A
	navbar.Shadow = "xs"
	navbar.BackVisible = False

	badgePeriod.Initialize(Me, "")
	badgePeriod.AddToParent(navbar.GetEndPanel, 0, 14dip, 122dip, 28dip)
	badgePeriod.Text = "Wed, 7 Jan 2026"
	badgePeriod.Variant = "neutral"
	badgePeriod.Style = "soft"
	badgePeriod.Size = "sm"
	badgePeriod.Rounded = "rounded-full"
	badgePeriod.Clickable = False
	navbar.Base_Resize(Root.Width, NAVBAR_H)
End Sub

Private Sub RenderContent
	If pageScroll.IsInitialized = False Then Return
	pageScroll.Clear

	pad  = pageScroll.PagePadding
	gap  = pageScroll.YGap
	maxW = pageScroll.UsableWidth
	y    = pad

	If dMins.Length = 0 Then
		sDays = Array As String("Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun")
		dMins = Array As Double(45, 62, 30, 75, 50, 88, 60)
		sFocus = Array As String("Tempo Run", "Upper Strength", "Mobility Flow", "Intervals 5K", "Core & Cycle", "HIIT Peak Session", "Long Recovery Walk")
	End If

	Try
		' === 1. Weekly Activity Summary (Compact) ===
		activityStat.Initialize(Me, "activityStat")
		activityStat.Orientation = "horizontal"
		activityStat.EqualWidths = True
		activityStat.Rounded = "rounded-box"
		activityStat.Shadow = "sm"
		activityStat.AddToParent(pnlHost, pad, y, maxW, 92dip)

		distItem.Initialize(Me, "")
		distItem.Title = "Distance (km)"
		distItem.Value = NumberFormat2(dTotalKm, 1, 1, 1, False)
		distItem.DecimalPlaces = 1
		distItem.Description = "1 - 7 Jan 2026"
		distItem.ValueColor = "primary"
		distItem.CenterItems = True
		distItem.Padding = "px-2 py-3"
		activityStat.AddItem(distItem)

		minsItem.Initialize(Me, "")
		minsItem.Title = "Active Min"
		minsItem.Value = NumberFormat2(iTotalMin, 1, 0, 0, False)
		minsItem.Suffix = "m"
		minsItem.Description = "+14% vs avg"
		minsItem.ValueColor = "info"
		minsItem.CenterItems = True
		minsItem.Padding = "px-2 py-3"
		activityStat.AddItem(minsItem)

		sessionsItem.Initialize(Me, "")
		sessionsItem.Title = "Workouts"
		sessionsItem.Value = NumberFormat2(iWorkouts, 1, 0, 0, False)
		sessionsItem.Description = "Target met"
		sessionsItem.ValueColor = "success"
		sessionsItem.CenterItems = True
		sessionsItem.Padding = "px-2 py-3"
		activityStat.AddItem(sessionsItem)

		activityStat.Refresh
		y = y + activityStat.GetComputedHeight + gap

		' === 2. Calories Burned Circular Ring Tracker (Compact Card) ===
		cardCalories.Initialize(Me, "cardCalories")
		cardCalories.AddToParent(pnlHost, pad, y, maxW, 0)
		cardCalories.Title = "Calories Burned Today"
		cardCalories.Rounded = "rounded-box"
		cardCalories.Shadow = "sm"
		cardCalories.BackgroundColor = 0xFFFFFFFF
		cardCalories.TextColor = 0xFF0F172A

		Dim iBodyW As Int = Max(120dip, maxW - 32dip)
		ringChart.Initialize("ringChart")
		cardCalories.getBodyContainer.AddView(ringChart, 0, 0, iBodyW, 210dip)
		ConfigureCaloriesRing

		cardCalories.Refresh
		Dim iCalH As Int = Max(274dip, cardCalories.GetActualHeight)
		cardCalories.Base_Resize(maxW, iCalH)
		y = y + iCalH + gap

		' === 3. Workout Streak Counter Below Calories Card ===
		alertStreak.Initialize(Me, "alertStreak")
		alertStreak.AddToParent(pnlHost, pad, y, maxW, 0)
		alertStreak.Variant = "warning"
		alertStreak.Style = "soft"
		alertStreak.Rounded = "rounded-box"
		alertStreak.Shadow = "sm"
		alertStreak.AutoHeight = True
		alertStreak.IconAsset = "heart-solid.svg"
		alertStreak.Title = "14-Day Workout Streak Active"
		alertStreak.Text = ""
		alertStreak.Description = "2 days left to unlock your monthly consistency badge (as of 7 Jan 2026). Keep your daily training pace steady!"
		y = y + alertStreak.GetComputedHeight + gap

		' === 4. Weekly Workout Bar Chart at Bottom ===
		cardWeekly.Initialize(Me, "cardWeekly")
		cardWeekly.AddToParent(pnlHost, pad, y, maxW, 0)
		cardWeekly.Title = "Weekly Workout Distribution"
		cardWeekly.Rounded = "rounded-box"
		cardWeekly.Shadow = "sm"
		cardWeekly.BackgroundColor = 0xFFFFFFFF
		cardWeekly.TextColor = 0xFF0F172A

		barChart.Initialize("barChart")
		cardWeekly.getBodyContainer.AddView(barChart, 0, 0, iBodyW, 252dip)
		ConfigureWeeklyBarChart

		lblBarXTitle.Initialize(Me, "")
		lblBarXTitle.AddToParent(cardWeekly.getBodyContainer, 24dip, 254dip, Max(100dip, iBodyW - 24dip), 18dip)
		lblBarXTitle.Text = "Day of Week"
		lblBarXTitle.TextSize = "text-xs"
		lblBarXTitle.HAlign = "CENTER"
		lblBarXTitle.TextColor = 0xFF475569
		lblBarXTitle.Clickable = False

		badgeDay.Initialize(Me, "badgeDay")
		badgeDay.AddToParent(cardWeekly.getBodyContainer, 0, 279dip, iBodyW, 28dip)
		badgeDay.setWidth("full")
		badgeDay.TextCentered = True
		badgeDay.Text = "Tap any day column to inspect session details"
		badgeDay.Variant = "info"
		badgeDay.Style = "soft"
		badgeDay.Size = "sm"
		badgeDay.Rounded = "rounded-box"
		badgeDay.Clickable = False

		cardWeekly.Refresh
		Dim iBarH As Int = Max(355dip, cardWeekly.GetActualHeight)
		cardWeekly.Base_Resize(maxW, iBarH)
		y = y + iBarH + gap

		' === 5. Primary Thumb-Zone CTA ===
		btnLogWorkout.Initialize(Me, "btnLogWorkout")
		btnLogWorkout.AddToParent(pnlHost, pad, y, maxW, 48dip)
		btnLogWorkout.Text = "+ Log 25m Workout"
		btnLogWorkout.Variant = "primary"
		btnLogWorkout.Rounded = "rounded-box"
		btnLogWorkout.Shadow = "sm"
		btnLogWorkout.Block = True
		btnLogWorkout.BackgroundColor = 0xFFFF6B6B
		btnLogWorkout.BorderColor = 0xFFFF6B6B
		btnLogWorkout.TextColor = 0xFFFFFFFF
		y = y + 48dip + gap

	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageFitnessDashboard.RenderContent: " & LastException.Message)
	End Try

	pageScroll.AutoFit
End Sub

Private Sub ConfigureCaloriesRing
	ringChart.ResetProperties
	ringChart.BeginUpdate
	ringChart.ApplyNightfallTheme
	ringChart.BackgroundColor = 0xFFFFFFFF
	ringChart.ChartType = ringChart.CHART_RADIAL
	ringChart.RingWidth = 11
	ringChart.RingGap = 5
	ringChart.HoleRadius = 66
	ringChart.SelectionShift = 0
	ringChart.RingGradient = False
	ringChart.RingLineCap = ringChart.RING_CAP_ROUND
	ringChart.DrawCenterText = True
	ringChart.CenterText = $"${iCalPct}%"$
	ringChart.CenterSubtext = $"${NumberFormat2(iCalBurned, 1, 0, 0, True)} kcal"$
	ringChart.ShowTitle = False
	ringChart.ShowSubtitle = True
	ringChart.Subtitle = "Wed, 7 January 2026"
	ringChart.SubtitleColor = 0xFF64748B
	ringChart.SubtitleSize = 12
	ringChart.SubtitleGravity = ringChart.TITLE_ALIGN_LEFT
	ringChart.HeaderPaddingHorizontal = 0
	ringChart.HeaderPaddingTop = 0
	ringChart.HeaderPaddingBottom = 0
	ringChart.MinOffset = 0
	ringChart.ExtraTopOffset = 0
	ringChart.ExtraBottomOffset = 6
	ringChart.LegendEnabled = ringChart.LEGEND_SHOW
	ringChart.LegendDrawInside = True
	ringChart.LegendPosition = ringChart.LEGEND_BOTTOM
	ringChart.LegendOrientation = ringChart.LEGEND_ORIENT_HORIZONTAL
	ringChart.LegendForm = ringChart.LEGEND_FORM_CIRCLE
	ringChart.LegendFontSize = 11
	ringChart.LegendFormSize = 9
	ringChart.LegendYEntrySpace = 0
	ringChart.LegendTextColor = 0xFF334155
	ringChart.TouchEnabled = False

	Dim iCalDs As Int = ringChart.AddDataSet($"Calories (${iCalPct}%)"$, 0xFFFF6B6B)
	ringChart.AddValues(iCalDs, Array As Double(iCalPct))

	Dim iMoveDs As Int = ringChart.AddDataSet($"Active Goal (${iGoalPct}%)"$, 0xFF0066FF)
	ringChart.AddValues(iMoveDs, Array As Double(iGoalPct))

	ringChart.AddLabels(Array As String("Calories", "Active Goal"))
	ringChart.EndUpdate
End Sub

Private Sub ConfigureWeeklyBarChart
	barChart.ResetProperties
	barChart.BeginUpdate
	barChart.ApplyNightfallTheme
	barChart.BackgroundColor = 0xFFFFFFFF
	barChart.ChartType = barChart.CHART_COLUMN
	barChart.XAxisPosition = barChart.XAXIS_BOTTOM
	barChart.FitBars = True
	barChart.BarCornerRadius = 8
	barChart.BarCornerStyle = barChart.BAR_CORNER_TIP
	barChart.BarWidth = 0.62
	barChart.AxisMinimum = 0
	barChart.AxisMaximum = Max(110, dMins(2) + 20)
	barChart.AxisSuffix = "m"
	barChart.XTitle = ""
	barChart.YTitle = "Duration (min)"
	barChart.YTitlePosition = barChart.YTITLE_LEFT
	barChart.YTitleSize = 11
	barChart.YTitleColor = 0xFF475569
	barChart.ExtraTopOffset = 18
	barChart.ExtraBottomOffset = 2
	barChart.ExtraLeftOffset = 6
	barChart.DrawXGrid = False
	barChart.DrawValues = True
	barChart.ValueFontSize = 10
	barChart.ValueTextColor = 0xFF334155
	barChart.DrawMarkers = True
	barChart.PillMarkerEnabled = True
	barChart.HighlightIndex = iHighlightDay
	barChart.ShowTitle = False
	barChart.ShowSubtitle = True
	barChart.Subtitle = "1 - 7 January 2026"
	barChart.SubtitleColor = 0xFF64748B
	barChart.SubtitleSize = 12
	barChart.SubtitleGravity = barChart.TITLE_ALIGN_LEFT
	barChart.HeaderPaddingHorizontal = 0
	barChart.HeaderPaddingTop = 0
	barChart.HeaderPaddingBottom = 6
	barChart.LegendEnabled = barChart.LEGEND_HIDE
	barChart.AllowZoom = False
	barChart.DragEnabled = False

	Dim iWedColor As Int = IIf(bWorkoutLogged, 0xFFFF6B6B, 0xFF0066FF)
	Dim iWeekDs As Int = barChart.AddDataSet("Minutes", 0xFF0066FF)
	barChart.SetDataSetColors(iWeekDs, Array As Int(0xFF0066FF, 0xFF0066FF, iWedColor, 0xFF0066FF, 0xFF0066FF, 0xFFFF6B6B, 0xFF0066FF))
	barChart.AddValues(iWeekDs, dMins)
	barChart.AddLabels(sDays)
	barChart.EndUpdate
End Sub

Private Sub btnLogWorkout_Click (oTag As Object)
	Try
		Dim sf As Object = B4XPages.MainPage.ShowSwalConfirm("Log Quick Workout?", "Add a 25 min Tempo Run (+220 kcal, +3.2 km) to today's Wed session?", "Log Workout", "Cancel")
		Wait For (sf) Complete (res As B4XDaisySweetAlertResult)
		If res.IsConfirmed Then
			bWorkoutLogged = True
			dTotalKm = dTotalKm + 3.2
			iTotalMin = iTotalMin + 25
			iWorkouts = iWorkouts + 1
			iCalBurned = iCalBurned + 220
			iCalPct = Min(100, Round(iCalBurned * 100 / 2200))
			iGoalPct = Min(100, iGoalPct + 8)
			dMins(2) = dMins(2) + 25
			sFocus(2) = "Mobility + Tempo Run"
			iHighlightDay = 2

			distItem.Value = NumberFormat2(dTotalKm, 1, 1, 1, False)
			distItem.Refresh
			minsItem.Value = NumberFormat2(iTotalMin, 1, 0, 0, False)
			minsItem.Refresh
			sessionsItem.Value = NumberFormat2(iWorkouts, 1, 0, 0, False)
			sessionsItem.Refresh
			activityStat.Refresh

			ConfigureCaloriesRing
			ConfigureWeeklyBarChart
			If badgeDay.IsInitialized Then
				badgeDay.Text = $"Wed: ${NumberFormat2(dMins(2), 1, 0, 0, False)} min - ${sFocus(2)}"$
			End If
			B4XPages.MainPage.ShowToastAlert("Workout Logged", "+25 min & +220 kcal added to Today", "success", 2500, "top-right")
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageFitnessDashboard.btnLogWorkout_Click: " & LastException.Message)
	End Try
End Sub

Private Sub barChart_ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float)
	Try
		If badgeDay.IsInitialized = False Then Return
		If EntryIndex < 0 Or EntryIndex >= sDays.Length Then Return
		badgeDay.Text = $"${sDays(EntryIndex)}: ${NumberFormat2(Value, 1, 0, 0, False)} min - ${sFocus(EntryIndex)}"$
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageFitnessDashboard.barChart_ValueSelected: " & LastException.Message)
	End Try
End Sub
