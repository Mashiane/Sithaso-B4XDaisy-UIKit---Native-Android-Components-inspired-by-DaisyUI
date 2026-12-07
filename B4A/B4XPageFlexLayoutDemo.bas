B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

'/**
' * @class B4XPageFlexLayoutDemo
' * @description
' * Demonstrates modern declarative layout lessons inspired by Flutter and Jetpack Compose:
' * 1. The Spacer & FlexSpacer pattern (zero-math SpaceBetween and flexible gap distribution).
' * 2. Proportional flex weight ratios (e.g. 1:1, 1:2:1) across horizontal rows.
' * 3. Declarative inline dividers (col.AddDivider / row.AddDivider).
' * 4. Zero-coordinate screen construction with B4XDaisyScaffold, Column, and Row.
' */

Sub Class_Globals
    Private xui As XUI
    Private Root As B4XView

    Private scaffold As B4XDaisyScaffold

    ' Profile / Header widgets
    Private avUser As B4XDaisyAvatar
    Private txtUserName As B4XDaisyText
    Private ibBell As B4XDaisyIconButton
    Private ibSettings As B4XDaisyIconButton

    ' Ratio demo badges
    Private bdgLeft As B4XDaisyBadge
    Private bdgCenter As B4XDaisyBadge
    Private bdgRight As B4XDaisyBadge

    ' Form inputs
    Private inpFirstName As B4XDaisyInput
    Private inpLastName As B4XDaisyInput
    Private selRole As B4XDaisySelect

    ' Action buttons
    Private btnCancel As B4XDaisyButton
    Private btnSave As B4XDaisyButton

    ' Card Footer elements
    Private txtViews As B4XDaisyText
    Private btnShare As B4XDaisyButton
    Private btnLike As B4XDaisyButton

    ' Feedback alert
    Private altInfo As B4XDaisyAlert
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
        ' 1. Initialize master scaffold
        scaffold.Initialize(Me, "scaffold")
        scaffold.Create(Root)
        scaffold.Title("Flex & Spacer Layouts")
        scaffold.Variant("primary")
        scaffold.WithBackNavigation(True)
        scaffold.PagePadding(16dip, 16dip, 16dip, 48dip)
        scaffold.Spacing(14dip)

        Dim col As B4XDaisyColumn = scaffold.BodyColumn

        ' -------------------------------------------------------------
        ' LESSON 1: SpaceBetween Header with AddFlexSpacer(1.0)
        ' Left: Avatar + Title. Right: Action Buttons. ZERO manual width math!
        ' -------------------------------------------------------------
        Dim rowHeader As B4XDaisyRow
        rowHeader.Initialize(Me, "rowHeader")
        rowHeader.Spacing = 8dip
        rowHeader.VerticalAlignment = "Center"

        avUser.Initialize(Me, "avUser")
        avUser.AvatarType = "text"
        avUser.Variant = "primary"
        avUser.PlaceHolder = "JD"
        avUser.AvatarSize = "w-10"
        rowHeader.Add(avUser)

        txtUserName.Initialize(Me, "txtUserName")
        txtUserName.Text = "Jane Doe"
        txtUserName.TextSize = "text-base"
        txtUserName.FontBold = True
        rowHeader.Add(txtUserName)

        ' Pushes everything after this to the far right (like Flutter Spacer / Compose weight(1f))
        rowHeader.AddFlexSpacer(1.0)

        ibBell.Initialize(Me, "ibBell")
        ibBell.IconAsset = "bell-solid.svg"
        ibBell.Size = "sm"
        ibBell.Variant = "ghost"
        rowHeader.Add(ibBell)

        ibSettings.Initialize(Me, "ibSettings")
        ibSettings.IconAsset = "gear.svg"
        ibSettings.Size = "sm"
        ibSettings.Variant = "ghost"
        rowHeader.Add(ibSettings)

        col.Add(rowHeader)

        ' -------------------------------------------------------------
        ' LESSON 2: Declarative Section Dividers (col.AddDivider)
        ' -------------------------------------------------------------
        col.AddDivider("PROPORTIONAL WEIGHTS (1 : 2 : 1)")

        ' -------------------------------------------------------------
        ' LESSON 3: Proportional Flex Ratios across Siblings
        ' Center badge gets 2x the horizontal space of left and right badges
        ' -------------------------------------------------------------
        Dim rowRatios As B4XDaisyRow
        rowRatios.Initialize(Me, "rowRatios")
        rowRatios.Spacing = 8dip

        bdgLeft.Initialize(Me, "bdgLeft")
        bdgLeft.Text = "Start (25%)"
        bdgLeft.Variant = "neutral"
        rowRatios.AddWithWeight(bdgLeft, 1.0)

        bdgCenter.Initialize(Me, "bdgCenter")
        bdgCenter.Text = "Flex Center (50%)"
        bdgCenter.Variant = "primary"
        rowRatios.AddWithWeight(bdgCenter, 2.0)

        bdgRight.Initialize(Me, "bdgRight")
        bdgRight.Text = "End (25%)"
        bdgRight.Variant = "neutral"
        rowRatios.AddWithWeight(bdgRight, 1.0)

        col.Add(rowRatios)

        ' -------------------------------------------------------------
        ' LESSON 4: Fixed Spacer in Row & Column
        ' -------------------------------------------------------------
        col.AddDivider("MULTI-COLUMN FORM WITH FIXED SPACER")

        Dim rowForm As B4XDaisyRow
        rowForm.Initialize(Me, "rowForm")
        rowForm.Spacing = 0 ' Using explicit AddSpacer between fields instead!

        inpFirstName.Initialize(Me, "inpFirstName")
        inpFirstName.LabelAbove = "First Name"
        inpFirstName.Placeholder = "Jane"
        rowForm.AddWithWeight(inpFirstName, 1.0)

        ' Explicit custom horizontal gap between first and last name
        rowForm.AddSpacer(16dip)

        inpLastName.Initialize(Me, "inpLastName")
        inpLastName.LabelAbove = "Last Name"
        inpLastName.Placeholder = "Doe"
        rowForm.AddWithWeight(inpLastName, 1.0)

        col.Add(rowForm)

        selRole.Initialize(Me, "selRole")
        selRole.LabelAbove = "Team Role"
        selRole.Placeholder = "Select role..."
        selRole.Items = CreateMap("dev": "Software Engineer", "des": "UI/UX Designer", "pm": "Product Manager")
        col.Add(selRole)

        ' Vertical Spacer: 18dip of extra air before the actions
        col.AddSpacer(18dip)

        ' -------------------------------------------------------------
        ' LESSON 5: 50 / 50 Equal Split Action Buttons
        ' -------------------------------------------------------------
        Dim rowActions As B4XDaisyRow
        rowActions.Initialize(Me, "rowActions")
        rowActions.Spacing = 12dip

        btnCancel.Initialize(Me, "btnCancel")
        btnCancel.Text = "Discard"
        btnCancel.Variant = "secondary"
        btnCancel.FlexFill = True
        rowActions.AddWithWeight(btnCancel, 1.0)

        btnSave.Initialize(Me, "btnSave")
        btnSave.Text = "Save Changes"
        btnSave.Variant = "primary"
        btnSave.FlexFill = True
        rowActions.AddWithWeight(btnSave, 1.0)

        col.Add(rowActions)

        ' -------------------------------------------------------------
        ' LESSON 6: Subtle line divider and Card Footer with FlexSpacer
        ' -------------------------------------------------------------
        col.AddDivider("") ' Subtle divider without text

        Dim rowFooter As B4XDaisyRow
        rowFooter.Initialize(Me, "rowFooter")
        rowFooter.Spacing = 8dip
        rowFooter.VerticalAlignment = "Center"

        txtViews.Initialize(Me, "txtViews")
        txtViews.Text = "👁 14,280 Impressions"
        txtViews.TextSize = "text-sm"
        txtViews.Variant = "neutral"
        rowFooter.Add(txtViews)

        ' Pushes action buttons to the right edge
        rowFooter.AddFlexSpacer(1.0)

        btnShare.Initialize(Me, "btnShare")
        btnShare.Text = "Share"
        btnShare.Size = "sm"
        btnShare.Variant = "ghost"
        rowFooter.Add(btnShare)

        btnLike.Initialize(Me, "btnLike")
        btnLike.Text = "♥ Like"
        btnLike.Size = "sm"
        btnLike.Variant = "secondary"
        rowFooter.Add(btnLike)

        col.Add(rowFooter)

        ' Final informational alert
        altInfo.Initialize(Me, "altInfo")
        altInfo.Variant = "info"
        altInfo.Title = "Declarative Architecture"
        altInfo.Message = "This page was built without any X/Y coordinate math or manual parent measurement."
        col.Add(altInfo)

        ' Mount and render
        scaffold.Build
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XPageFlexLayoutDemo.BuildDeclarativeUI: " & LastException.Message)
    End Try
