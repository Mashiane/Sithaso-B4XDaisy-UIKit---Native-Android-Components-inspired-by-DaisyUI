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

	' Now Playing Hero Card
	Private cardArt       As B4XDaisyCard
	Private badgeQueue    As B4XDaisyBadge
	Private lblTrack      As B4XDaisyText
	Private lblArtist     As B4XDaisyText

	' Waveform Visualizer Chart
	Private cardWave      As B4XDaisyCard
	Private waveBarsChart As SithasoMPACharts

	' Playback Progress + Transport + Chunky Volume
	Private rangeSeek     As B4XDaisyRange
	Private btnPrev       As B4XDaisyButton
	Private btnPlay       As B4XDaisyButton
	Private btnNext       As B4XDaisyButton
	Private btnQueue      As B4XDaisyButton
	Private rangeVol      As B4XDaisyRange

	' Play Streak Tracker Chart
	Private cardStreak    As B4XDaisyCard
	Private streakChart   As SithasoMPACharts
	Private badgeStreak   As B4XDaisyBadge

	Private tmrPulse      As Timer
	Private bPlaying      As Boolean = False
	Private bWaveReady    As Boolean = False
	Private iTickStep     As Int = 0
	Private sCurrentTrack As String = "MIDNIGHT CITY"
	Private sCurrentArtist As String = "M83 - HURRY UP, WE'RE DREAMING"
	Private lastWidth     As Int = 0
End Sub

Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(vRoot1 As B4XView)
	Root = vRoot1
	Root.RemoveAllViews
	B4XDaisyVariants.SetActiveTheme("dark")
	Root.Color = 0xFF141416

	tmrPulse.Initialize("tmrPulse", 220)
	BuildScroll
	BuildNavbar
	lastWidth = Root.Width
	RenderContent
End Sub

Private Sub B4XPage_Appear
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

Private Sub B4XPage_Disappear
	If tmrPulse.IsInitialized Then tmrPulse.Enabled = False
	bPlaying = False
End Sub

Private Sub B4XPage_Background
	If tmrPulse.IsInitialized Then tmrPulse.Enabled = False
	bPlaying = False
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

Public Sub SetActiveTrack(sTrack As String, sArtist As String)
	sCurrentTrack = sTrack.ToUpperCase
	sCurrentArtist = sArtist.ToUpperCase
	If lblTrack.IsInitialized Then lblTrack.Text = sCurrentTrack
	If lblArtist.IsInitialized Then lblArtist.Text = sCurrentArtist
	If rangeSeek.IsInitialized Then rangeSeek.Value = 0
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
	navbar.Title = "NOW PLAYING"
	navbar.BackgroundColor = 0xFF141416
	navbar.TextColor = 0xFFD9F99D
	navbar.BackVisible = False
	navbar.AddButtonIconToEnd("queueIcon", 48dip, "bars-solid.svg", 0xFFA5B4FC, True)
End Sub

