B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@

#Region Events
    #Event: Click
    #Event: LongClick
#End Region

#DesignerProperty: Key: Spacing, DisplayName: Item Spacing, FieldType: Int, DefaultValue: 12, Description: Vertical spacing between child elements in dip.
#DesignerProperty: Key: PaddingLeft, DisplayName: Padding Left, FieldType: Int, DefaultValue: 0, Description: Left padding in dip.
#DesignerProperty: Key: PaddingTop, DisplayName: Padding Top, FieldType: Int, DefaultValue: 0, Description: Top padding in dip.
#DesignerProperty: Key: PaddingRight, DisplayName: Padding Right, FieldType: Int, DefaultValue: 0, Description: Right padding in dip.
#DesignerProperty: Key: PaddingBottom, DisplayName: Padding Bottom, FieldType: Int, DefaultValue: 0, Description: Bottom padding in dip.
#DesignerProperty: Key: HorizontalAlignment, DisplayName: Horizontal Alignment, FieldType: String, DefaultValue: Start, List: Start|Center|End, Description: Horizontal gravity alignment.
#DesignerProperty: Key: VerticalAlignment, DisplayName: Vertical Alignment, FieldType: String, DefaultValue: Top, List: Top|Center|Bottom, Description: Vertical gravity alignment.
#DesignerProperty: Key: BackgroundColor, DisplayName: Background Color, FieldType: Color, DefaultValue: 0x00000000, Description: Background color.

'/**
' * @module B4XDaisyColumn
' * @description
' * Declarative vertical auto-layout container for B4XDaisyUIKit on B4A.
' * Powered by native Android LinearLayout (vertical) with automatic child spacing,
' * dynamic responsive reflow, zero-coordinate calculation, and parent scroll touch safety.
' */
#IgnoreWarnings:12,9
Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallBack As Object
    Private mEventName As String
    Private mTag As Object

    ' Layout properties
    Private miSpacing As Int = 12dip
    Private miPaddingLeft As Int = 0dip
    Private miPaddingTop As Int = 0dip
    Private miPaddingRight As Int = 0dip
    Private miPaddingBottom As Int = 0dip
    Private msHorizontalAlignment As String = "Start"
    Private msVerticalAlignment As String = "Top"
    Private miBackgroundColor As Int = 0
    ' Staging host injected by a parent container (or resolved from the
    ' Scaffold callback). Used for internal declarative mounting.
    Private mStaging As B4XView

    #If B4A
    Private joLayout As JavaObject
    ' Parallel registries for the Reflow pass (same order as native children).
    Private lstChildObjs As List
    Private lstChildViews As List
    Private lstLeafViews As List
    ' Children stashed while no staging host is available (replayed on setStaging).
    Private lstPending As List
    #End If
End Sub

Public Sub Initialize(oCallback As Object, sEventName As String)
    mCallBack = oCallback
    mEventName = sEventName
End Sub

Public Sub DesignerCreateView(oBase As Object, lblText As Label, mProps As Map)
    mBase = oBase
    If mTag = Null Then mTag = mBase.Tag
    mBase.Tag = Me
    mBase.Color = xui.Color_Transparent
    ApplyDesignerProps(mProps)
    #If B4A
    EnsureNativeLayout
    #End If
End Sub

Private Sub ApplyDesignerProps(mProps As Map)
    Try
        miSpacing = mProps.GetDefault("Spacing", 12) * 1dip
        miPaddingLeft = mProps.GetDefault("PaddingLeft", 0) * 1dip
        miPaddingTop = mProps.GetDefault("PaddingTop", 0) * 1dip
        miPaddingRight = mProps.GetDefault("PaddingRight", 0) * 1dip
        miPaddingBottom = mProps.GetDefault("PaddingBottom", 0) * 1dip
        msHorizontalAlignment = mProps.GetDefault("HorizontalAlignment", "Start")
        msVerticalAlignment = mProps.GetDefault("VerticalAlignment", "Top")
        miBackgroundColor = mProps.GetDefault("BackgroundColor", 0)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ApplyDesignerProps: " & LastException.Message)
    End Try
End Sub

Public Sub AddToParent(vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int)
    mBase = xui.CreatePanel(mEventName)
    mBase.Tag = Me
    vParent.AddView(mBase, iLeft, iTop, iWidth, iHeight)
    #If B4A
    EnsureNativeLayout
    #End If
End Sub

#If B4A
Private Sub EnsureNativeLayout
    If joLayout.IsInitialized Then Return
    Try
        Dim joContext As JavaObject
        joContext.InitializeContext
        joLayout.InitializeNewInstance("android.widget.LinearLayout", Array(joContext))
        joLayout.RunMethod("setOrientation", Array(1)) ' 1 = VERTICAL
        
        Dim joParams As JavaObject
        joParams.InitializeNewInstance("android.widget.FrameLayout$LayoutParams", Array(-1, -1))
        
        If mBase.IsInitialized Then
            Dim vwBase As View = mBase
            Dim joBase As JavaObject = vwBase
            joBase.RunMethod("addView", Array(joLayout, joParams))
        End If
        
        ApplyPadding
        ApplyGravity
        If miBackgroundColor <> 0 Then joLayout.RunMethod("setBackgroundColor", Array(miBackgroundColor))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.EnsureNativeLayout: " & LastException.Message)
    End Try
