B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

'/**
' * @class B4XPageDeclarativeDemo
' * @description
' * Demonstrates the DeclarativeUI Architecture for B4XDaisyUIKit:
' * - Zero-coordinate screen layout via B4XDaisyScaffold.
' * - Automatic vertical stacking & spacing via B4XDaisyColumn (zero manual Y-math).
' * - Proportional flex distribution via B4XDaisyRow with layout weights.
' * - Coordinated TopBar, Bottom Dock, and Floating Action Button.
' */

Sub Class_Globals
    Private xui As XUI
    Private Root As B4XView

    Private scaffold As B4XDaisyScaffold
    Private dock As B4XDaisyDock
    Private fab As B4XDaisyFab

    ' Controls
    Private inpName As B4XDaisyInput
    Private inpEmail As B4XDaisyInput
    Private inpPassword As B4XDaisyInput
    Private inpCity As B4XDaisyInput
    Private inpZip As B4XDaisyInput
    Private selCountry As B4XDaisySelect
    Private tglNotify As B4XDaisyToggle
    Private chkTerms As B4XDaisyCheckbox
    Private btnSave As B4XDaisyButton
    Private btnCancel As B4XDaisyButton
    Private btnDelete As B4XDaisyButton

    ' Extended form components
    Private inpBio As B4XDaisyInput
    Private grpGender As B4XDaisyRadioGroup
    Private grpInterests As B4XDaisyCheckboxGroup
    Private grpNotify As B4XDaisyToggleGroup
    Private rngAge As B4XDaisyRange
    Private rngPrice As B4XDaisyDualRange
    Private rateSat As B4XDaisyRating
    Private fileId As B4XDaisyFileInput
    Private otpCode As B4XDaisyOTP

    ' Display & Indicators
    Private txtHeader1 As B4XDaisyText
    Private div1 As B4XDaisyDivider
    Private txtRotate As B4XDaisyTextRotate
    Private bdgPrimary As B4XDaisyBadge
    Private bdgGhost As B4XDaisyBadge
    Private statusDot As B4XDaisyStatus
    Private indBadge As B4XDaisyIndicator
    Private loadingSpin As B4XDaisyLoading
    Private swpToggle As B4XDaisySwap
    Private bgsSelect As B4XDaisyBadgeGroupSelect
    Private avSingle As B4XDaisyAvatar
    Private avgGroup As B4XDaisyAvatarGroup
    Private svgStar As B4XDaisySvgIcon
    Private ibHeart As B4XDaisyIconButton
    Private shineHeart As B4XDaisyShineButton
    Private swalIcon As B4XDaisySweetAlertIcon

    ' Feedback & Progress
    Private txtHeader2 As B4XDaisyText
    Private div2 As B4XDaisyDivider
    Private altNotice As B4XDaisyAlert
    Private progBar As B4XDaisyProgress
    Private radProg As B4XDaisyRadialProgress
    Private cdTimer As B4XDaisyCountdown
    Private stepsFlow As B4XDaisySteps
    Private timelineEvents As B4XDaisyTimeline
    Private chatMsg As B4XDaisyChatBubble

    ' Navigation & Menus
    Private txtHeader3 As B4XDaisyText
    Private div3 As B4XDaisyDivider
    Private segMode As B4XDaisySegment
    Private tabNav As B4XDaisyTab
    Private fltCategory As B4XDaisyFilter
    Private pagPages As B4XDaisyPagination
    Private menuNav As B4XDaisyMenu
    Private btnWithDropdown As B4XDaisyButton
    Private ddButton As B4XDaisyDropdown
    Private avWithDropdown As B4XDaisyAvatar
    Private ddAvatar As B4XDaisyDropdown
    Private accFAQ As B4XDaisyAccordion

    ' Cards, Media & Advanced Controls
    Private txtHeader4 As B4XDaisyText
    Private div4 As B4XDaisyDivider
    Private statBox As B4XDaisyStat
    Private infoCard1 As B4XDaisyInfoCard
    Private prodCard As B4XDaisyCard
    Private heroBanner As B4XDaisyHero
    Private h3dCard As B4XDaisyHover3d
    Private imgSample As B4XDaisyImage
    Private fsDetails As B4XDaisyFieldset
    Private winTerminal As B4XDaisyWindow
    Private stkLayers As B4XDaisyStack
    Private listRecent As B4XDaisyList
    Private sigPad As B4XDaisySignaturePad
    Private colorPick As B4XDaisyColorWheel
    Private tagCloud As B4XDaisyTagSphere
    Private pdfDoc As B4XDaisyPDFView
