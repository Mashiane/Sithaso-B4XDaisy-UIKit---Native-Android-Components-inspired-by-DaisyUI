B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@

#Region Events
    #Event: Back (Tag As Object)
    #Event: FabClick (Tag As Object)
    #Event: DockClick (ItemId As String)
#End Region

#DesignerProperty: Key: NavbarHeight, DisplayName: Navbar Height, FieldType: Int, DefaultValue: 56, Description: Top navbar height in dip.
#DesignerProperty: Key: HasNavbar, DisplayName: Has Navbar, FieldType: Boolean, DefaultValue: True, Description: Show top navbar.
#DesignerProperty: Key: Title, DisplayName: Title, FieldType: String, DefaultValue: Title, Description: Top navbar title.
#DesignerProperty: Key: Variant, DisplayName: Variant, FieldType: String, DefaultValue: base-100, List: base-100|neutral|primary|secondary|accent|info|success|warning|error, Description: Navbar color variant.
#DesignerProperty: Key: WithBackNavigation, DisplayName: Back Navigation, FieldType: Boolean, DefaultValue: False, Description: Show back navigation button.
#DesignerProperty: Key: BottomBarHeight, DisplayName: Bottom Bar Height, FieldType: Int, DefaultValue: 64, Description: Bottom dock / bar height in dip.
#DesignerProperty: Key: HasBottomBar, DisplayName: Has Bottom Bar, FieldType: Boolean, DefaultValue: False, Description: Show bottom dock / bar.
#DesignerProperty: Key: HasFab, DisplayName: Has FAB, FieldType: Boolean, DefaultValue: False, Description: Show floating action button.
#DesignerProperty: Key: FabSize, DisplayName: FAB Size, FieldType: Int, DefaultValue: 56, Description: Floating action button size in dip.
#DesignerProperty: Key: FabMargin, DisplayName: FAB Margin, FieldType: Int, DefaultValue: 16, Description: Floating action button margin from corner in dip.
#DesignerProperty: Key: BodyPadding, DisplayName: Body Padding, FieldType: Int, DefaultValue: 16, Description: Padding around scrollable body column in dip.
#DesignerProperty: Key: BodySpacing, DisplayName: Body Spacing, FieldType: Int, DefaultValue: 12, Description: Vertical spacing between body elements in dip.

'/**
' * @module B4XDaisyScaffold
' * @description
' * Comprehensive screen scaffolding architecture for B4XDaisyUIKit on B4A.
' * Inspired by Flutter & DeclarativeUI Scaffold, provides 4 coordinated slots:
' * 1. Edge-to-edge Root container management.
' * 2. Top App Bar (B4XDaisyNavbar) pinned with automatic back navigation and theme variants.
' * 3. Auto-scrolling zero-math Body hosting a native LinearLayout (B4XDaisyColumn).
' * 4. Bottom Dock / Navigation bar (B4XDaisyDock) anchored to screen bottom.
' * 5. Floating Action Button (B4XDaisyFab) canonical bottom-end placement & elevation.
' */
#IgnoreWarnings:12,9
Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallBack As Object
    Private mEventName As String
    Private mTag As Object

    Private mRoot As B4XView

    ' Top Slot (Navbar)
    Private mNavbar As B4XDaisyNavbar
    Private mbHasNavbar As Boolean = True
    Private miNavbarHeight As Int = 56dip
    Private msNavbarTitle As String = ""
    Private msNavbarSubtitle As String = ""
    Private msNavbarVariant As String = "base-100"
    Private mbNavbarBackVisible As Boolean = False
    Private mCustomNavbar As Object = Null

    ' Bottom Slot (Dock / BottomBar)
    Private mBottomBar As Object = Null
    Private mBottomBarView As B4XView
    Private mbHasBottomBar As Boolean = False
    Private miBottomBarHeight As Int = 64dip

    ' Body Slot (Auto-Scrolling Column)
    Private mBodyColumn As B4XDaisyColumn
    Private mCustomBody As Object = Null
    Private pnlBodyHost As B4XView
    Private miBodyPaddingLeft As Int = 16dip
    Private miBodyPaddingTop As Int = 16dip
    Private miBodyPaddingRight As Int = 16dip
    Private miBodyPaddingBottom As Int = 24dip
    Private miBodySpacing As Int = 12dip

    #If B4A
    Private joScrollView As JavaObject
    #End If

    ' Floating Action Button Slot
    Private mFab As Object = Null
    Private mFabView As B4XView
    Private mbHasFab As Boolean = False
    Private mbFabMounted As Boolean = False
    Private miFabSize As Int = 56dip
    Private miFabMargin As Int = 16dip

    ' State
    Private mbBuilt As Boolean = False
    Private inResize As Boolean = False

    ' Hidden attached staging host for typed pre-mounting of declarative
    ' children (see getStage). Mounting via typed AddToParent calls avoids
    ' JavaObject reflection on B4A classes, which is unreliable.
    Private pnlStage As B4XView