End Sub

Private Sub ApplyPadding
    If joLayout.IsInitialized = False Then Return
    Try
        joLayout.RunMethod("setPadding", Array(miPaddingLeft, miPaddingTop, miPaddingRight, miPaddingBottom))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ApplyPadding: " & LastException.Message)
    End Try
End Sub

Private Sub ApplyGravity
    If joLayout.IsInitialized = False Then Return
    Try
        Dim iGravity As Int = 0
        Dim sV As String = msVerticalAlignment.ToUpperCase
        Dim sH As String = msHorizontalAlignment.ToUpperCase
        
        If sV.Contains("BOTTOM") Then
            iGravity = Bit.Or(iGravity, 80) ' Gravity.BOTTOM
        Else If sV.Contains("CENTER") Then
            iGravity = Bit.Or(iGravity, 16) ' Gravity.CENTER_VERTICAL
        Else
            iGravity = Bit.Or(iGravity, 48) ' Gravity.TOP
        End If
        
        If sH.Contains("CENTER") Then
            iGravity = Bit.Or(iGravity, 1) ' Gravity.CENTER_HORIZONTAL
        Else If sH.Contains("END") Or sH.Contains("RIGHT") Then
            iGravity = Bit.Or(iGravity, 8388613) ' Gravity.END
        Else
            iGravity = Bit.Or(iGravity, 8388611) ' Gravity.START
        End If
        
        joLayout.RunMethod("setGravity", Array(iGravity))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ApplyGravity: " & LastException.Message)
    End Try
End Sub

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
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.GetNativeViewFromCustomView: " & LastException.Message)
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
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.GetNativeViewFromCustomView: " & LastException.Message)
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView: " & LastException.Message)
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
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView: " & LastException.Message)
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView B4XView unwrap: " & LastException.Message)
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView (getNativeLayout): " & LastException.Message)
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
            joTarget.RunMethod("_addtoparent", Array(pnlDummy, 0, 0, 100%x, 0))
            
            Dim vwAfterAdd As View = GetNativeViewFromCustomView(oChild)
            If vwAfterAdd.IsInitialized Then
                DetachChildFromParent(vwAfterAdd)
                Return vwAfterAdd
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView AddToParent(" & GetType(oChild) & "): " & LastException.Message)
        End Try
    End If
    
    ' 6. Auto-materialize unmounted component via DesignerCreateView
    If SubExists(oChild, "DesignerCreateView") Then
        Try
            Dim iH As Int = ResolveChildHeight(oChild, Null)
            If iH <= 0 Then iH = 48dip
            Dim pnlBase As B4XView = xui.CreatePanel("")
            pnlBase.SetLayoutAnimated(0, 0, 0, 100%x, iH)
            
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView DesignerCreateView(" & GetType(oChild) & "): " & LastException.Message)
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ExtractNativeView (getView): " & LastException.Message)
        End Try
    End If
    
    Return Null
End Sub

Private Sub GetBaseView(oChild As Object) As B4XView
    Dim empty As B4XView
    If oChild = Null Then Return empty
    Dim vw As View = ExtractNativeView(oChild)
    If vw.IsInitialized Then
        Dim vBx As B4XView = vw
        Return vBx
    End If
    Return empty
End Sub

Private Sub DetachChildFromParent(vChild As View)
    If vChild.IsInitialized = False Then Return
    Try
        Dim joChild As JavaObject = vChild
        Dim joParent As JavaObject = joChild.RunMethod("getParent", Null)
        If joParent.IsInitialized Then
            joParent.RunMethod("removeView", Array(vChild))
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.DetachChildFromParent: " & LastException.Message)
    End Try
End Sub

