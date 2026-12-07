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

	' Sleep Quality Ring Card + Aurora
	Private auraScore     As B4XDaisyAura
	Private cardScore     As B4XDaisyCard
	Private radialChart   As SithasoMPACharts
	Private lblRingPct    As B4XDaisyText
	Private lblRingSub    As B4XDaisyText

	' Sleep Stages Breakdown
	Private stagesStat    As B4XDaisyStat
	Private deepItem      As B4XDaisyStatItem
	Private lightItem     As B4XDaisyStatItem
	Private remItem       As B4XDaisyStatItem

	' Sleep Stages Wave Chart (Deep, Light, REM)
	Private cardWave      As B4XDaisyCard
	Private waveChart     As SithasoMPACharts
	Private badgeReadout  As B4XDaisyBadge

	' Smart Alarm Widget & CTA
	Private alarmWidget   As B4XDaisyAlert
	Private smartAlarmBtn As B4XDaisyButton

	Private lastWidth     As Int = 0
	Private sNightHours() As String
End Sub

Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(vRoot1 As B4XView)
	Root = vRoot1
	Root.RemoveAllViews
	B4XDaisyVariants.SetActiveTheme("dark")
	Root.Color = 0xFF0F172A

	BuildScroll
	BuildNavbar
	lastWidth = Root.Width
	RenderContent
End Sub

Private Sub B4XPage_Appear
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
	If auraScore.IsInitialized Then auraScore.StartRotation
End Sub

Private Sub B4XPage_Disappear
	If auraScore.IsInitialized Then auraScore.StopRotation
End Sub

Private Sub B4XPage_Background
	If auraScore.IsInitialized Then auraScore.StopRotation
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
	pnlHost.Color = 0xFF13112E
End Sub

Private Sub BuildNavbar
	navbar.Initialize(Me, "navbar")
	navbar.AddToParent(Root, 0, 0, Root.Width, NAVBAR_H)
	navbar.BringToFront
	navbar.Title = "Sleep Sanctuary"
	navbar.BackgroundColor = 0xFF1E1B4B
	navbar.TextColor = 0xFFF1F5F9
	navbar.BackVisible = False
End Sub