End Sub

Public Sub Initialize(oCallback As Object, sEventName As String) As B4XDaisyScaffold
    mCallBack = oCallback
    mEventName = sEventName
    
    ' Default Navbar setup
    mNavbar.Initialize(Me, "scaffoldNavbar")
    mNavbar.Variant = msNavbarVariant
    mNavbar.BackVisible = mbNavbarBackVisible

    ' Default Body Column setup
    mBodyColumn.Initialize(Me, "scaffoldBodyCol")
    mBodyColumn.Spacing = miBodySpacing
    mBodyColumn.SetPadding(miBodyPaddingLeft, miBodyPaddingTop, miBodyPaddingRight, miBodyPaddingBottom)
    
    Return Me
End Sub

Public Sub DesignerCreateView(oBase As Object, lblText As Label, mProps As Map)
    mBase = oBase
    If mTag = Null Then mTag = mBase.Tag
    mBase.Tag = Me
    mBase.Color = xui.Color_Transparent
    mRoot = mBase
    EnsureStage
    ApplyDesignerProps(mProps)
    Build
End Sub

Private Sub ApplyDesignerProps(mProps As Map)
    Try
        miNavbarHeight = mProps.GetDefault("NavbarHeight", 56) * 1dip
        mbHasNavbar = mProps.GetDefault("HasNavbar", True)
        msNavbarTitle = mProps.GetDefault("Title", "")
        msNavbarVariant = mProps.GetDefault("Variant", "base-100")
        mbNavbarBackVisible = mProps.GetDefault("WithBackNavigation", False)
        
        miBottomBarHeight = mProps.GetDefault("BottomBarHeight", 64) * 1dip
        mbHasBottomBar = mProps.GetDefault("HasBottomBar", False)
        
        mbHasFab = mProps.GetDefault("HasFab", False)
        miFabSize = mProps.GetDefault("FabSize", 56) * 1dip
        miFabMargin = mProps.GetDefault("FabMargin", 16) * 1dip
        
        Dim iPad As Int = mProps.GetDefault("BodyPadding", 16) * 1dip
        miBodyPaddingLeft = iPad
        miBodyPaddingTop = iPad
        miBodyPaddingRight = iPad
        miBodyPaddingBottom = iPad
        
        miBodySpacing = mProps.GetDefault("BodySpacing", 12) * 1dip
        
        If mNavbar.IsInitialized Then
            mNavbar.Title = msNavbarTitle
            mNavbar.Variant = msNavbarVariant
            mNavbar.BackVisible = mbNavbarBackVisible
        End If
        If mBodyColumn.IsInitialized Then
            mBodyColumn.Spacing = miBodySpacing
            mBodyColumn.SetPadding(miBodyPaddingLeft, miBodyPaddingTop, miBodyPaddingRight, miBodyPaddingBottom)
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ApplyDesignerProps: " & LastException.Message)
    End Try
End Sub

''' <summary>
''' Binds the Scaffold to an existing parent container (such as Root in B4XPage_Created).
''' Also creates the hidden attached staging host (see getStage).
''' </summary>
Public Sub Create(vParent As B4XView) As B4XDaisyScaffold
    mRoot = vParent
    mBase = vParent
    EnsureStage
    Return Me
End Sub

''' <summary>
''' Attaches the Scaffold into a specific region of a parent container.
''' </summary>
Public Sub AddToParent(vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int) As B4XDaisyScaffold
    mBase = xui.CreatePanel(mEventName)
    mBase.Tag = Me
    vParent.AddView(mBase, iLeft, iTop, iWidth, iHeight)
    mRoot = mBase
    EnsureStage
    Return Me
End Sub

''' <summary>
''' Hidden, attached staging host for typed pre-mounting of declarative children.
''' Pattern: component.AddToParent(scaffold.Stage, ...) with a direct typed call,
''' then pass component.View into BodyColumn/Row. The column/row re-parents the
''' already-initialized view without any reflection on B4A classes.
''' The stage is zero-sized and invisible, so pre-mounted views never flash.
''' </summary>
Public Sub getStage As B4XView
    EnsureStage
    Return pnlStage