Private Sub RenderContent
	If pageScroll.IsInitialized = False Then Return
	pageScroll.Clear

	pad  = pageScroll.PagePadding
	gap  = pageScroll.YGap
	maxW = pageScroll.UsableWidth
	y    = pad

	Try
		' === 1. Now Playing Neo-Brutalist Hero Card ===
		cardArt.Initialize(Me, "cardArt")
		cardArt.AddToParent(pnlHost, pad, y, maxW, 0)
		cardArt.Style = "border"
		cardArt.Rounded = "rounded-box"
		cardArt.Shadow = "lg"
		cardArt.BackgroundColor = 0xFF1E1E24
		cardArt.TextColor = 0xFFF8FAFC
		cardArt.Title = ""
		cardArt.HideTitle
		cardArt.ImagePath = "photo-1560717789-0ac7c58ac90a.webp"
		cardArt.ImageHeight = "h-44"

		Dim iBodyW As Int = Max(120dip, maxW - 32dip)
		badgeQueue.Initialize(Me, "badgeQueue")
		badgeQueue.AddToParent(cardArt.getBodyContainer, 0, 0, 120dip, 26dip)
		badgeQueue.Text = "QUEUE (18)"
		badgeQueue.Variant = "accent"
		badgeQueue.Size = "sm"
		badgeQueue.Rounded = "rounded-box"
		badgeQueue.Clickable = False

		lblTrack.Initialize(Me, "")
		lblTrack.AddToParent(cardArt.getBodyContainer, 0, 34dip, iBodyW, 30dip)
		lblTrack.Text = sCurrentTrack
		lblTrack.TextSize = "text-2xl"
		lblTrack.FontBold = True
		lblTrack.TextColor = 0xFFD9F99D
		lblTrack.SingleLine = True
		lblTrack.setClickable(False)

		lblArtist.Initialize(Me, "")
		lblArtist.AddToParent(cardArt.getBodyContainer, 0, 66dip, iBodyW, 20dip)
		lblArtist.Text = sCurrentArtist
		lblArtist.TextSize = "text-xs"
		lblArtist.FontBold = True
		lblArtist.TextColor = 0xFFA5B4FC
		lblArtist.SingleLine = True
		lblArtist.setClickable(False)

		cardArt.Refresh
		Dim iArtH As Int = Max(290dip, cardArt.GetActualHeight)
		cardArt.Base_Resize(maxW, iArtH)
		y = y + iArtH + gap

		' === 2. Audio Waveform Visualizer (SithasoMPACharts Column Bars) ===
		cardWave.Initialize(Me, "cardWave")
		cardWave.AddToParent(pnlHost, pad, y, maxW, 0)
		cardWave.Title = "WAVEFORM VISUALIZER"
		cardWave.Style = "border"
		cardWave.Rounded = "rounded-box"
		cardWave.Shadow = "md"
		cardWave.BackgroundColor = 0xFF1E1E24
		cardWave.TextColor = 0xFFFDE047

		waveBarsChart.Initialize("waveBarsChart")
		cardWave.getBodyContainer.AddView(waveBarsChart, 0, 0, iBodyW, 130dip)
		ConfigureWaveformChart
		bWaveReady = True

		cardWave.Refresh
		Dim iWaveCardH As Int = Max(180dip, cardWave.GetActualHeight)
		cardWave.Base_Resize(maxW, iWaveCardH)
		y = y + iWaveCardH + gap

		' === 3. Seek Progress + Transport + Chunky Volume ===
		rangeSeek.Initialize(Me, "rangeSeek")
		rangeSeek.AddToParent(pnlHost, pad, y, maxW, 44dip)
		rangeSeek.LabelAbove = "TIMELINE (02:14 / 04:03)"
		rangeSeek.LabelVisible = True
		rangeSeek.MinValue = 0
		rangeSeek.MaxValue = 243
		rangeSeek.Value = 134
		rangeSeek.Size = "md"
		rangeSeek.Variant = "secondary"
		rangeSeek.DisallowParentIntercept = True
		y = y + 60dip + gap

		Dim iBtnGap As Int = 8dip
		Dim iBtnW As Int = (maxW - (iBtnGap * 3)) / 4
		btnPrev.Initialize(Me, "btnPrev")
		btnPrev.Text = "PREV"
		btnPrev.Variant = "neutral"
		btnPrev.Rounded = "rounded-box"
		btnPrev.AddToParent(pnlHost, pad, y, iBtnW, 48dip)

		btnPlay.Initialize(Me, "btnPlay")
		btnPlay.Text = "PLAY"
		btnPlay.Variant = "primary"
		btnPlay.Rounded = "rounded-box"
		btnPlay.AddToParent(pnlHost, pad + iBtnW + iBtnGap, y, iBtnW, 48dip)

		btnNext.Initialize(Me, "btnNext")
		btnNext.Text = "NEXT"
		btnNext.Variant = "neutral"
		btnNext.Rounded = "rounded-box"
		btnNext.AddToParent(pnlHost, pad + ((iBtnW + iBtnGap) * 2), y, iBtnW, 48dip)

		btnQueue.Initialize(Me, "btnQueue")
		btnQueue.Text = "QUEUE"
		btnQueue.Variant = "accent"
		btnQueue.Rounded = "rounded-box"
		btnQueue.AddToParent(pnlHost, pad + ((iBtnW + iBtnGap) * 3), y, iBtnW, 48dip)
		y = y + 48dip + gap

		rangeVol.Initialize(Me, "rangeVol")
		rangeVol.AddToParent(pnlHost, pad, y, maxW, 44dip)
		rangeVol.LabelAbove = "VOLUME"
		rangeVol.LabelVisible = True
		rangeVol.MinValue = 0
		rangeVol.MaxValue = 100
		rangeVol.Value = 72
		rangeVol.ShowValue = True
		rangeVol.ValueSuffix = "%"
		rangeVol.Size = "lg"
		rangeVol.Variant = "accent"
		rangeVol.DisallowParentIntercept = True
		y = y + 64dip + gap

		' === 4. Play Streak Tracker (SithasoMPACharts Column) ===
		cardStreak.Initialize(Me, "cardStreak")
		cardStreak.AddToParent(pnlHost, pad, y, maxW, 0)
		cardStreak.Title = "PLAY STREAK TRACKER - 12 DAYS"
		cardStreak.Style = "border"
		cardStreak.Rounded = "rounded-box"
		cardStreak.Shadow = "md"
		cardStreak.BackgroundColor = 0xFF1E1E24
		cardStreak.TextColor = 0xFFD9F99D

		streakChart.Initialize("streakChart")
		cardStreak.getBodyContainer.AddView(streakChart, 0, 0, iBodyW, 185dip)
		ConfigureStreakChart

		badgeStreak.Initialize(Me, "badgeStreak")
		badgeStreak.AddToParent(cardStreak.getBodyContainer, 0, 193dip, iBodyW, 28dip)
		badgeStreak.Text = "Tap a day bar to view listening minutes"
		badgeStreak.Variant = "secondary"
		badgeStreak.Style = "soft"
		badgeStreak.Size = "sm"
		badgeStreak.Rounded = "rounded-box"
		badgeStreak.Clickable = False

		cardStreak.Refresh
		Dim iStreakH As Int = Max(268dip, cardStreak.GetActualHeight)
		cardStreak.Base_Resize(maxW, iStreakH)
		y = y + iStreakH + gap

	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageNowPlaying.RenderContent: " & LastException.Message)
	End Try

	pageScroll.AutoFit