End Sub

Public Sub Initialize As Object
    Return Me
End Sub

Private Sub B4XPage_Created(vRoot As B4XView)
    Root = vRoot
    BuildDeclarativeUI
End Sub

Private Sub BuildDeclarativeUI
    Try
    ' Declarative UI: describe WHAT goes on screen. Mounting, stacking,
    ' spacing, scrolling and resizing are handled internally by
    ' Scaffold/Column/Row (ZERO coordinate math, ZERO AddToParent calls).
    ' 1. Initialize master scaffold.
    scaffold.Initialize(Me, "scaffold")
    scaffold.Create(Root)
    scaffold.Title("Declarative Scaffold")
    scaffold.Variant("primary")
    scaffold.WithBackNavigation(True)
    scaffold.PagePadding(16dip, 16dip, 16dip, 96dip)
    scaffold.Spacing(14dip)

    ' 2. Bottom dock.
    dock.Initialize(Me, "dock")
    dock.Size = "md"
    dock.ActiveIndex = 0
    dock.AddItem("home", "Home", "dock-home.svg")
    dock.AddItem("explore", "Explore", "dock-inbox.svg")
    dock.AddItem("settings", "Settings", "dock-settings.svg")
    scaffold.BottomDock(dock)

    ' 3. Floating Action Button (SVG icon trigger).
    fab.Initialize(Me, "fab")
    fab.TriggerText = ""
    fab.TriggerIconName = "plus-solid.svg"
    fab.TriggerVariant = "secondary"
    fab.TriggerCircle = True
    scaffold.FAB(fab)

    ' 4. Auto-layout body column.
    Dim col As B4XDaisyColumn = scaffold.BodyColumn

    ' Text Inputs
    inpName.Initialize(Me, "inpName")
    inpName.LabelAbove = "Full Name"
    inpName.Placeholder = "Jane Doe"
    col.Add(inpName)

    inpEmail.Initialize(Me, "inpEmail")
    inpEmail.LabelAbove = "Email Address"
    inpEmail.Placeholder = "jane@example.com"
    inpEmail.InputType = "email"
    col.Add(inpEmail)

    inpPassword.Initialize(Me, "inpPassword")
    inpPassword.LabelAbove = "Password"
    inpPassword.Placeholder = "••••••••"
    inpPassword.InputType = "password"
    col.Add(inpPassword)

    ' Two-column horizontal flex row (City & Postal Code).
    Dim rowAddress As B4XDaisyRow
    rowAddress.Initialize(Me, "rowAddress")
    rowAddress.Spacing = 12dip

    inpCity.Initialize(Me, "inpCity")
    inpCity.LabelAbove = "City"
    inpCity.Placeholder = "Johannesburg"
    rowAddress.AddWithWeight(inpCity, 1.0)

    inpZip.Initialize(Me, "inpZip")
    inpZip.LabelAbove = "Postal Code"
    inpZip.Placeholder = "2000"
    rowAddress.AddWithWeight(inpZip, 1.0)

    col.Add(rowAddress)

    ' Dropdown Select
    selCountry.Initialize(Me, "selCountry")
    selCountry.LabelAbove = "Country"
    selCountry.Placeholder = "Select a country..."
    selCountry.Items = CreateMap("za": "South Africa", "us": "United States", "gb": "United Kingdom", "de": "Germany")
    col.Add(selCountry)

    ' Toggle & Checkbox
    tglNotify.Initialize(Me, "tglNotify")
    tglNotify.Text = "Enable Push Notifications"
    tglNotify.Variant = "primary"
    tglNotify.Checked = True
    col.Add(tglNotify)

    chkTerms.Initialize(Me, "chkTerms")
    chkTerms.Text = "I agree to the terms and privacy policy"
    chkTerms.Variant = "primary"
    col.Add(chkTerms)

    ' Horizontal button action row (Save & Cancel 50/50 flex).
    ' FlexFill makes buttons fill their share instead of sizing to content.
    Dim rowActions As B4XDaisyRow
    rowActions.Initialize(Me, "rowActions")
    rowActions.Spacing = 12dip

    btnSave.Initialize(Me, "btnSave")
    btnSave.Text = "Save Changes"
    btnSave.Variant = "primary"
    btnSave.FlexFill = True
    rowActions.AddWithWeight(btnSave, 1.0)

    btnCancel.Initialize(Me, "btnCancel")
    btnCancel.Text = "Cancel"
    btnCancel.Variant = "secondary"
    btnCancel.FlexFill = True
    rowActions.AddWithWeight(btnCancel, 1.0)

    col.Add(rowActions)

    ' Full-width delete button
    btnDelete.Initialize(Me, "btnDelete")
    btnDelete.Text = "Delete Account"
    btnDelete.Variant = "error"
    btnDelete.FlexFill = True
    col.Add(btnDelete)

    ' ---- Extended form components (still zero coordinates) ----

    ' Multi-line bio
    inpBio.Initialize(Me, "inpBio")
    inpBio.LabelAbove = "About you"
    inpBio.Placeholder = "Tell us about yourself..."
    inpBio.SingleLine = False
    inpBio.MinLines = 3
    inpBio.MaxLines = 5
    col.Add(inpBio)

    ' Radio group
    grpGender.Initialize(Me, "grpGender")
    grpGender.Legend = "Gender"
    grpGender.LabelAbove = True
    grpGender.Variant = "primary"
    grpGender.RadioColor = "primary"
    grpGender.AddItem("m", "Male")
    grpGender.AddItem("f", "Female")
    grpGender.AddItem("x", "Other")
    col.Add(grpGender)

    ' Checkbox group
    grpInterests.Initialize(Me, "grpInterests")
    grpInterests.Legend = "Interests"
    grpInterests.LabelAbove = True
    grpInterests.Variant = "primary"
    grpInterests.CheckboxColor = "primary"
    grpInterests.AddItem("sports", "Sports")
    grpInterests.AddItem("music", "Music")
    grpInterests.AddItem("tech", "Technology")
    col.Add(grpInterests)

    ' Toggle group
    grpNotify.Initialize(Me, "grpNotify")
    grpNotify.Legend = "Notify me by"
    grpNotify.LabelAbove = True
    grpNotify.Variant = "primary"
    grpNotify.ToggleColor = "primary"
    grpNotify.AddItem("email", "Email")
    grpNotify.AddItem("sms", "SMS")
    col.Add(grpNotify)

    ' Single range slider
    rngAge.Initialize(Me, "rngAge")
    rngAge.LabelAbove = "Age"
    rngAge.LabelVisible = True
    rngAge.Variant = "primary"
    rngAge.MinValue = 0
    rngAge.MaxValue = 100
    rngAge.StepValue = 5
    rngAge.Value = 30
    col.Add(rngAge)

    ' Dual range slider
    rngPrice.Initialize(Me, "rngPrice")
    rngPrice.LabelAbove = "Price range"
    rngPrice.LabelVisible = True
    rngPrice.Variant = "primary"
    rngPrice.MinValue = 0
    rngPrice.MaxValue = 1000
    rngPrice.StepValue = 50
    rngPrice.SetValues(100, 800)
    col.Add(rngPrice)

    ' Star rating
    rateSat.Initialize(Me, "rateSat")
    rateSat.LabelAbove = "Satisfaction"
    rateSat.LabelVisible = True
    rateSat.Variant = "primary"
    rateSat.MaxValue = 5
    rateSat.Value = 4
    col.Add(rateSat)

    ' File input
    fileId.Initialize(Me, "fileId")
    fileId.LabelAbove = "ID document"
    fileId.Placeholder = "No file chosen"
    fileId.ButtonText = "Browse"
    col.Add(fileId)


    ' One-time code (sm boxes so all six fit the content width)
    otpCode.Initialize(Me, "otpCode")
    otpCode.LabelAbove = "Verification code"
    otpCode.Size = "sm"
    otpCode.Length = 6
    col.Add(otpCode)

    ' ---- Section 1: Typography, Badges & Indicators ----
    txtHeader1.Initialize(Me, "txtHeader1")
    txtHeader1.Text = "Typography, Badges & Indicators"
    txtHeader1.TextSize = 18
    txtHeader1.FontBold = True
    txtHeader1.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_DarkGray)
    col.Add(txtHeader1)

    div1.Initialize(Me, "div1")
    div1.Text = "BADGES & ICONS"
    div1.Variant = "primary"
    col.Add(div1)

    txtRotate.Initialize(Me, "txtRotate")
    txtRotate.Variant = "primary"
    txtRotate.SetItems(Array As String("Native Performance", "Declarative UI", "DaisyUI Components", "Zero-Coordinate Layout"))
    txtRotate.setDuration("3s")
    col.AddWithDimensions(txtRotate, -1, 36dip)

    Dim rowBadges As B4XDaisyRow
    rowBadges.Initialize(Me, "rowBadges")
    rowBadges.Spacing = 8dip

    bdgPrimary.Initialize(Me, "bdgPrimary")
    bdgPrimary.Text = "NEW"
    bdgPrimary.Variant = "primary"
    rowBadges.Add(bdgPrimary)

    bdgGhost.Initialize(Me, "bdgGhost")
    bdgGhost.Text = "FEATURE"
    bdgGhost.Variant = "secondary"
    bdgGhost.Style = "outline"
    rowBadges.Add(bdgGhost)

    statusDot.Initialize(Me, "statusDot")
    statusDot.Variant = "success"
    statusDot.Size = "md"
    rowBadges.Add(statusDot)

    indBadge.Initialize(Me, "indBadge")
    indBadge.Text = "99+"
    indBadge.Variant = "error"
    indBadge.Size = "sm"
    indBadge.HorizontalPlacement = "center"
    indBadge.VerticalPlacement = "middle"
    rowBadges.Add(indBadge)

    loadingSpin.Initialize(Me, "loadingSpin")
    loadingSpin.Style = "spinner"
    loadingSpin.Variant = "primary"
    loadingSpin.Size = "md"
    rowBadges.Add(loadingSpin)

    swpToggle.Initialize(Me, "swpToggle")
    swpToggle.SwapType = "text"
    swpToggle.OnText = "ON"
    swpToggle.OffText = "OFF"
    rowBadges.Add(swpToggle)

    col.Add(rowBadges)

    bgsSelect.Initialize(Me, "bgsSelect")
    bgsSelect.Legend = "Priority Level"
    bgsSelect.LabelAbove = True
    bgsSelect.BadgeSelectionMode = "single"
    bgsSelect.ItemsSpec = "low:Low|medium:Medium|high:High|urgent:Urgent"
    bgsSelect.Checked = "medium"
    col.Add(bgsSelect)

    Dim rowAvatars As B4XDaisyRow
    rowAvatars.Initialize(Me, "rowAvatars")
    rowAvatars.Spacing = 8dip

    avSingle.Initialize(Me, "avSingle")
    avSingle.SetAvatarType("image")
    avSingle.SetImage("1.jpg")
    avSingle.SetAvatarMask("circle")
    rowAvatars.Add(avSingle)

    avgGroup.Initialize(Me, "avgGroup")
    Dim avG1 As B4XDaisyAvatar
    avG1.Initialize(Me, "")
    avG1.SetAvatarType("image")
    avG1.SetImage("2.jpg")
    avG1.SetAvatarMask("circle")
    Dim avG2 As B4XDaisyAvatar
    avG2.Initialize(Me, "")
    avG2.SetAvatarType("image")
    avG2.SetImage("3.jpg")
    avG2.SetAvatarMask("circle")
    avgGroup.AddAvatar(avG1)
    avgGroup.AddAvatar(avG2)
    rowAvatars.Add(avgGroup)

    Dim rowIcons As B4XDaisyRow
    rowIcons.Initialize(Me, "rowIcons")
    rowIcons.Spacing = 16dip

    svgStar.Initialize(Me, "svgStar")
    svgStar.SvgAsset = "bell-solid.svg"
    svgStar.ColorVariant = "warning"
    rowIcons.Add(svgStar)

    ibHeart.Initialize(Me, "ibHeart")
    ibHeart.IconAsset = "heart-solid.svg"
    ibHeart.Variant = "primary"
    ibHeart.Style = "solid"
    ibHeart.Shape = "square"
    rowIcons.Add(ibHeart)

    shineHeart.Initialize(Me, "shineHeart")
    shineHeart.Shape = "heart"
    shineHeart.Size = "sm"
    rowIcons.Add(shineHeart)

    swalIcon.Initialize(Me, "swalIcon")
    swalIcon.IconType = "success"
    rowIcons.Add(swalIcon)

    col.Add(rowAvatars)
    col.Add(rowIcons)

    ' ---- Section 2: Feedback, Progress & Timeline ----
    txtHeader2.Initialize(Me, "txtHeader2")
    txtHeader2.Text = "Feedback, Progress & Timeline"
    txtHeader2.TextSize = 18
    txtHeader2.FontBold = True
    txtHeader2.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_DarkGray)
    col.Add(txtHeader2)

    div2.Initialize(Me, "div2")
    div2.Text = "FEEDBACK & PROGRESS"
    div2.Variant = "info"
    col.Add(div2)

    altNotice.Initialize(Me, "altNotice")
    altNotice.Title = "Declarative UI Active"
    altNotice.Text = "All layout and coordinates are computed automatically."
    altNotice.Variant = "info"
    col.Add(altNotice)

    Dim rowProgress As B4XDaisyRow
    rowProgress.Initialize(Me, "rowProgress")
    rowProgress.Spacing = 16dip

    progBar.Initialize(Me, "progBar")
    progBar.Value = 75
    progBar.Variant = "primary"
    progBar.Size = "md"
    rowProgress.AddWithWeight(progBar, 0.72)

    radProg.Initialize(Me, "radProg")
    radProg.Value = 65
    radProg.Variant = "accent"
    radProg.Size = "64dip"
    rowProgress.AddWithWeight(radProg, 0.28)

    col.AddWithDimensions(rowProgress, -1, 64dip)

    cdTimer.Initialize(Me, "cdTimer")
    cdTimer.CountDownType = "auto"
    cdTimer.Format = "hh:mm:ss"
    cdTimer.TargetDate = "2026-12-31 23:59:59"
    cdTimer.Variant = "primary"
    col.AddWithDimensions(cdTimer, -1, 56dip)
    cdTimer.Start

    stepsFlow.Initialize(Me, "stepsFlow")
    stepsFlow.AddStep("Step 1", "primary")
    stepsFlow.AddStep("Step 2", "primary")
    stepsFlow.AddStep("Step 3", "neutral")
    stepsFlow.AddStep("Step 4", "neutral")
    col.Add(stepsFlow)

    timelineEvents.Initialize(Me, "timelineEvents")
    timelineEvents.Orientation = "vertical"
    timelineEvents.AddItemBox("tl1", "v1.0", "Initial Alpha", False, True)
    timelineEvents.AddItemBox("tl2", "v2.0", "Declarative Scaffold", False, True)
    timelineEvents.AddItemBox("tl3", "v3.0", "Multi-Component Architecture", False, True)
    col.AddWithDimensions(timelineEvents, -1, 230dip)

    chatMsg.Initialize(Me, "chatMsg")
    chatMsg.SetAvatarImage("1.jpg")
    chatMsg.SetMessage("Hello! Declarative UI is responsive and touch-safe.")
    chatMsg.Side = "start"
    chatMsg.Variant = "primary"
    col.Add(chatMsg)

    ' ---- Section 3: Navigation, Menus & Tabs ----
    txtHeader3.Initialize(Me, "txtHeader3")
    txtHeader3.Text = "Navigation, Menus & Tabs"
    txtHeader3.TextSize = 18
    txtHeader3.FontBold = True
    txtHeader3.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_DarkGray)
    col.Add(txtHeader3)

    div3.Initialize(Me, "div3")
    div3.Text = "NAVIGATION"
    div3.Variant = "accent"
    col.Add(div3)

    segMode.Initialize(Me, "segMode")
    segMode.BackgroundColor = "neutral"
    segMode.ActiveColor = "primary"
    segMode.AddButton("day", "Daily", "")
    segMode.AddButton("week", "Weekly", "")
    segMode.AddButton("month", "Monthly", "")
    segMode.SetValue("week")
    col.Add(segMode)

    tabNav.Initialize(Me, "tabNav")
    tabNav.Style = "border"
    tabNav.ActiveColor = "primary"
    tabNav.AddTab("Overview")
    tabNav.AddTab("Features")
    tabNav.AddTab("Settings")
    tabNav.SetTabContentText(0, "Overview: Zero coordinate declarative layouts.")
    tabNav.SetTabContentText(1, "Features: 40+ native B4X DaisyUI components.")
    tabNav.SetTabContentText(2, "Settings: Custom theme tokens and colors.")
    tabNav.ActiveIndex = 0
    col.AddWithDimensions(tabNav, -1, 130dip)

    fltCategory.Initialize(Me, "fltCategory")
    fltCategory.LabelAbove = "Filter Options"
    fltCategory.Options = "all:All,pending:Pending,completed:Completed"
    fltCategory.Variant = "primary"
    fltCategory.ActiveKey = "all"
    col.Add(fltCategory)

    pagPages.Initialize(Me, "pagPages")
    pagPages.PageCount = 5
    pagPages.ActiveIndex = 1
    pagPages.Size = "sm"
    col.Add(pagPages)

    menuNav.Initialize(Me, "menuNav")
    menuNav.AddItem("m_dash", "Dashboard")
    menuNav.AddItem("m_inbox", "Inbox Messages")
    menuNav.AddItem("m_config", "Application Config")
    col.Add(menuNav)

    Dim rowDropdowns As B4XDaisyRow
    rowDropdowns.Initialize(Me, "rowDropdowns")
    rowDropdowns.Spacing = 16dip

    btnWithDropdown.Initialize(Me, "btnWithDropdown")
    btnWithDropdown.Text = "Options ▾"
    btnWithDropdown.Variant = "neutral"
    rowDropdowns.Add(btnWithDropdown)

    ddButton.Initialize(Me, "ddButton")
    ddButton.Placement = "bottom"
    ddButton.AddItem("opt1", "Export Data")
    ddButton.AddItem("opt2", "Print Preview")

    avWithDropdown.Initialize(Me, "avWithDropdown")
    avWithDropdown.SetAvatarType("image")
    avWithDropdown.SetImage("face_3.jpg")
    avWithDropdown.SetAvatarMask("circle")
    rowDropdowns.Add(avWithDropdown)

    ddAvatar.Initialize(Me, "ddAvatar")
    ddAvatar.Placement = "bottom"
    ddAvatar.AddItem("av1", "My Profile")
    ddAvatar.AddItem("av2", "Sign Out")

    col.Add(rowDropdowns)

    accFAQ.Initialize(Me, "accFAQ")
    Dim cFAQ1 As B4XDaisyCollapse = accFAQ.AddItemBasic("faq1", "arrow", "What is DeclarativeUI?")
    AddAccordionContent(cFAQ1, "DeclarativeUI lets you compose screens by describing WHAT goes on screen without coordinate math.")
    Dim cFAQ2 As B4XDaisyCollapse = accFAQ.AddItemBasic("faq2", "arrow", "Does it support scrolling?")
    AddAccordionContent(cFAQ2, "Yes, B4XDaisyScaffold automatically nests within a ScrollView and manages child spacing.")
    col.Add(accFAQ)

    ' ---- Section 4: Cards, Media & Advanced Controls ----
    txtHeader4.Initialize(Me, "txtHeader4")
    txtHeader4.Text = "Cards, Media & Advanced Controls"
    txtHeader4.TextSize = 18
    txtHeader4.FontBold = True
    txtHeader4.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_DarkGray)
    col.Add(txtHeader4)

    div4.Initialize(Me, "div4")
    div4.Text = "CARDS & MEDIA"
    div4.Variant = "secondary"
    col.Add(div4)

    statBox.Initialize(Me, "statBox")
    statBox.AddItem(statBox.AddItem2("st1", "Active Users", "25.6K", "+12% this week"))
    statBox.AddItem(statBox.AddItem2("st2", "Page Views", "148K", "+24% this week"))
    col.Add(statBox)

    infoCard1.Initialize(Me, "infoCard1")
    infoCard1.InforType = "1"
    infoCard1.Icon = "bell-solid.svg"
    infoCard1.IconColor = xui.Color_RGB(34, 197, 94)
    infoCard1.Title = "System Alerts"
    infoCard1.Value = "14250"
    col.Add(infoCard1)

    prodCard.Initialize(Me, "prodCard")
    prodCard.Title = "DaisyUI Nike Sneakers"
    prodCard.ImagePath = "photo-1606107557195-0e29a4b5b4aa.webp"
    prodCard.Size = "md"
    prodCard.Shadow = "sm"
    col.Add(prodCard)

    heroBanner.Initialize(Me, "heroBanner")
    heroBanner.Direction = "vertical"
    heroBanner.ContentAlignment = "center"
    heroBanner.BackgroundColorVariant = "bg-neutral"
    heroBanner.Rounded = "rounded-box"
    heroBanner.Height = "180dip"
    col.AddWithDimensions(heroBanner, -1, 180dip)
    AddHeroContent(heroBanner, "Hello Declarative", "Modern reactive B4X UI architecture.", xui.Color_White)

    h3dCard.Initialize(Me, "h3dCard")
    h3dCard.Rounded = "rounded-2xl"
    h3dCard.ContentType = "image"
    h3dCard.Image = "creditcard.webp"
    h3dCard.ScaleOnHover = 1.05
    col.AddWithDimensions(h3dCard, -1, 180dip)

    imgSample.Initialize(Me, "imgSample")
    imgSample.Rounded = True
    imgSample.CornersRadius = 16dip
    imgSample.Bitmap = xui.LoadBitmapResize(File.DirAssets, "photo-1507358522600-9f71e620c44e.webp", 320dip, 160dip, True)
    col.AddWithDimensions(imgSample, -1, 160dip)

    fsDetails.Initialize(Me, "fsDetails")
    fsDetails.Legend = "Advanced Configuration"
    col.AddWithDimensions(fsDetails, -1, 80dip)

    winTerminal.Initialize(Me, "winTerminal")
    winTerminal.ToolBarTitle = "bash - 80x24"
    winTerminal.setContentPadding("p-3")
    winTerminal.AutoHeight = False
    col.AddWithDimensions(winTerminal, -1, 100dip)

    stkLayers.Initialize(Me, "stkLayers")
    Dim pStack1 As B4XView = xui.CreatePanel("")
    pStack1.Color = xui.Color_RGB(59, 130, 246)
    pStack1.SetLayoutAnimated(0, 0, 0, 200dip, 80dip)
    Dim pStack2 As B4XView = xui.CreatePanel("")
    pStack2.Color = xui.Color_RGB(99, 102, 241)
    pStack2.SetLayoutAnimated(0, 0, 0, 200dip, 80dip)
    stkLayers.AddLayer(pStack1)
    stkLayers.AddLayer(pStack2)
    col.AddWithDimensions(stkLayers, -1, 90dip)

    listRecent.Initialize(Me, "listRecent")
    col.AddWithDimensions(listRecent, -1, 140dip)
    listRecent.AddHeader("System Logs")
    listRecent.AddRowData(CreateMap("Tag": "l1", "_height": 48, "title": "Database connection established", "subtitle": "Port 5432 - 12ms", "rowType": "default"))
    listRecent.AddRowData(CreateMap("Tag": "l2", "_height": 48, "title": "Scaffold reflow completed successfully", "subtitle": "All 52 components mounted", "rowType": "default"))

    sigPad.Initialize(Me, "sigPad")
    sigPad.PenColor = xui.Color_Black
    sigPad.BackgroundColor = xui.Color_RGB(249, 250, 251)
    sigPad.Variant = "neutral"
    sigPad.Rounded = "rounded-box"
    sigPad.HintText = "Sign here..."
    col.AddWithDimensions(sigPad, -1, 140dip)

    colorPick.Initialize(Me, "colorPick")
    col.AddWithDimensions(colorPick, -1, 240dip)

    tagCloud.Initialize(Me, "tagCloud")
    tagCloud.setItems(Array As String("B4A", "B4X", "DaisyUI", "Tailwind", "Declarative", "Android", "Scaffold", "Responsive", "Clean"))
    col.AddWithDimensions(tagCloud, -1, 220dip)

    pdfDoc.Initialize(Me, "pdfDoc")
    col.AddWithDimensions(pdfDoc, -1, 260dip)
    pdfDoc.LoadAsset("chapter_5.pdf")

    ' 5. Build and mount scaffold
    scaffold.Build

    ' Content inside mounted containers
    If fsDetails.mBase.IsInitialized Then
        Dim lblFieldsetMsg As Label
        lblFieldsetMsg.Initialize("")
        Dim xlbl As B4XView = lblFieldsetMsg
        xlbl.Text = "Hardware acceleration: Enabled"
        xlbl.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_DarkGray)
        xlbl.TextSize = 14
        fsDetails.AddContentView(xlbl, 12dip, 16dip, 280dip, 36dip)
    End If

    If winTerminal.mBase.IsInitialized Then
        Dim lblTerm As Label
        lblTerm.Initialize("")
        Dim xlblTerm As B4XView = lblTerm
        xlblTerm.Text = "$ npm run build" & CRLF & "Build completed in 1.4s"
        xlblTerm.TextColor = xui.Color_RGB(34, 197, 94)
        xlblTerm.TextSize = 13
        winTerminal.AddContentView(xlblTerm, 8dip, 4dip, 280dip, 40dip)
    End If

    ' Attach dropdowns to trigger views after mounting
    If btnWithDropdown.mBase.IsInitialized Then ddButton.AttachTo(btnWithDropdown.mBase)
    If avWithDropdown.mBase.IsInitialized Then ddAvatar.AttachTo(avWithDropdown.mBase)
    Log("DeclarativeDemo mounted: bodyChildren=" & scaffold.BodyChildCount)
    Catch
        Log("DeclarativeDemo BuildDeclarativeUI: " & LastException.Message)
        #If B4A
        Try
            Dim joEx As JavaObject = LastException
            joEx.RunMethod("printStackTrace", Null)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XPageDeclarativeDemo.BuildDeclarativeUI: " & LastException.Message)
        End Try
        ToastMessageShow("Declarative demo failed: " & LastException.Message, True)
        #End If
    End Try