End Sub

Private Sub EnsureStage
    If pnlStage.IsInitialized Then Return
    If mRoot.IsInitialized = False Then Return
    Try
        pnlStage = xui.CreatePanel("scaffoldStage")
        pnlStage.Color = xui.Color_Transparent
        pnlStage.Visible = False
        mRoot.AddView(pnlStage, 0, 0, 1dip, 1dip)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.EnsureStage: " & LastException.Message)
    End Try
End Sub

#If B4A
' Mounts an unmounted bar/fab component via the MountDeclarative convention
' (CallSub3-compatible: no JavaObject reflection on B4A classes).
' Returns the mounted view, or uninitialized when unavailable.
Private Sub TryMountRemote(oComp As Object, iW As Int) As B4XView
    Dim empty As B4XView
    Try
        If oComp = Null Then Return empty
        If SubExists(oComp, "MountDeclarative") = False Then Return empty
        EnsureStage
        If pnlStage.IsInitialized = False Then Return empty
        Dim oV As Object = CallSub3(oComp, "MountDeclarative", pnlStage, iW)
        If oV <> Null Then
            Dim vB As B4XView = oV
            If vB.IsInitialized Then Return vB
        End If
    Catch
        Dim sCT As String = "?"
        Try
            sCT = GetType(oComp)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.TryMountRemote: " & LastException.Message)
        End Try
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.TryMountRemote(" & sCT & "): " & LastException.Message)
    End Try
    Return empty
End Sub
#End If

#Region Top Bar Slot (Navbar)

Public Sub Title(sTitle As String) As B4XDaisyScaffold
    msNavbarTitle = sTitle
    If mNavbar.IsInitialized Then mNavbar.Title = sTitle
    Return Me
End Sub

Public Sub Subtitle(sSubtitle As String) As B4XDaisyScaffold
    msNavbarSubtitle = sSubtitle
    Return Me
End Sub

Public Sub Variant(sVariant As String) As B4XDaisyScaffold
    msNavbarVariant = sVariant
    If mNavbar.IsInitialized Then mNavbar.Variant = sVariant
    Return Me
End Sub

Public Sub WithBackNavigation(bShowBack As Boolean) As B4XDaisyScaffold
    mbNavbarBackVisible = bShowBack
    If mNavbar.IsInitialized Then mNavbar.BackVisible = bShowBack
    Return Me
End Sub

Public Sub NavbarHeight(iHeightDip As Int) As B4XDaisyScaffold
    miNavbarHeight = iHeightDip
    Return Me
End Sub

Public Sub HasNavbar(bShow As Boolean) As B4XDaisyScaffold
    mbHasNavbar = bShow
    Return Me
End Sub

Public Sub TopBar(oBar As Object) As B4XDaisyScaffold
    mCustomNavbar = oBar
    mbHasNavbar = (oBar <> Null)
    Return Me
End Sub

Public Sub getNavbar As B4XDaisyNavbar
    Return mNavbar
End Sub

#End Region

#Region Bottom Bar Slot (Dock)

Public Sub BottomBar(oBar As Object, iHeightDip As Int) As B4XDaisyScaffold
    mBottomBar = oBar
    mbHasBottomBar = (oBar <> Null)
    If iHeightDip > 0 Then miBottomBarHeight = iHeightDip
    Return Me
End Sub

Public Sub BottomDock(dock As B4XDaisyDock) As B4XDaisyScaffold
    Return BottomBar(dock, 64dip)
End Sub

''' <summary>
''' Bottom-bar slot using a pre-mounted view plus its owner object.
''' Preferred over BottomDock/BottomBar: mount the dock first with a typed
''' dock.AddToParent(scaffold.Stage, ...) call, then hand over dock.View and
''' the dock itself (used for Base_Resize callbacks). Avoids reflection.
''' </summary>
Public Sub BottomDockView(vBar As B4XView, oDock As Object, iHeightDip As Int) As B4XDaisyScaffold
    mBottomBarView = vBar
    mBottomBar = oDock
    mbHasBottomBar = (vBar.IsInitialized And oDock <> Null)
    If iHeightDip > 0 Then miBottomBarHeight = iHeightDip
    Return Me
End Sub

Public Sub BottomBarHeight(iHeightDip As Int) As B4XDaisyScaffold
    miBottomBarHeight = iHeightDip
    Return Me
End Sub

Public Sub HasBottomBar(bShow As Boolean) As B4XDaisyScaffold
    mbHasBottomBar = bShow
    Return Me
End Sub

#End Region

#Region Body Slot (Auto-Scrolling Column)