Private Sub RenderContent
	If pageScroll.IsInitialized = False Then Return
	If auraScore.IsInitialized Then auraScore.StopRotation
	pageScroll.Clear

	pad  = pageScroll.PagePadding
	gap  = pageScroll.YGap
	maxW = pageScroll.UsableWidth
	y    = pad
	sNightHours = Array As String("22:30", "23:30", "00:30", "01:30", "02:30", "03:30", "04:30", "05:30", "06:15")

	Try
		' === Section 1: Glowing Sleep Quality Ring ===
		cardScore.Initialize(Me, "cardScore")
		cardScore.AddToParent(pnlHost, pad, y, maxW, 0)
		cardScore.Title = "Sleep Quality Score"
		cardScore.Rounded = "rounded-box"
		cardScore.Shadow = "lg"
		cardScore.BackgroundColor = 0xFF1E1B4B
		cardScore.TextColor = 0xFFF1F5F9

		Dim iBodyW As Int = Max(120dip, maxW - 32dip)
		radialChart.Initialize("radialChart")
		cardScore.getBodyContainer.AddView(radialChart, 0, 0, iBodyW, 185dip)
		ConfigureQualityRing

		lblRingPct.Initialize(Me, "")
		lblRingPct.AddToParent(cardScore.getBodyContainer, 0, 68dip, iBodyW, 34dip)
		lblRingPct.Text = "87%"
		lblRingPct.TextSize = "text-3xl"
		lblRingPct.FontBold = True
		lblRingPct.HAlign = "CENTER"
		lblRingPct.TextColor = 0xFFF8FAFC
		lblRingPct.setClickable(False)

		lblRingSub.Initialize(Me, "")
		lblRingSub.AddToParent(cardScore.getBodyContainer, 0, 102dip, iBodyW, 20dip)
		lblRingSub.Text = "7h 45m Rest"
		lblRingSub.TextSize = "text-xs"
		lblRingSub.HAlign = "CENTER"
		lblRingSub.TextColor = 0xFFC084FC
		lblRingSub.setClickable(False)

		cardScore.Refresh
		Dim iScoreW As Int = cardScore.getContainer.Width
		Dim iScoreH As Int = Max(230dip, cardScore.GetActualHeight)
		cardScore.Base_Resize(iScoreW, iScoreH)

		auraScore.Initialize(Me, "auraScore")
		auraScore.setStyle("holo")
		auraScore.setSize("sm")
		auraScore.setRounded("rounded-box")
		auraScore.setDuration(4000)
		auraScore.AddToParent(pnlHost, pad, y, iScoreW, iScoreH)
		auraScore.Wrap(cardScore.getContainer)
		auraScore.StartRotation

		y = y + iScoreH + gap

		' === Section 2: Sleep Stages Breakdown ===
		stagesStat.Initialize(Me, "stagesStat")
		stagesStat.Orientation = "horizontal"
		stagesStat.EqualWidths = True
		stagesStat.Rounded = "rounded-box"
		stagesStat.Shadow = "sm"
		stagesStat.AddToParent(pnlHost, pad, y, maxW, 96dip)

		deepItem.Initialize(Me, "")
		deepItem.Title = "Deep"
		deepItem.Value = "23"
		deepItem.Suffix = "%"
		deepItem.Description = "1h 48m"
		deepItem.Variant = "success"
		deepItem.Padding = "px-2 py-3"
		stagesStat.AddItem(deepItem)

		lightItem.Initialize(Me, "")
		lightItem.Title = "Light"
		lightItem.Value = "52"
		lightItem.Suffix = "%"
		lightItem.Description = "4h 02m"
		lightItem.Variant = "info"
		lightItem.Padding = "px-2 py-3"
		stagesStat.AddItem(lightItem)

		remItem.Initialize(Me, "")
		remItem.Title = "REM"
		remItem.Value = "25"
		remItem.Suffix = "%"
		remItem.Description = "1h 55m"
		remItem.Variant = "secondary"
		remItem.Padding = "px-2 py-3"
		stagesStat.AddItem(remItem)

		stagesStat.Refresh
		y = y + stagesStat.GetComputedHeight + gap

		' === Section 3: Sleep Stages Wave Chart (Deep, Light, REM) ===
		cardWave.Initialize(Me, "cardWave")
		cardWave.AddToParent(pnlHost, pad, y, maxW, 0)
		cardWave.Title = "Sleep Stages Wave"
		cardWave.Rounded = "rounded-box"
		cardWave.Shadow = "md"
		cardWave.BackgroundColor = 0xFF1E1B4B
		cardWave.TextColor = 0xFFF1F5F9

		waveChart.Initialize("waveChart")
		cardWave.getBodyContainer.AddView(waveChart, 0, 0, iBodyW, 235dip)
		ConfigureWaveChart

		badgeReadout.Initialize(Me, "badgeReadout")
		badgeReadout.AddToParent(cardWave.getBodyContainer, 0, 243dip, iBodyW, 30dip)
		badgeReadout.Text = "Tap any wave point to inspect night stage"
		badgeReadout.Variant = "secondary"
		badgeReadout.Style = "soft"
		badgeReadout.Size = "sm"
		badgeReadout.Rounded = "rounded-box"
		badgeReadout.Clickable = False

		cardWave.Refresh
		Dim iWaveH As Int = Max(315dip, cardWave.GetActualHeight)
		cardWave.Base_Resize(maxW, iWaveH)
		y = y + iWaveH + gap

		' === Section 4: Smart Alarm Widget + Primary CTA ===
		alarmWidget.Initialize(Me, "alarmWidget")
		alarmWidget.AddToParent(pnlHost, pad, y, maxW, 82dip)
		alarmWidget.Variant = "warning"
		alarmWidget.Style = "soft"
		alarmWidget.Rounded = "rounded-box"
		alarmWidget.IconAsset = "clock-regular-full.svg"
		alarmWidget.Title = "Smart Alarm: 06:30 AM"
		alarmWidget.Text = ""
		alarmWidget.Description = "Light-phase window 06:15 - 06:45 AM"
		y = y + alarmWidget.GetComputedHeight + gap

		smartAlarmBtn.Initialize(Me, "smartAlarmBtn")
		smartAlarmBtn.Text = "Configure Smart Alarm"
		smartAlarmBtn.Variant = "primary"
		smartAlarmBtn.Rounded = "rounded-box"
		smartAlarmBtn.Size = "lg"
		smartAlarmBtn.AddToParent(pnlHost, pad, y, maxW, 48dip)
		y = y + smartAlarmBtn.GetComputedHeight + gap

	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageSleepDashboard.RenderContent: " & LastException.Message)
	End Try

	pageScroll.AutoFit