End Sub

Private Sub B4XPage_Resize(iWidth As Int, iHeight As Int)
    If scaffold.IsInitialized Then
        scaffold.Resize(iWidth, iHeight)
    End If
End Sub

Private Sub B4XPage_Appear
    If cdTimer.IsInitialized Then cdTimer.Start
    If txtRotate.IsInitialized Then txtRotate.Start
    If pdfDoc.IsInitialized Then pdfDoc.Reload
    CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

Private Sub B4XPage_Disappear
    If cdTimer.IsInitialized Then cdTimer.Stop
    If txtRotate.IsInitialized Then txtRotate.Stop
End Sub

Private Sub AddAccordionContent(Col As B4XDaisyCollapse, sText As String)
    Try
        Dim txt As B4XDaisyText
        txt.Initialize(Me, "")
        txt.Text = sText
        txt.TextSize = "text-sm"
        Dim w As Int = Max(280dip, Col.getContentView.Width)
        txt.AddToParent(Col.getContentView, 0dip, 8dip, w, 60dip)
        Col.RefreshContent
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XPageDeclarativeDemo.AddAccordionContent: " & LastException.Message)
    End Try
End Sub

Private Sub listRecent_CreateRowContent(iIndex As Int)
    Try
        Dim pnl As B4XView = listRecent.GetCurrentRowPanel
        Dim data As Map = listRecent.GetCurrentRowData
        If pnl.IsInitialized = False Or data = Null Then Return
        Dim sTitle As String = data.GetDefault("title", "")
        Dim sSub As String = data.GetDefault("subtitle", "")
        
        Dim txtTitle As B4XDaisyText
        txtTitle.Initialize(Me, "")
        txtTitle.Text = sTitle
        txtTitle.TextSize = "text-sm"
        txtTitle.FontBold = True
        txtTitle.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_RGB(30, 41, 59))
        txtTitle.AddToParent(pnl, 12dip, 4dip, pnl.Width - 24dip, 20dip)
        
        If sSub.Length > 0 Then
            Dim txtSub As B4XDaisyText
            txtSub.Initialize(Me, "")
            txtSub.Text = sSub
            txtSub.TextSize = "text-xs"
            txtSub.TextColor = xui.Color_RGB(100, 116, 139)
            txtSub.AddToParent(pnl, 12dip, 24dip, pnl.Width - 24dip, 18dip)
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XPageDeclarativeDemo.listRecent_CreateRowContent: " & LastException.Message)
    End Try