Private Sub ResolveChildHeight(oChild As Object, vNative As View) As Int
    Dim iResolvedH As Int = 0
    ' Views carry their own height. Only B4A component objects may go through
    ' the SubExists probing below (SubExists on a View crashes in getComponentBA).
    If oChild <> Null Then
        Try
            Dim sHT As String = GetType(oChild)
            If sHT.Contains("B4XView") Or (oChild Is View) Then
                If vNative.IsInitialized And vNative.Height > 0 Then Return vNative.Height
                Dim vB As B4XView = oChild
                If vB.IsInitialized And vB.Height > 0 Then Return vB.Height
                Return 56dip
            End If
        Catch
            If vNative.IsInitialized And vNative.Height > 0 Then Return vNative.Height
            Return 56dip
        End Try
    End If
    Try
        Dim vwBase As View = GetNativeViewFromCustomView(oChild)
        If vwBase.IsInitialized Then
            If vNative.IsInitialized = False Then vNative = vwBase
            If vwBase.Height > 0 Then iResolvedH = vwBase.Height
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ResolveChildHeight: " & LastException.Message)
    End Try
    
    If iResolvedH <= 0 And SubExists(oChild, "getPreferredHeight") Then
        Try
            Dim oPH As Object = CallSub(oChild, "getPreferredHeight")
            If oPH <> Null Then
                If IsNumber(oPH) Then
                    Dim iPH As Int = oPH
                    If iPH > 0 Then iResolvedH = iPH
                End If
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ResolveChildHeight: " & LastException.Message)
        End Try
    End If
    If iResolvedH <= 0 And SubExists(oChild, "getHeight") Then
        Try
            Dim oH As Object = CallSub(oChild, "getHeight")
            If oH <> Null Then
                If IsNumber(oH) Then
                    Dim iHVal As Int = oH
                    If iHVal > 0 Then iResolvedH = iHVal
                Else
                    Dim sHStr As String = oH
                    Dim iParsedH As Int = B4XDaisyVariants.TailwindSizeToDip(sHStr, 0)
                    If iParsedH > 0 Then iResolvedH = iParsedH
                End If
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ResolveChildHeight: " & LastException.Message)
        End Try
    End If
    
    If iResolvedH <= 0 And SubExists(oChild, "getRowHeight") Then
        Try
            Dim oHRow As Object = CallSub(oChild, "getRowHeight")
            If oHRow <> Null Then
                Dim iHRowVal As Int = oHRow
                If iHRowVal > 0 Then iResolvedH = iHRowVal
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ResolveChildHeight: " & LastException.Message)
        End Try
    End If
    
    If iResolvedH <= 0 And vNative <> Null Then
        Try
            Dim joV As JavaObject = vNative
            Dim joLp As JavaObject = joV.RunMethod("getLayoutParams", Null)
            If joLp.IsInitialized Then
                Dim iLpH As Int = joLp.GetField("height")
                If iLpH > 0 Then iResolvedH = iLpH
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ResolveChildHeight: " & LastException.Message)
        End Try
    End If
    
    If iResolvedH <= 0 And oChild <> Null Then
        Dim sType As String = GetType(oChild).ToLowerCase
        If sType.Contains("input") Then
            iResolvedH = 76dip
        Else If sType.Contains("select") Or sType.Contains("picker") Then
            iResolvedH = 76dip
        Else If sType.Contains("button") Then
            iResolvedH = 48dip
        Else If sType.Contains("filter") Then
            iResolvedH = 68dip
        Else If sType.Contains("toggle") Then
            iResolvedH = 44dip
        Else If sType.Contains("checkbox") Then
            iResolvedH = 40dip
        Else If sType.Contains("row") Then
            iResolvedH = 76dip
        Else
            iResolvedH = 56dip
        End If
    End If
    
    Return iResolvedH
End Sub
#End If