End Sub

Private Sub B4XPage_Resize(iWidth As Int, iHeight As Int)
    If scaffold.IsInitialized Then
        scaffold.Resize(iWidth, iHeight)
    End If
End Sub

Private Sub B4XPage_Appear
    CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

#Region Event Handlers

Private Sub btnSave_Click(oTag As Object)
    btnSave.Text = "Saved ✓"
    #If B4A
    B4XPages.MainPage.ShowToast("Changes saved with declarative flex layout!", False)
    #End If
End Sub

Private Sub btnCancel_Click(oTag As Object)
    B4XPages.MainPage.ClosePageWithLoader(Me)
End Sub

Private Sub btnLike_Click(oTag As Object)
    btnLike.Text = "♥ Liked"
    #If B4A
    B4XPages.MainPage.ShowToast("Liked!", False)
    #End If
End Sub

Private Sub btnShare_Click(oTag As Object)
    #If B4A
    B4XPages.MainPage.ShowToast("Share triggered", False)
    #End If
End Sub

Private Sub ibBell_Click(oTag As Object)
    #If B4A
    B4XPages.MainPage.ShowToast("Notifications tapped", False)
    #End If
End Sub

Private Sub ibSettings_Click(oTag As Object)
    #If B4A
    B4XPages.MainPage.ShowToast("Settings tapped", False)
    #End If
End Sub

#End Region