Public Sub getBodyColumn As B4XDaisyColumn
    Return mBodyColumn
End Sub

Public Sub Body(oContent As Object) As B4XDaisyScaffold
    mCustomBody = oContent
    Return Me
End Sub

Public Sub PagePadding(iLeftDip As Int, iTopDip As Int, iRightDip As Int, iBottomDip As Int) As B4XDaisyScaffold
    miBodyPaddingLeft = iLeftDip
    miBodyPaddingTop = iTopDip
    miBodyPaddingRight = iRightDip
    miBodyPaddingBottom = iBottomDip
    If mBodyColumn.IsInitialized Then
        mBodyColumn.SetPadding(iLeftDip, iTopDip, iRightDip, iBottomDip)
    End If
    Return Me
End Sub

Public Sub BodyPadding(iPaddingDip As Int) As B4XDaisyScaffold
    Return PagePadding(iPaddingDip, iPaddingDip, iPaddingDip, iPaddingDip)
End Sub

Public Sub Spacing(iSpacingDip As Int) As B4XDaisyScaffold
    miBodySpacing = iSpacingDip
    If mBodyColumn.IsInitialized Then
        mBodyColumn.Spacing = iSpacingDip
    End If
    Return Me
End Sub

Public Sub Clear
    If mBodyColumn.IsInitialized Then mBodyColumn.Clear
End Sub

''' <summary>
''' Number of native children currently hosted in the body column.
''' Useful to verify declarative content actually mounted (0 = empty body).
''' </summary>
Public Sub getBodyChildCount As Int
    If mBodyColumn.IsInitialized Then Return mBodyColumn.ChildCount
    Return 0
End Sub

#End Region

#Region FAB Slot

Public Sub FAB(oFab As Object) As B4XDaisyScaffold
    mFab = oFab
    mbHasFab = (oFab <> Null)
    If mbBuilt Then MountFab
    Return Me
End Sub

''' <summary>
''' FAB slot using a pre-mounted view plus its owner object.
''' Preferred over FAB(oFab): mount first with a typed
''' fab.AddToParent(scaffold.Stage, ...) call, then hand over fab.View and
''' the fab itself (used for placement/resize callbacks). Avoids reflection.
''' </summary>
Public Sub FABView(vFab As B4XView, oFab As Object) As B4XDaisyScaffold
    mFabView = vFab
    mFab = oFab
    mbHasFab = (vFab.IsInitialized And oFab <> Null)
    If mbBuilt Then MountFab
    Return Me
End Sub

Public Sub FabSize(iSizeDip As Int) As B4XDaisyScaffold
    miFabSize = iSizeDip
    Return Me
End Sub

Public Sub FabMargin(iMarginDip As Int) As B4XDaisyScaffold
    miFabMargin = iMarginDip
    Return Me
End Sub

Public Sub HasFab(bShow As Boolean) As B4XDaisyScaffold
    mbHasFab = bShow
    Return Me
End Sub

#End Region

#Region Assembly and Mounting

Public Sub Build As B4XView
    EnsureMounted
    MountFab
    Return mRoot
End Sub