''' <summary>
''' Sets the staging host used for internal declarative mounting.
''' Parent containers inject this when nesting (Column in Column/Row);
''' otherwise it resolves from the Scaffold callback.
''' </summary>
Public Sub setStaging(vHost As B4XView)
    mStaging = vHost
    #If B4A
    ReplayPending
    #End If
End Sub

Public Sub getStaging As B4XView
    Dim empty As B4XView
    If mStaging.IsInitialized Then Return mStaging
    Return empty
End Sub

#If B4A
' True when the child is a component that still needs mounting.
Private Sub UnmountedRemote(oChild As Object) As Boolean
    Try
        If oChild = Null Then Return False
        If oChild Is View Then Return False
        If GetType(oChild).Contains("B4XView") Then Return False
        If SubExists(oChild, "getNativeLayout") Then Return False
        If SubExists(oChild, "MountDeclarative") = False Then Return False
        Return IsComponentMounted(oChild) = False
    Catch
        Return False
    End Try
End Sub

' Stash kinds: 0=Add, 1=AddWithWeight, 2=AddWithDimensions, 3=AddWithMargins, 4=AddWrap.
Private Sub StashPending(iKind As Int, oChild As Object, a As Float, b As Float, c As Float, d As Float)
    Try
        EnsureLists
        Dim m As Map
        m.Initialize
        m.Put("o", oChild)
        m.Put("k", iKind)
        m.Put("a", a)
        m.Put("b", b)
        m.Put("c", c)
        m.Put("d", d)
        lstPending.Add(m)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.StashPending: " & LastException.Message)
    End Try
End Sub

Private Sub ReplayPending
    Try
        EnsureLists
        If lstPending.Size = 0 Then Return
        Dim pending As List
        pending.Initialize
        For Each m As Map In lstPending
            pending.Add(m)
        Next
        lstPending.Clear
        For Each m As Map In pending
            Dim o As Object = m.Get("o")
            Dim k As Int = m.Get("k")
            Select k
                Case 0
                    Add(o)
                Case 2
                    AddWithDimensions(o, m.Get("a"), m.Get("b"))
                Case 3
                    AddWithMargins(o, m.Get("a"), m.Get("b"), m.Get("c"), m.Get("d"))
                Case 4
                    AddWrap(o)
            End Select
        Next
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ReplayPending: " & LastException.Message)
    End Try
End Sub

Private Sub EnsureLists
    If lstChildObjs.IsInitialized = False Then lstChildObjs.Initialize
    If lstChildViews.IsInitialized = False Then lstChildViews.Initialize
    If lstLeafViews.IsInitialized = False Then lstLeafViews.Initialize
    If lstPending.IsInitialized = False Then lstPending.Initialize
End Sub

' Mounts an unmounted component via the MountDeclarative convention
' (CallSub3-compatible: no JavaObject reflection on B4A classes).
' The staging host comes from the Scaffold callback that owns this column.
' Already-mounted components and views pass through untouched.
Private Sub TryMountRemote(oChild As Object)
    Try
        If oChild = Null Then Return
        If oChild Is View Then Return
        If GetType(oChild).Contains("B4XView") Then Return
        If SubExists(oChild, "getNativeLayout") Then Return
        If SubExists(oChild, "MountDeclarative") = False Then Return
        If mCallBack = Null Then Return
        Dim vStage As B4XView = ResolveStage
        If vStage.IsInitialized = False Then Return
        If IsComponentMounted(oChild) Then Return
        CallSub3(oChild, "MountDeclarative", vStage, 100%x)
    Catch
        Dim sCT As String = "?"
        Try
            sCT = GetType(oChild)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.TryMountRemote: " & LastException.Message)
        End Try
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.TryMountRemote(" & sCT & "): " & LastException.Message)
    End Try
End Sub

' Resolves the staging host: injected value first, Scaffold callback second.
Private Sub ResolveStage As B4XView
    Dim empty As B4XView
    Try
        If mStaging.IsInitialized Then Return mStaging
        If mCallBack <> Null And SubExists(mCallBack, "getStage") Then
            Dim oS As Object = CallSub(mCallBack, "getStage")
            If oS <> Null Then
                Dim vS As B4XView = oS
                If vS.IsInitialized Then Return vS
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ResolveStage: " & LastException.Message)
    End Try
    Return empty
End Sub

' True when the component already has an initialized mBase.
Private Sub IsComponentMounted(oChild As Object) As Boolean
    Try
        Dim joC As JavaObject = oChild
        Dim oB As Object = joC.GetField("_mbase")
        If oB <> Null Then
            Try
                Dim vB As B4XView = oB
                If vB.IsInitialized Then Return True
            Catch
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.IsComponentMounted: " & LastException.Message)
            End Try
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.IsComponentMounted: " & LastException.Message)
    End Try
    Return False
End Sub

' Detaches a raw native view (JavaObject-land) from its previous parent.
Private Sub DetachNativeView(joChild As JavaObject)
    Try
        Dim joParent As JavaObject = joChild.RunMethod("getParent", Null)
        If joParent.IsInitialized Then
            joParent.RunMethod("removeView", Array(joChild))
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.DetachNativeView: " & LastException.Message)
    End Try
End Sub

' Adds a nested declarative container (B4XDaisyRow/B4XDaisyColumn, anything
' exposing getNativeLayout) directly without View conversion.
' (Dim v As View = javaObject throws ClassCastException at runtime.)
' Returns True when the child was consumed here.
' iWidthSpec: -1 = MATCH_PARENT, -2 = WRAP_CONTENT, else exact pixels.
' iHeightSpec: -2 = WRAP_CONTENT (preferred for containers), else exact pixels.
' fWeight: < 0 = fixed width, else LinearLayout weight (width forced to 0).
' NOTE: Never pass a View/B4XView to SubExists (it crashes in getComponentBA);
' views are rejected up front and handled by the View path in Add().
Private Sub TryAddNativeLayout(oChild As Object, iWidthSpec As Int, iHeightSpec As Int, fWeight As Float) As Boolean
    Try
        If oChild = Null Then Return False
        If oChild Is View Then Return False
        If GetType(oChild).Contains("B4XView") Then Return False
        If SubExists(oChild, "getNativeLayout") = False Then Return False
        EnsureNativeLayout
        Dim joChild As JavaObject = CallSub(oChild, "getNativeLayout")
        If joChild.IsInitialized = False Then Return False
        DetachNativeView(joChild)
        ' Hand the staging host down so the nested container can mount
        ' its own children internally.
        Try
            Dim vStage As B4XView = ResolveStage
            If vStage.IsInitialized And xui.SubExists(oChild, "setStaging", 1) Then
                CallSub2(oChild, "setStaging", vStage)
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.TryAddNativeLayout: " & LastException.Message)
        End Try
        Dim joLp As JavaObject
        If fWeight >= 0 Then
            joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(0, iHeightSpec, fWeight))
        Else
            joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(iWidthSpec, iHeightSpec))
        End If
        Dim iCount As Int = joLayout.RunMethod("getChildCount", Null)
        If iCount > 0 And miSpacing > 0 Then
            joLp.SetField("topMargin", miSpacing)
        End If
        joLayout.RunMethod("addView", Array(joChild, joLp))
        EnsureLists
        lstChildObjs.Add(oChild)
        lstChildViews.Add(joChild)
        lstLeafViews.Add(joChild)
        Return True
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.TryAddNativeLayout: " & LastException.Message)
        Return False
    End Try
End Sub

' Resolves the B4XView for a leaf child: B4XView args pass through,
' components via their View getter (CallSub). Raw views yield Null.
Private Sub LeafB4XView(oChild As Object, vNative As View) As B4XView
    Dim empty As B4XView
    Try
        If oChild = Null Then Return empty
        Dim sT As String = ""
        Try
            sT = GetType(oChild)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.LeafB4XView: " & LastException.Message)
        End Try
        If sT.Contains("B4XView") Then
            Dim vDirect As B4XView = oChild
            If vDirect.IsInitialized Then Return vDirect
            Return empty
        End If
        If (oChild Is View) = False Then
            If SubExists(oChild, "View") Then
                Dim oV As Object = CallSub(oChild, "View")
                If oV <> Null Then
                    Dim vComp As B4XView = oV
                    If vComp.IsInitialized Then Return vComp
                End If
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.LeafB4XView: " & LastException.Message)
    End Try
    Return empty
End Sub

' Wraps a leaf view in a BALayout holder and adds the holder to the native
' layout. The holder keeps the leaf inside a B4A parent, so later Base_Resize
' calls (mBase.SetLayoutAnimated) never touch foreign LayoutParams.
' Falls back to adding the raw view when wrapping is unavailable.
Private Sub MountLeaf(oChild As Object, vNative As View, joLp As JavaObject, iChildH As Int)
    Try
        Dim vLeaf As B4XView = LeafB4XView(oChild, vNative)
        If vLeaf.IsInitialized Then
            Dim holder As B4XView = xui.CreatePanel("")
            holder.Color = xui.Color_Transparent
            Dim iLeafW As Int = vNative.Width
            If iLeafW <= 0 Then iLeafW = 10dip
            holder.AddView(vLeaf, 0, 0, iLeafW, iChildH)
            Dim vHolderNative As View = ExtractNativeView(holder)
            If vHolderNative.IsInitialized Then
                DetachChildFromParent(vHolderNative)
                joLayout.RunMethod("addView", Array(vHolderNative, joLp))
                EnsureLists
                lstChildObjs.Add(oChild)
                Dim joHN As JavaObject = vHolderNative
                lstChildViews.Add(joHN)
                Dim joLN As JavaObject = vNative
                lstLeafViews.Add(joLN)
                Return
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.MountLeaf wrap: " & LastException.Message)
    End Try
    Try
        joLayout.RunMethod("addView", Array(vNative, joLp))
        EnsureLists
        lstChildObjs.Add(oChild)
        Dim joNV As JavaObject = vNative
        lstChildViews.Add(joNV)
        lstLeafViews.Add(joNV)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.MountLeaf: " & LastException.Message)
    End Try
End Sub
#End If

''' <summary>
''' Appends child to vertical column with match_parent width and calculated height.
''' Automatically applies vertical spacing between consecutive items.
''' </summary>
Public Sub Add(oChild As Object)
    #If B4A
    EnsureNativeLayout
    TryMountRemote(oChild)
    If UnmountedRemote(oChild) And ResolveStage.IsInitialized = False Then
        StashPending(0, oChild, 0, 0, 0, 0)
        Return
    End If
    If TryAddNativeLayout(oChild, -1, -2, -1) Then Return
    Dim vNative As View = ExtractNativeView(oChild)
    If vNative.IsInitialized = False Then
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.Add: could not materialize " & GetType(oChild))
        Return
    End If
    DetachChildFromParent(vNative)
    Try
        Dim iChildH As Int = ResolveChildHeight(oChild, vNative)
        
        Dim joLp As JavaObject
        joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(-1, iChildH))
        Dim iCount As Int = joLayout.RunMethod("getChildCount", Null)
        If iCount > 0 And miSpacing > 0 Then
            joLp.SetField("topMargin", miSpacing)
        End If
        MountLeaf(oChild, vNative, joLp, iChildH)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.Add: " & LastException.Message)
    End Try
    #End If
End Sub

''' <summary>
''' Appends child to vertical column with wrap_content width and calculated height.
''' </summary>
Public Sub AddWrap(oChild As Object)
    #If B4A
    EnsureNativeLayout
    TryMountRemote(oChild)
    If UnmountedRemote(oChild) And ResolveStage.IsInitialized = False Then
        StashPending(4, oChild, 0, 0, 0, 0)
        Return
    End If
    If TryAddNativeLayout(oChild, -2, -2, -1) Then Return
    Dim vNative As View = ExtractNativeView(oChild)
    If vNative.IsInitialized = False Then
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddWrap: could not materialize " & GetType(oChild))
        Return
    End If
    DetachChildFromParent(vNative)
    Try
        Dim iChildH As Int = ResolveChildHeight(oChild, vNative)
        
        Dim joLp As JavaObject
        joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(-2, iChildH))
        Dim iCount As Int = joLayout.RunMethod("getChildCount", Null)
        If iCount > 0 And miSpacing > 0 Then
            joLp.SetField("topMargin", miSpacing)
        End If
        MountLeaf(oChild, vNative, joLp, iChildH)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddWrap: " & LastException.Message)
    End Try
    #End If