End Sub

Private Sub ConfigureQualityRing
	radialChart.ResetProperties
	radialChart.BeginUpdate
	radialChart.ApplyNightfallDarkTheme
	radialChart.ChartType = radialChart.CHART_RADIAL
	radialChart.BackgroundColor = 0xFF1E1B4B
	radialChart.RingWidth = 18
	radialChart.RingGap = 10
	radialChart.RingGradient = True
	radialChart.RingLineCap = radialChart.RING_CAP_ROUND
	radialChart.DrawCenterText = False
	radialChart.ShowTitle = False
	radialChart.LegendEnabled = radialChart.LEGEND_HIDE
	radialChart.TouchEnabled = False

	Dim iQualityDs As Int = radialChart.AddDataSet("Sleep Quality", 0xFFC084FC)
	radialChart.AddLabels(Array As String("Sleep Quality"))
	radialChart.AddValues(iQualityDs, Array As Double(87))
	radialChart.EndUpdate
End Sub

Private Sub ConfigureWaveChart
	waveChart.ResetProperties
	waveChart.BeginUpdate
	waveChart.ApplyNightfallDarkTheme
	waveChart.ChartType = waveChart.CHART_LINE
	waveChart.BackgroundColor = 0xFF1E1B4B
	waveChart.LineMode = 2
	waveChart.CubicIntensity = 0.24
	waveChart.LineWidth = 2.5
	waveChart.DrawFilledEnabled = True
	waveChart.FillGradient = True
	waveChart.FillAlpha = 90
	waveChart.DrawCirclesEnabled = False
	waveChart.DrawValues = False
	waveChart.DrawXGrid = False
	waveChart.GridColor = 0x26C084FC
	waveChart.XAxisPosition = waveChart.XAXIS_BOTTOM
	waveChart.AxisMinimum = 0
	waveChart.AxisMaximum = 100
	waveChart.AxisSuffix = "%"
	waveChart.ShowTitle = False
	waveChart.LegendEnabled = waveChart.LEGEND_BOTTOM
	waveChart.LegendTextColor = 0xFFE2E8F0
	waveChart.AllowZoom = False
	waveChart.DragEnabled = False

	Dim iDeepDs As Int = waveChart.AddDataSet("Deep", 0xFF6EE7B7)
	waveChart.AddValues(iDeepDs, Array As Double(15, 78, 92, 65, 42, 70, 38, 18, 8))

	Dim iLightDs As Int = waveChart.AddDataSet("Light", 0xFF93C5FD)
	waveChart.AddValues(iLightDs, Array As Double(68, 35, 22, 48, 64, 42, 74, 62, 54))

	Dim iRemDs As Int = waveChart.AddDataSet("REM", 0xFFC084FC)
	waveChart.AddValues(iRemDs, Array As Double(12, 18, 34, 40, 62, 52, 78, 85, 68))

	waveChart.AddLabels(sNightHours)
	waveChart.EndUpdate
End Sub

Private Sub waveChart_ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float)
	Try
		If badgeReadout.IsInitialized = False Then Return
		Dim sStages() As String = Array As String("Deep", "Light", "REM")
		Dim sStageName As String = "Stage"
		If SeriesIndex >= 0 And SeriesIndex < sStages.Length Then
			sStageName = sStages(SeriesIndex)
		End If
		Dim sHour As String = ""
		If EntryIndex >= 0 And EntryIndex < sNightHours.Length Then
			sHour = sNightHours(EntryIndex)
		End If
		badgeReadout.Text = $"${sHour} - ${sStageName}: ${NumberFormat2(Value, 1, 0, 0, False)}% depth"$
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageSleepDashboard.waveChart_ValueSelected: " & LastException.Message)
	End Try
End Sub

Private Sub alarmWidget_Click (oTag As Object)
	Dim mp As B4XMainPage = B4XPages.MainPage
	mp.ShowPageWithLoader("smart_alarm")
End Sub

Private Sub smartAlarmBtn_Click (oTag As Object)
	Dim mp As B4XMainPage = B4XPages.MainPage
	mp.ShowPageWithLoader("smart_alarm")
End Sub