Private Sub EnsureMounted
    If mbBuilt Then Return
    mbBuilt = True
    
    If mRoot.IsInitialized = False Then Return
    
    Dim iScreenW As Int = mRoot.Width
    Dim iScreenH As Int = mRoot.Height
    #If B4A
    If iScreenW <= 0 Then iScreenW = 100%x
    If iScreenH <= 0 Then iScreenH = 100%y
    #End If
    
    ' 1. Top Navbar Slot
    Dim iTopY As Int = 0
    If mbHasNavbar Then
        If mCustomNavbar <> Null Then
            Dim vCustomNav As B4XView = ExtractNativeB4XView(mCustomNavbar)
            If vCustomNav <> Null Then
                If vCustomNav.Parent.IsInitialized Then vCustomNav.RemoveViewFromParent
                mRoot.AddView(vCustomNav, 0, 0, iScreenW, miNavbarHeight)
                vCustomNav.BringToFront
            End If
        Else
            mNavbar.AddToParent(mRoot, 0, 0, iScreenW, miNavbarHeight)
            mNavbar.Title = msNavbarTitle
            mNavbar.Variant = msNavbarVariant
            mNavbar.BackVisible = mbNavbarBackVisible
            mNavbar.View.BringToFront
        End If
        iTopY = miNavbarHeight
    End If
    
    ' 2. Bottom Bar / Dock Slot
    Dim iBottomH As Int = 0
    If mbHasBottomBar And (mBottomBar <> Null Or mBottomBarView.IsInitialized) Then
        iBottomH = miBottomBarHeight
        Dim iBottomY As Int = iScreenH - iBottomH
        Dim vBottom As B4XView = mBottomBarView
        If vBottom.IsInitialized = False Then
            vBottom = ExtractNativeB4XView(mBottomBar)
        End If
        #If B4A
        If vBottom.IsInitialized = False And mBottomBar <> Null Then
            vBottom = TryMountRemote(mBottomBar, iScreenW)
        End If
        #End If
        If vBottom.IsInitialized Then
            If vBottom.Parent.IsInitialized Then vBottom.RemoveViewFromParent
            mRoot.AddView(vBottom, 0, iBottomY, iScreenW, iBottomH)
            If mBottomBar <> Null And SubExists(mBottomBar, "Base_Resize") Then
                Try
                    CallSub3(mBottomBar, "Base_Resize", iScreenW, iBottomH)
                Catch
                    If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold bottom Base_Resize: " & LastException.Message)
                End Try
            End If
            vBottom.BringToFront
        Else
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold: bottom bar view not available")
        End If
    End If
    
    ' 3. Scrollable Body Slot
    Dim iBodyH As Int = iScreenH - iTopY - iBottomH
    If iBodyH < 0 Then iBodyH = 0
    
    If mCustomBody <> Null Then
        Dim vCustomBody As B4XView = ExtractNativeB4XView(mCustomBody)
        If vCustomBody <> Null Then
            If vCustomBody.Parent.IsInitialized Then vCustomBody.RemoveViewFromParent
            mRoot.AddView(vCustomBody, 0, iTopY, iScreenW, iBodyH)
        End If
    Else
        ' Auto-scrolling Body Column.
        ' NOTE: The ScrollView and LinearLayout are handled purely in
        ' JavaObject-land. Do NOT convert them to View/B4XView
        ' (Dim v As View = javaObject throws ClassCastException at runtime
        ' and leaves the body empty while the navbar still shows).
        pnlBodyHost = xui.CreatePanel("")
        pnlBodyHost.Color = xui.Color_Transparent
        mRoot.AddView(pnlBodyHost, 0, iTopY, iScreenW, iBodyH)
        pnlBodyHost.SendToBack
        
        #If B4A
        Try
            Dim joContext As JavaObject
            joContext.InitializeContext
            joScrollView.InitializeNewInstance("android.widget.ScrollView", Array(joContext))
            joScrollView.RunMethod("setFillViewport", Array(True))
            
            Dim joHost As JavaObject = pnlBodyHost
            Dim joScrollLp As JavaObject
            joScrollLp.InitializeNewInstance("android.widget.FrameLayout$LayoutParams", Array(iScreenW, iBodyH))
            joHost.RunMethod("addView", Array(joScrollView, joScrollLp))
            
            ' Attach native LinearLayout from mBodyColumn directly to joScrollView
            Dim joColLayout As JavaObject = mBodyColumn.NativeLayout
            If joColLayout.IsInitialized Then
                Dim joParent As JavaObject = joColLayout.RunMethod("getParent", Null)
                If joParent.IsInitialized Then
                    joParent.RunMethod("removeView", Array(joColLayout))
                End If
                Dim joColParams As JavaObject
                joColParams.InitializeNewInstance("android.widget.FrameLayout$LayoutParams", Array(-1, -2))
                joScrollView.RunMethod("addView", Array(joColLayout, joColParams))
            Else
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.EnsureMounted: BodyColumn NativeLayout not initialized")
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.EnsureMounted body: " & LastException.Message)
        End Try
        #End If
    End If

    ' 3b. Reflow body children to the measured width. B4A leaf views keep
    ' their staged sizes, so every component is explicitly resized here.
    Try
        mBodyColumn.Reflow(iScreenW)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold body Reflow: " & LastException.Message)
    End Try
    
    ' 4. Floating Action Button
    MountFab
End Sub