End Sub

''' <summary>
''' Appends child with explicit dip dimensions.
''' </summary>
Public Sub AddWithDimensions(oChild As Object, iWidthDip As Int, iHeightDip As Int)
    #If B4A
    EnsureNativeLayout
    TryMountRemote(oChild)
    If UnmountedRemote(oChild) And ResolveStage.IsInitialized = False Then
        StashPending(2, oChild, iWidthDip, iHeightDip, 0, 0)
        Return
    End If
    If TryAddNativeLayout(oChild, iWidthDip, iHeightDip, -1) Then Return
    Dim vNative As View = ExtractNativeView(oChild)
    If vNative.IsInitialized = False Then
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddWithDimensions: could not materialize " & GetType(oChild))
        Return
    End If
    DetachChildFromParent(vNative)
    Try
        Dim joLp As JavaObject
        joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(iWidthDip, iHeightDip))
        Dim iCount As Int = joLayout.RunMethod("getChildCount", Null)
        If iCount > 0 And miSpacing > 0 Then
            joLp.SetField("topMargin", miSpacing)
        End If
        MountLeaf(oChild, vNative, joLp, iHeightDip)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddWithDimensions: " & LastException.Message)
    End Try
    #End If
End Sub

''' <summary>
''' Appends child with custom dip margins (left, top, right, bottom).
''' </summary>
Public Sub AddWithMargins(oChild As Object, iLeftDip As Int, iTopDip As Int, iRightDip As Int, iBottomDip As Int)
    #If B4A
    EnsureNativeLayout
    TryMountRemote(oChild)
    If UnmountedRemote(oChild) And ResolveStage.IsInitialized = False Then
        StashPending(3, oChild, iLeftDip, iTopDip, iRightDip, iBottomDip)
        Return
    End If
    Dim vNative As View = ExtractNativeView(oChild)
    If vNative.IsInitialized = False Then
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddWithMargins: could not materialize " & GetType(oChild))
        Return
    End If
    DetachChildFromParent(vNative)
    Try
        Dim joLp As JavaObject
        joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(-1, -2))
        joLp.RunMethod("setMargins", Array(iLeftDip, iTopDip, iRightDip, iBottomDip))
        MountLeaf(oChild, vNative, joLp, ResolveChildHeight(oChild, vNative))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddWithMargins: " & LastException.Message)
    End Try
    #End If