End Sub

Private Sub ConfigureWaveformChart
	waveBarsChart.ResetProperties
	waveBarsChart.BeginUpdate
	waveBarsChart.ApplyNightfallDarkTheme
	waveBarsChart.BackgroundColor = 0xFF1E1E24
	waveBarsChart.ChartType = waveBarsChart.CHART_COLUMN
	waveBarsChart.ShowTitle = False
	waveBarsChart.LegendEnabled = waveBarsChart.LEGEND_HIDE
	waveBarsChart.DrawAxisLine = False
	waveBarsChart.DrawXGrid = False
	waveBarsChart.DrawYGrid = False
	waveBarsChart.DrawAxisValues = False
	waveBarsChart.DrawValues = False
	waveBarsChart.AxisMinimum = 0
	waveBarsChart.AxisMaximum = 100
	waveBarsChart.BarCornerRadius = 6
	waveBarsChart.BarWidth = 0.65
	waveBarsChart.Animate = False
	waveBarsChart.AllowZoom = False
	waveBarsChart.DragEnabled = False
	waveBarsChart.TouchEnabled = False

	Dim iWaveDs As Int = waveBarsChart.AddDataSet("Spectrum", 0xFFD9F99D)
	Dim lstBarColors As List
	lstBarColors.Initialize
	Dim iPalette() As Int = Array As Int(0xFFD9F99D, 0xFFA5B4FC, 0xFFFDE047, 0xFFD9F99D)
	Dim sLabs(20) As String
	Dim dVals(20) As Double
	For i = 0 To 19
		sLabs(i) = ""
		dVals(i) = 25 + ((i * 19) Mod 65)
		lstBarColors.Add(iPalette(i Mod iPalette.Length))
	Next
	waveBarsChart.SetDataSetColors(iWaveDs, lstBarColors)
	waveBarsChart.AddLabels(sLabs)
	waveBarsChart.AddValues(iWaveDs, dVals)
	waveBarsChart.EndUpdate