Private Sub MountFab
    If mbHasFab = False Then Return
    If mFab = Null And mFabView.IsInitialized = False Then Return
    If mbFabMounted Then Return
    mbFabMounted = True
    
    Dim iScreenW As Int = mRoot.Width
    Dim iScreenH As Int = mRoot.Height
    #If B4A
    If iScreenW <= 0 Then iScreenW = 100%x
    If iScreenH <= 0 Then iScreenH = 100%y
    #End If
    
    Dim iBottomH As Int = 0
    If mbHasBottomBar Then iBottomH = miBottomBarHeight
    
    Dim iFabX As Int = iScreenW - miFabSize - miFabMargin
    Dim iFabY As Int = iScreenH - iBottomH - miFabSize - miFabMargin
    
    If mFab <> Null And SubExists(mFab, "setPlacementMode") Then
        Try
            CallSub2(mFab, "setPlacementMode", "manual")
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.MountFab placement: " & LastException.Message)
        End Try
    End If
    
    Dim vFab As B4XView = mFabView
    If vFab.IsInitialized = False Then
        vFab = ExtractNativeB4XView(mFab)
    End If
    #If B4A
    If vFab.IsInitialized = False And mFab <> Null Then
        vFab = TryMountRemote(mFab, miFabSize)
    End If
    #End If
    If vFab.IsInitialized Then
        If vFab.Parent.IsInitialized Then vFab.RemoveViewFromParent
        mRoot.AddView(vFab, iFabX, iFabY, miFabSize, miFabSize)
        If mFab <> Null And SubExists(mFab, "Base_Resize") Then
            Try
                CallSub3(mFab, "Base_Resize", miFabSize, miFabSize)
            Catch
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.MountFab resize: " & LastException.Message)
            End Try
        End If
        vFab.BringToFront
    Else
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold: FAB view not available")
    End If
End Sub

Public Sub Resize(iWidth As Int, iHeight As Int)
    If inResize Then Return
    inResize = True
    Try
        If mRoot.IsInitialized = False Then
            inResize = False
            Return
        End If
        
        ' 1. Relayout Navbar
        Dim iTopY As Int = 0
        If mbHasNavbar Then
            If mCustomNavbar <> Null Then
                Dim vNav As B4XView = ExtractNativeB4XView(mCustomNavbar)
                If vNav <> Null Then vNav.SetLayoutAnimated(0, 0, 0, iWidth, miNavbarHeight)
            Else If mNavbar.IsInitialized Then
                mNavbar.SetLayoutAnimated(0, 0, 0, iWidth, miNavbarHeight)
            End If
            iTopY = miNavbarHeight
        End If
        
        ' 2. Relayout BottomBar
        Dim iBottomH As Int = 0
        If mbHasBottomBar And (mBottomBar <> Null Or mBottomBarView.IsInitialized) Then
            iBottomH = miBottomBarHeight
            Dim iBottomY As Int = iHeight - iBottomH
            Dim vBottom As B4XView = mBottomBarView
            If vBottom.IsInitialized = False Then
                vBottom = ExtractNativeB4XView(mBottomBar)
            End If
            If vBottom <> Null Then vBottom.SetLayoutAnimated(0, 0, iBottomY, iWidth, iBottomH)
            If mBottomBar <> Null And SubExists(mBottomBar, "Base_Resize") Then
                Try
                    CallSub3(mBottomBar, "Base_Resize", iWidth, iBottomH)
                Catch
                    If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.Resize bottom: " & LastException.Message)
                End Try
            End If
        End If
        
        ' 3. Relayout Body
        Dim iBodyH As Int = iHeight - iTopY - iBottomH
        If iBodyH < 0 Then iBodyH = 0
        
        If mCustomBody <> Null Then
            Dim vCustomBody As B4XView = ExtractNativeB4XView(mCustomBody)
            If vCustomBody <> Null Then vCustomBody.SetLayoutAnimated(0, 0, iTopY, iWidth, iBodyH)
        Else If pnlBodyHost.IsInitialized Then
            pnlBodyHost.SetLayoutAnimated(0, 0, iTopY, iWidth, iBodyH)
            #If B4A
            If joScrollView.IsInitialized Then
                Try
                    Dim joLpR As JavaObject
                    joLpR.InitializeNewInstance("android.widget.FrameLayout$LayoutParams", Array(iWidth, iBodyH))
                    joScrollView.RunMethod("setLayoutParams", Array(joLpR))
                    joScrollView.RunMethod("requestLayout", Null)
                Catch
                    If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.Resize scroll: " & LastException.Message)
                End Try
            End If
            #End If
            Try
                mBodyColumn.Reflow(iWidth)
            Catch
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.Resize body Reflow: " & LastException.Message)
            End Try
        End If
        
        ' 4. Relayout FAB
        If mbHasFab And (mFab <> Null Or mFabView.IsInitialized) Then
            Dim vFab As B4XView = mFabView
            If vFab.IsInitialized = False Then
                vFab = ExtractNativeB4XView(mFab)
            End If
            If vFab <> Null Then
                Dim iFabX As Int = iWidth - miFabSize - miFabMargin
                Dim iFabY As Int = iHeight - iBottomH - miFabSize - miFabMargin
                vFab.SetLayoutAnimated(0, iFabX, iFabY, miFabSize, miFabSize)
                vFab.BringToFront
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.Resize: " & LastException.Message)
    End Try
    inResize = False