End Sub

''' <summary>
''' Appends a fixed vertical space (in dip) between children.
''' </summary>
Public Sub AddSpacer(iHeight As Int) As View
    #If B4A
    EnsureNativeLayout
    Try
        Dim joContext As JavaObject
        joContext.InitializeContext
        Dim joSpace As JavaObject
        joSpace.InitializeNewInstance("android.view.View", Array(joContext))
        Dim joLp As JavaObject
        joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(-1, iHeight))
        Dim iCount As Int = joLayout.RunMethod("getChildCount", Null)
        If iCount > 0 And miSpacing > 0 Then
            joLp.SetField("topMargin", miSpacing)
        End If
        joLayout.RunMethod("addView", Array(joSpace, joLp))
        EnsureLists
        lstChildObjs.Add(joSpace)
        lstChildViews.Add(joSpace)
        lstLeafViews.Add(joSpace)
        Dim vResult As View = joSpace
        Return vResult
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddSpacer: " & LastException.Message)
    End Try
    #End If
    Dim vEmpty As View
    Return vEmpty
End Sub

''' <summary>
''' Appends a vertical flex spacer with layout weight, pushing subsequent items downward.
''' </summary>
Public Sub AddFlexSpacer(fWeight As Float) As View
    #If B4A
    EnsureNativeLayout
    Try
        Dim joContext As JavaObject
        joContext.InitializeContext
        Dim joSpace As JavaObject
        joSpace.InitializeNewInstance("android.view.View", Array(joContext))
        Dim joLp As JavaObject
        joLp.InitializeNewInstance("android.widget.LinearLayout$LayoutParams", Array(-1, 0, fWeight))
        Dim iCount As Int = joLayout.RunMethod("getChildCount", Null)
        If iCount > 0 And miSpacing > 0 Then
            joLp.SetField("topMargin", miSpacing)
        End If
        joLayout.RunMethod("addView", Array(joSpace, joLp))
        EnsureLists
        lstChildObjs.Add(joSpace)
        lstChildViews.Add(joSpace)
        lstLeafViews.Add(joSpace)
        Dim vResult As View = joSpace
        Return vResult
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.AddFlexSpacer: " & LastException.Message)
    End Try
    #End If
    Dim vEmpty As View
    Return vEmpty
End Sub