End Sub

Private Sub ConfigureStreakChart
	streakChart.ResetProperties
	streakChart.BeginUpdate
	streakChart.ApplyNightfallDarkTheme
	streakChart.BackgroundColor = 0xFF1E1E24
	streakChart.ChartType = streakChart.CHART_COLUMN
	streakChart.XAxisPosition = streakChart.XAXIS_BOTTOM
	streakChart.FitBars = True
	streakChart.BarCornerRadius = 7
	streakChart.BarCornerStyle = streakChart.BAR_CORNER_TIP
	streakChart.BarWidth = 0.6
	streakChart.AxisMinimum = 0
	streakChart.AxisMaximum = 120
	streakChart.AxisSuffix = "m"
	streakChart.DrawXGrid = False
	streakChart.ShowTitle = False
	streakChart.LegendEnabled = streakChart.LEGEND_HIDE
	streakChart.AllowZoom = False
	streakChart.DragEnabled = False

	Dim iStreakDs As Int = streakChart.AddDataSet("Listening", 0xFFA5B4FC)
	streakChart.SetDataSetColors(iStreakDs, Array As Int(0xFFA5B4FC, 0xFFA5B4FC, 0xFFFDE047, 0xFFA5B4FC, 0xFFD9F99D, 0xFFA5B4FC, 0xFFD9F99D))
	streakChart.AddLabels(Array As String("Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"))
	streakChart.AddValues(iStreakDs, Array As Double(42, 58, 95, 64, 110, 76, 88))
	streakChart.EndUpdate
End Sub

Private Sub tmrPulse_Tick
	If bWaveReady = False Then Return
	iTickStep = iTickStep + 1
	Dim dNext(20) As Double
	For i = 0 To 19
		dNext(i) = 18 + (Abs(Sin((i + iTickStep) * 0.65)) * 78)
	Next
	waveBarsChart.BeginUpdate
	waveBarsChart.ClearValues
	waveBarsChart.AddValues(0, dNext)
	waveBarsChart.EndUpdate
End Sub

Private Sub btnPlay_Click (oTag As Object)
	bPlaying = Not(bPlaying)
	If bPlaying Then
		btnPlay.Text = "PAUSE"
		tmrPulse.Enabled = True
	Else
		btnPlay.Text = "PLAY"
		tmrPulse.Enabled = False
	End If
End Sub

Private Sub btnPrev_Click (oTag As Object)
	SetActiveTrack("INTRO", "M83 - HURRY UP, WE'RE DREAMING")
End Sub

Private Sub btnNext_Click (oTag As Object)
	SetActiveTrack("REUNION", "M83 - HURRY UP, WE'RE DREAMING")
End Sub

Private Sub btnQueue_Click (oTag As Object)
	OpenQueuePage
End Sub

Private Sub queueIcon_Click (oTag As Object)
	OpenQueuePage
End Sub

Private Sub badgeQueue_Click (oTag As Object)
	OpenQueuePage
End Sub

Private Sub OpenQueuePage
	Dim mp As B4XMainPage = B4XPages.MainPage
	mp.ShowPageWithLoader("queue")
End Sub

Private Sub rangeSeek_Changed (iValue As Int)
	Dim iMin As Int = iValue / 60
	Dim iSec As Int = iValue Mod 60
	Dim sSec As String = NumberFormat2(iSec, 2, 0, 0, False)
	rangeSeek.LabelAbove = $"TIMELINE (0${iMin}:${sSec} / 04:03)"$
End Sub

Private Sub rangeVol_Changed (iValue As Int)
	If B4XDaisyApp.DebugLogs Then Log($"Volume: ${iValue}%"$)
End Sub

Private Sub streakChart_ValueSelected (SeriesIndex As Int, EntryIndex As Int, Value As Float)
	Dim sDays() As String = Array As String("Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun")
	If EntryIndex >= 0 And EntryIndex < sDays.Length Then
		badgeStreak.Text = $"${sDays(EntryIndex)}: ${NumberFormat2(Value, 1, 0, 0, False)} min streamed"$
	End If
End Sub