End Sub

Public Sub IME_HeightChanged(iNewHeight As Int, iOldHeight As Int)
    Resize(mRoot.Width, iNewHeight)
End Sub

#End Region

Private Sub GetBaseView(oChild As Object) As B4XView
    Return ExtractNativeB4XView(oChild)
End Sub

Private Sub HasBaseView(oChild As Object) As Boolean
    Dim vBase As B4XView = ExtractNativeB4XView(oChild)
    Return vBase <> Null And vBase.IsInitialized
End Sub

#If B4A
Private Sub GetNativeViewFromCustomView(oCustomView As Object) As View
    If oCustomView = Null Then Return Null
    Try
        Dim joCV As JavaObject = oCustomView
        Dim oBaseObj As Object = Null
        Try
            oBaseObj = joCV.GetField("_mbase")
        Catch
            Try
                oBaseObj = joCV.GetField("mBase")
            Catch
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.GetNativeViewFromCustomView: " & LastException.Message)
            End Try
        End Try
        If oBaseObj <> Null Then
            If oBaseObj Is View Then
                Dim vwDirect As View = oBaseObj
                If vwDirect.IsInitialized Then Return vwDirect
            Else
                Dim sBaseType As String = GetType(oBaseObj)
                If sBaseType.Contains("B4XViewWrapper") Then
                    Dim joWrap As JavaObject = oBaseObj
                    Dim oInner As Object = joWrap.RunMethod("getObject", Null)
                    If oInner <> Null And oInner Is View Then
                        Dim vwInner As View = oInner
                        If vwInner.IsInitialized Then Return vwInner
                    End If
                End If
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.GetNativeViewFromCustomView: " & LastException.Message)
    End Try
    Return Null
End Sub

Private Sub ExtractNativeView(oChild As Object) As View
    If oChild = Null Then Return Null
    
    ' 1. A raw native android.view.View passes through untouched.
    ' A B4XView wrapper must NOT take this branch (it is not a raw view);
    ' it is unwrapped in step 2 below.
    If oChild Is View Then
        Dim sT1 As String = ""
        Try
            sT1 = GetType(oChild)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView: " & LastException.Message)
        End Try
        If sT1.Contains("B4XView") = False Then
            Dim vwNative As View = oChild
            If vwNative.IsInitialized Then Return vwNative
        End If
    End If
    
    ' 2. Check if oChild is an unwrapped B4XViewWrapper
    Dim sChildType As String = ""
    Try
        sChildType = GetType(oChild)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView: " & LastException.Message)
    End Try
    If sChildType.Contains("B4XViewWrapper") Then
        Try
            Dim joWrap As JavaObject = oChild
            Dim oInner As Object = joWrap.RunMethod("getObject", Null)
            If oInner <> Null And oInner Is View Then
                Dim vwInner As View = oInner
                If vwInner.IsInitialized Then Return vwInner
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView B4XView unwrap: " & LastException.Message)
        End Try
        Return Null
    End If
    
    ' 3. Check if oChild has getNativeLayout (e.g. B4XDaisyRow, B4XDaisyColumn)
    If SubExists(oChild, "getNativeLayout") Then
        Try
            Dim joNL As JavaObject = CallSub(oChild, "getNativeLayout")
            If joNL <> Null And joNL.IsInitialized Then
                Dim vwNL As View = joNL
                If vwNL.IsInitialized Then Return vwNL
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView (getNativeLayout): " & LastException.Message)
        End Try
    End If
    
    ' 4. Check if mBase is already initialized on custom view
    Dim vwFromCV As View = GetNativeViewFromCustomView(oChild)
    If vwFromCV.IsInitialized Then Return vwFromCV
    
    ' 5. Auto-materialize unmounted component via AddToParent
    If SubExists(oChild, "AddToParent") Then
        Try
            Dim pnlDummy As B4XView = xui.CreatePanel("")
            pnlDummy.SetLayoutAnimated(0, 0, 0, 100%x, 100%y)
            Dim joTarget As JavaObject = oChild
            joTarget.RunMethod("_addtoparent", Array(pnlDummy, 0, 0, 100%x, 48dip))
            
            Dim vwAfterAdd As View = GetNativeViewFromCustomView(oChild)
            If vwAfterAdd.IsInitialized Then
                DetachChildFromParent(vwAfterAdd)
                Return vwAfterAdd
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView AddToParent(" & GetType(oChild) & "): " & LastException.Message)
        End Try
    End If
    
    ' 6. Auto-materialize unmounted component via DesignerCreateView
    If SubExists(oChild, "DesignerCreateView") Then
        Try
            Dim pnlBase As B4XView = xui.CreatePanel("")
            pnlBase.SetLayoutAnimated(0, 0, 0, 100%x, 48dip)
            
            Dim lblDummy As Label
            lblDummy.Initialize("")
            Dim mEmptyProps As Map
            mEmptyProps.Initialize
            
            Dim joCV As JavaObject = oChild
            joCV.RunMethod("_designercreateview", Array(pnlBase, lblDummy, mEmptyProps))
            
            Dim vwAfterDCV As View = GetNativeViewFromCustomView(oChild)
            If vwAfterDCV.IsInitialized Then
                DetachChildFromParent(vwAfterDCV)
                Return vwAfterDCV
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView DesignerCreateView(" & GetType(oChild) & "): " & LastException.Message)
        End Try
    End If
    
    ' 7. Check getView method if present
    If SubExists(oChild, "getView") Then
        Try
            Dim oViewObj As Object = CallSub(oChild, "getView")
            If oViewObj <> Null Then
                If oViewObj Is View Then
                    Dim vwFromMethod As View = oViewObj
                    Return vwFromMethod
                Else
                    Dim sViewType As String = GetType(oViewObj)
                    If sViewType.Contains("B4XViewWrapper") Then
                        Dim joMethodWrap As JavaObject = oViewObj
                        Dim oMethodInner As Object = joMethodWrap.RunMethod("getObject", Null)
                        If oMethodInner <> Null And oMethodInner Is View Then
                            Dim vwMethodInner As View = oMethodInner
                            Return vwMethodInner
                        End If
                    End If
                End If
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.ExtractNativeView (getView): " & LastException.Message)
        End Try
    End If
    #End If
    
    Return Null