End Sub

Private Sub AddHeroContent(Hero As B4XDaisyHero, sTitle As String, sDesc As String, iTextColor As Int)
    Try
        Dim p As B4XView = Hero.GetContentPanel
        Dim contentW As Int = Max(1dip, p.Width)
        Dim t As B4XDaisyText
        t.Initialize(Me, "")
        t.AddToParent(p, 0, 0, contentW, 36dip)
        t.Text = sTitle
        t.TextSize = 20
        t.FontBold = True
        t.TextColor = iTextColor
        t.SetTextAlignment("CENTER", "CENTER")

        Dim d As B4XDaisyText
        d.Initialize(Me, "")
        d.setAutoResize(True)
        d.AddToParent(p, 0, 0, contentW, 20dip)
        d.Text = sDesc
        d.TextColor = iTextColor
        d.SetTextAlignment("CENTER", "CENTER")
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XPageDeclarativeDemo.AddHeroContent: " & LastException.Message)
    End Try
End Sub

#If B4A
Public Sub IME_HeightChanged(iNewHeight As Int, iOldHeight As Int)
    If scaffold.IsInitialized Then
        scaffold.IME_HeightChanged(iNewHeight, iOldHeight)
    End If
End Sub
#End If

#Region Event Handlers

Private Sub scaffold_Back(oTag As Object)
    B4XPages.MainPage.ClosePageWithLoader(Me)
End Sub

Private Sub dock_ItemClick(sItemId As String)
    #If B4A
    B4XPages.MainPage.ShowToast("Dock tapped: " & sItemId, False)
    #End If
End Sub

Private Sub grpGender_ItemChanged(sId As String, sText As String, bChecked As Boolean)
    #If B4A
    If bChecked Then B4XPages.MainPage.ShowToast("Gender: " & sText, False)
    #End If
End Sub

Private Sub fab_Click(oTag As Object)
    #If B4A
    B4XPages.MainPage.ShowToast("FAB tapped!", False)
    #End If
End Sub

Private Sub btnSave_Click(oTag As Object)
    btnSave.Text = "Saved ✓"
    #If B4A
    B4XPages.MainPage.ShowToast("Saved successfully via Declarative Scaffold!", False)
    #End If
End Sub

Private Sub btnCancel_Click(oTag As Object)
    B4XPages.MainPage.ClosePageWithLoader(Me)
End Sub

Private Sub btnDelete_Click(oTag As Object)
    #If B4A
    B4XPages.MainPage.ShowToast("Delete requested", False)
    #End If
End Sub

#End Region