''' <summary>
''' Appends a horizontal divider (optionally with text label) directly to the column.
''' </summary>
Public Sub AddDivider(sText As String) As B4XDaisyDivider
    Dim div As B4XDaisyDivider
    div.Initialize(mCallBack, "")
    If sText <> "" Then div.Text = sText
    Add(div)
    Return div
End Sub

Public Sub Clear
    #If B4A
    If joLayout.IsInitialized Then
        Try
            joLayout.RunMethod("removeAllViews", Null)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.Clear: " & LastException.Message)
        End Try
    End If
    Try
        If lstChildObjs.IsInitialized Then lstChildObjs.Clear
        If lstChildViews.IsInitialized Then lstChildViews.Clear
        If lstLeafViews.IsInitialized Then lstLeafViews.Clear
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.Clear: " & LastException.Message)
    End Try
    #End If
End Sub

Public Sub RemoveChild(oChild As Object)
    #If B4A
    Dim vNative As View = ExtractNativeView(oChild)
    If vNative <> Null And joLayout.IsInitialized Then
        Try
            joLayout.RunMethod("removeView", Array(vNative))
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.RemoveChild: " & LastException.Message)
        End Try
    End If
    Try
        If lstChildObjs.IsInitialized Then
            Dim idx As Int = lstChildObjs.IndexOf(oChild)
            If idx >= 0 Then
                lstChildObjs.RemoveAt(idx)
                If lstChildViews.IsInitialized And lstChildViews.Size > idx Then
                    lstChildViews.RemoveAt(idx)
                End If
                If lstLeafViews.IsInitialized And lstLeafViews.Size > idx Then
                    lstLeafViews.RemoveAt(idx)
                End If
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.RemoveChild: " & LastException.Message)
    End Try
    #End If
End Sub

#If B4A
' Reads the current rendered height of a tracked native child.
Private Sub NativeHeight(oNV As Object) As Int
    Try
        If oNV = Null Then Return 0
        Dim joNV As JavaObject = oNV
        If joNV.IsInitialized = False Then Return 0
        Dim oH As Object = joNV.RunMethod("getHeight", Null)
        If oH <> Null Then
            Dim iH As Int = oH
            If iH > 0 Then Return iH
        End If
        ' Fallback to LayoutParams height if view hasn't performed layout pass yet
        Dim joLP As JavaObject = joNV.RunMethod("getLayoutParams", Null)
        If joLP.IsInitialized Then
            Dim oLPH As Object = joLP.GetField("height")
            If oLPH <> Null Then
                Dim iLPH As Int = oLPH
                If iLPH > 0 Then Return iLPH
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.NativeHeight: " & LastException.Message)
    End Try
    Return 0
End Sub

' Writes an explicit height into the child's LinearLayout params.
Private Sub UpdateNativeHeight(joNV As JavaObject, iH As Int)
    Try
        If joNV.IsInitialized = False Or iH <= 0 Then Return
        Dim joLP As JavaObject = joNV.RunMethod("getLayoutParams", Null)
        If joLP.IsInitialized Then
            joLP.SetField("height", iH)
            joNV.RunMethod("requestLayout", Null)
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.UpdateNativeHeight: " & LastException.Message)
    End Try
End Sub

' Preferred leaf height: the synchronous B4A view height (updated by
' SetLayoutAnimated immediately), falling back to the native measured height
' (getHeight lags one layout pass behind and clips content if trusted).
Private Sub LeafHeight(oComp As Object, joLeafNV As JavaObject) As Int
    Try
        If oComp <> Null Then
            Dim sT As String = ""
            Try
                sT = GetType(oComp)
            Catch
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.LeafHeight: " & LastException.Message)
            End Try
            If sT.Contains("B4XView") = False Then
                Try
                    If (oComp Is View) = False Then
                        If SubExists(oComp, "getPreferredHeight") Then
                            Dim oPH As Object = CallSub(oComp, "getPreferredHeight")
                            If oPH <> Null Then
                                If IsNumber(oPH) Then
                                    Dim iPH As Int = oPH
                                    If iPH > 0 Then Return iPH
                                End If
                            End If
                        End If
                        If SubExists(oComp, "View") Then
                            Dim oV As Object = CallSub(oComp, "View")
                            If oV <> Null Then
                                Dim vB As B4XView = oV
                                If vB.IsInitialized And vB.Height > 0 Then Return vB.Height
                            End If
                        End If
                        Dim vNativeFromCV As View = GetNativeViewFromCustomView(oComp)
                        If vNativeFromCV.IsInitialized And vNativeFromCV.Height > 0 Then
                            Return vNativeFromCV.Height
                        End If
                        If SubExists(oComp, "getHeight") Then
                            Dim oGH As Object = CallSub(oComp, "getHeight")
                            If oGH <> Null Then
                                If IsNumber(oGH) Then
                                    Dim iGH As Int = oGH
                                    If iGH > 0 Then Return iGH
                                End If
                            End If
                        End If
                    End If
                Catch
                    If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.LeafHeight: " & LastException.Message)
                End Try
            Else
                Try
                    Dim vLeafDirect As B4XView = oComp
                    If vLeafDirect.IsInitialized And vLeafDirect.Height > 0 Then Return vLeafDirect.Height
                Catch
                    If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.LeafHeight: " & LastException.Message)
                End Try
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.LeafHeight: " & LastException.Message)
    End Try
    Dim iH As Int = NativeHeight(joLeafNV)
    If iH <= 0 Then iH = 48dip
    Return iH
End Sub

' Reflows one tracked child to the given content width.
' Nested containers (exposing Reflow) handle their own subtree and report
' their height; leaves are resized via Base_Resize (safe: the leaf lives in
' a BALayout holder). Views without callbacks keep their current height.
' The holder (or the native view itself when holderless) is synced to the
' resulting height. Returns the child's resulting height.
Private Sub ReflowChild(oComp As Object, joHolderNV As JavaObject, joLeafNV As JavaObject, iW As Int) As Int
    Dim iExistingH As Int = NativeHeight(joHolderNV)
    If iExistingH <= 0 Then iExistingH = LeafHeight(oComp, joLeafNV)
    Try
        If oComp <> Null And iW > 0 Then
            Dim bIsView As Boolean = False
            Try
                Dim sT As String = GetType(oComp)
                If sT.Contains("B4XView") Or sT.Contains("android.view.") Or sT.Contains("android.widget.") Then bIsView = True
                If bIsView = False And (oComp Is View) Then bIsView = True
            Catch
                bIsView = True
            End Try
            If bIsView = False Then
                If SubExists(oComp, "Reflow") Then
                    Dim oH As Object = CallSub2(oComp, "Reflow", iW)
                    If oH <> Null Then
                        Try
                            Dim iH As Int = oH
                            If iH > 0 Then
                                UpdateNativeHeight(joHolderNV, iH)
                                Return iH
                            End If
                        Catch
                            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ReflowChild: " & LastException.Message)
                        End Try
                    End If
                Else If SubExists(oComp, "Base_Resize") Then
                    Dim iTargetH As Int = iExistingH
                    If iTargetH <= 0 Then iTargetH = 48dip
                    CallSub3(oComp, "Base_Resize", iW, iTargetH)
                    Dim iNew As Int = LeafHeight(oComp, joLeafNV)
                    If iNew <= 0 Then iNew = iTargetH
                    UpdateNativeHeight(joHolderNV, iNew)
                    Return iNew
                End If
            End If
        End If
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.ReflowChild: " & LastException.Message)
    End Try
    Dim iRes As Int = iExistingH
    If iRes <= 0 Then iRes = LeafHeight(oComp, joLeafNV)
    If iRes <= 0 Then iRes = 48dip
    UpdateNativeHeight(joHolderNV, iRes)
    Return iRes
End Sub
#End If

''' <summary>
''' Reflows all children to a new available width (e.g. after rotation).
''' B4A leaf views keep their staged size, so each component is explicitly
''' resized via Base_Resize (nested containers via their own Reflow) and its
''' native layout height is updated. Returns the total content height.
''' </summary>
Public Sub Reflow(iAvailWidth As Int) As Int
    Dim iTotal As Int = miPaddingTop + miPaddingBottom
    #If B4A
    Try
        EnsureNativeLayout
        EnsureLists
        Dim iContentW As Int = iAvailWidth - miPaddingLeft - miPaddingRight
        If iContentW <= 0 Then iContentW = Max(100dip, iAvailWidth)
        Dim n As Int = lstChildObjs.Size
        For i = 0 To n - 1
            Dim oComp As Object = lstChildObjs.Get(i)
            Dim joNV As JavaObject = lstChildViews.Get(i)
            Dim joLeaf As JavaObject = joNV
            If lstLeafViews.IsInitialized And lstLeafViews.Size > i Then
                joLeaf = lstLeafViews.Get(i)
            End If
            Dim newH As Int = ReflowChild(oComp, joNV, joLeaf, iContentW)
            If newH <= 0 Then newH = 48dip
            iTotal = iTotal + newH
            If i > 0 Then iTotal = iTotal + miSpacing
        Next
        joLayout.RunMethod("requestLayout", Null)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.Reflow: " & LastException.Message)
    End Try
    #End If
    Return iTotal
End Sub

#Region Getters and Setters
Public Sub setSpacing(iSpacingDip As Int)
    miSpacing = iSpacingDip
End Sub

Public Sub getSpacing As Int
    Return miSpacing
End Sub

Public Sub SetPadding(iLeftDip As Int, iTopDip As Int, iRightDip As Int, iBottomDip As Int)
    miPaddingLeft = iLeftDip
    miPaddingTop = iTopDip
    miPaddingRight = iRightDip
    miPaddingBottom = iBottomDip
    #If B4A
    ApplyPadding
    #End If
End Sub

Public Sub setHorizontalAlignment(sAlign As String)
    msHorizontalAlignment = sAlign
    #If B4A
    ApplyGravity
    #End If
End Sub

Public Sub getHorizontalAlignment As String
    Return msHorizontalAlignment
End Sub

Public Sub setVerticalAlignment(sAlign As String)
    msVerticalAlignment = sAlign
    #If B4A
    ApplyGravity
    #End If
End Sub

Public Sub getVerticalAlignment As String
    Return msVerticalAlignment
End Sub

Public Sub setBackgroundColor(iColor As Int)
    miBackgroundColor = iColor
    #If B4A
    If joLayout.IsInitialized Then
        joLayout.RunMethod("setBackgroundColor", Array(miBackgroundColor))
    End If
    #End If
End Sub

Public Sub getBackgroundColor As Int
    Return miBackgroundColor
End Sub

Public Sub getTag As Object
    Return mTag
End Sub

Public Sub setTag(oTag As Object)
    mTag = oTag
End Sub

Public Sub getNativeLayout As JavaObject
    #If B4A
    EnsureNativeLayout
    Return joLayout
    #Else
    Return Null
    #End If
End Sub

Public Sub getChildCount As Int
    #If B4A
    If joLayout.IsInitialized Then
        Try
            Return joLayout.RunMethod("getChildCount", Null)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColumn.getChildCount: " & LastException.Message)
        End Try
    End If
    #End If
    Return 0
End Sub
#End Region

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