End Sub

#If B4A
Private Sub DetachChildFromParent(vChild As View)
    If vChild.IsInitialized = False Then Return
    Try
        Dim joChild As JavaObject = vChild
        Dim joParent As JavaObject = joChild.RunMethod("getParent", Null)
        If joParent.IsInitialized Then
            joParent.RunMethod("removeView", Array(vChild))
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.DetachChildFromParent: " & LastException.Message)
    End Try
End Sub
#End If

Private Sub ExtractNativeB4XView(oChild As Object) As B4XView
    Dim empty As B4XView
    If oChild = Null Then Return empty
    #If B4A
    Dim vw As View = ExtractNativeView(oChild)
    If vw.IsInitialized Then
        Dim vBx As B4XView = vw
        Return vBx
    End If
    #End If
    Return empty
End Sub

#If B4A
Private Sub DisallowParentIntercept(iAction As Int)
    If iAction = 0 Or iAction = 2 Then ' ACTION_DOWN or ACTION_MOVE
        Dim joCurrent As JavaObject = mBase
        Do While joCurrent.IsInitialized
            Dim joParentView As JavaObject
            Try
                joParentView = joCurrent.RunMethod("getParent", Null)
            Catch
                Exit
            End Try
            If joParentView.IsInitialized = False Then Exit
            Try
                joParentView.RunMethod("requestDisallowInterceptTouchEvent", Array(True))
            Catch
            End Try
            Try
                Dim sParentClass As String = GetType(joParentView)
                If sParentClass.Contains("ViewRootImpl") Then Exit
            Catch
                Exit
            End Try
            joCurrent = joParentView
        Loop
    End If
End Sub
#End If

#End Region

#Region Internal Event Dispatchers

Private Sub scaffoldNavbar_Back(oTag As Object)
    If SubExists(mCallBack, mEventName & "_Back") Then
        CallSub2(mCallBack, mEventName & "_Back", oTag)
    Else
        ' Default behavior: Pop top page if using B4XPages
        Try
            B4XPages.ClosePage(B4XPages.GetManager.GetTopPage.B4XPage)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyScaffold.scaffoldNavbar_Back: " & LastException.Message)
        End Try
    End If
End Sub

Public Sub getRoot As B4XView
    EnsureMounted
    Return mRoot
End Sub

Public Sub getView As B4XView
    Return getRoot
End Sub

Public Sub getTag As Object
    Return mTag
End Sub

Public Sub setTag(oTag As Object)
    mTag = oTag
End Sub

#End Region
