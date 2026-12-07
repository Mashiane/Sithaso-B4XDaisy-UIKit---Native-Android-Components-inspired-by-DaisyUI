B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#Event: Click (Tag As Object)
'B4XDaisyDivision.bas
'Versatile container component inspired by HTML div + Tailwind utility classes.
#DesignerProperty: Key: Width, DisplayName: Width, FieldType: String, DefaultValue: w-10, Description: Tailwind size token or CSS size (eg w-12, 80px, 4em, 5rem)
#DesignerProperty: Key: Height, DisplayName: Height, FieldType: String, DefaultValue: h-10, Description: Tailwind size token or CSS size (eg h-12, 80px, 4em, 5rem)
#DesignerProperty: Key: Padding, DisplayName: Padding, FieldType: String, DefaultValue:, Description: Tailwind/spacing padding utilities (eg p-2, px-3, 2)
#DesignerProperty: Key: Margin, DisplayName: Margin, FieldType: String, DefaultValue:, Description: Tailwind/spacing margin utilities (eg m-2, mx-1.5, 1)
#DesignerProperty: Key: BackgroundColor, DisplayName: Background Color, FieldType: Color, DefaultValue: 0x00FFFFFF, Description: Background color of the container.
#DesignerProperty: Key: TextColor, DisplayName: Text Color, FieldType: Color, DefaultValue: 0xFF000000, Description: Color of the text content.
#DesignerProperty: Key: TextSize, DisplayName: Text Size, FieldType: String, DefaultValue: text-sm, Description: Number in dip or Tailwind token (eg 12, text-sm, text-lg).
#DesignerProperty: Key: Text, DisplayName: Text, FieldType: String, DefaultValue: , Description: Text to display in the container.
#DesignerProperty: Key: Rounded, DisplayName: Rounded, FieldType: String, DefaultValue: none, List: none|rounded-none|rounded-sm|rounded|rounded-md|rounded-lg|rounded-xl|rounded-2xl|rounded-3xl|rounded-full|rounded-box|rounded-field|rounded-selector, Description: Border radius utility.
#DesignerProperty: Key: Shadow, DisplayName: Shadow, FieldType: String, DefaultValue: none, List: none|xs|sm|md|lg|xl|2xl, Description: Shadow depth (elevation).
#DesignerProperty: Key: PlaceContentCenter, DisplayName: Place Content Center, FieldType: Boolean, DefaultValue: False, Description: Center content horizontally and vertically.
#DesignerProperty: Key: BorderWidth, DisplayName: Border Width, FieldType: Int, DefaultValue: 0, Description: Border width in dips.
#DesignerProperty: Key: BorderColor, DisplayName: Border Color, FieldType: Color, DefaultValue: 0xFF000000, Description: Border color.
#DesignerProperty: Key: BorderStyle, DisplayName: Border Style, FieldType: String, DefaultValue: solid, List: none|hidden|solid|double|dashed|dotted|groove|ridge|inset|outset, Description: HTML-like border style token.
#DesignerProperty: Key: BorderReliefStrength, DisplayName: Relief Strength, FieldType: Int, DefaultValue: 55, Description: 0-100 strength for groove/ridge/inset/outset shading.
#DesignerProperty: Key: AutoReliefByStyle, DisplayName: Auto Relief By Style, FieldType: Boolean, DefaultValue: True, Description: Use built-in per-style relief presets for groove/ridge/inset/outset.
#DesignerProperty: Key: IsSkeleton, DisplayName: Is Skeleton, FieldType: Boolean, DefaultValue: False, Description: Show skeleton loading state.
#DesignerProperty: Key: Variant, DisplayName: Variant, FieldType: String, DefaultValue: none, List: none|neutral|primary|secondary|accent|info|success|warning|error, Description: DaisyUI semantic color variant.
#DesignerProperty: Key: AutoResize, DisplayName: Auto Resize, FieldType: Boolean, DefaultValue: False, Description: Automatically resize height to fit content. Text-only divisions grow like a paragraph (height:auto). Divisions with child views fit the bottom-most child.

#IgnoreWarnings:12,9
Sub Class_Globals
	Private mEventName As String 'ignore
	Private mCallBack As Object 'ignore
	Public mBase As B4XView
	Private xui As XUI
	
	Private mWidth As Float = 40dip
	Private mHeight As Float = 40dip
	Private mWidthExplicit As Boolean = False
	Private mHeightExplicit As Boolean = False
	Private mPadding As String = ""
	Private mMargin As String = ""
	Private mBackgroundColor As Int = xui.Color_Transparent
	Private mTextColor As Int = 0xFF000000
	Private mTextSize As Float = 14dip 'resolved from text-sm
	Private mText As String = ""
	Private mRounded As String = "none"
	Private mShadow As String = "none"
	Private mPlaceContentCenter As Boolean = False
	Private mBorderWidth As Int = 0
	Private mBorderColor As Int = xui.Color_Black
	Private mBorderStyle As String = "solid"
	Private mBorderReliefStrength As Int = 55
	Private mAutoReliefByStyle As Boolean = True
	Private Const RELIEF_PRESET_INSET_OUTSET As Int = 46
	Private Const RELIEF_PRESET_GROOVE_RIDGE As Int = 68
	Private mTag As Object
	Private lblContent As B4XView
	
	'Skeleton Support
	Private mIsSkeleton As Boolean = False
	Private mVariant As String = "none"
	Private pnlSkeleton As B4XView
	Private cvs As B4XCanvas
	
	Private mAnimProgress As Float = 1.5
	Private mAnimTimer As Timer
	Private mAnimDuration As Long = 1800
	Private mAnimStartTime As Long
	Private mSkeletonBaseColor As Int = xui.Color_RGB(209, 213, 219)				'ignore
	Private mSkeletonShimmerColor As Int = xui.Color_RGB(243, 244, 246)				'ignore
	Private tu As StringUtils
	Private mTextSizeSpec As Object = "text-sm"
	Private mbAutoResize As Boolean = False
	Private inResize As Boolean = False
End Sub


Public Sub Initialize (oCallback As Object, sEventName As String)
	mEventName = sEventName
	mCallBack = oCallback
	mAnimTimer.Initialize("AnimTimer", 16)
End Sub

Public Sub CreateView(iWidth As Int, iHeight As Int) As B4XView
	Dim p As Panel
	p.Initialize("")
	Dim b As B4XView = p
	b.Color = xui.Color_Transparent
	b.SetLayoutAnimated(0, 0, 0, iWidth, iHeight)
	Dim props As Map = BuildRuntimeProps(iWidth, iHeight)
	Dim dummy As Label
	DesignerCreateView(b, dummy, props)
	Return mBase
End Sub

Public Sub DesignerCreateView (oBase As Object, lblLbl As Label, mProps As Map)
	mBase = oBase
	If mTag = Null Then mTag = mBase.Tag
	mBase.Tag = Me
    
    ' Create internal label for text content
    Dim lblInternal As Label
    lblInternal.Initialize("lblContent")
    lblContent = lblInternal
    lblContent.SetTextAlignment("CENTER", "CENTER") 
    mBase.AddView(lblContent, 0, 0, 0, 0) 
    
	ApplyDesignerProps(mProps)
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Private Sub ApplyDesignerProps(mProps As Map)
    mWidthExplicit = mProps.ContainsKey("Width")
	mWidth = Max(1dip, B4XDaisyVariants.GetPropSizeDip(mProps, "Width", "w-10"))
	Dim heightSpec As String = B4XDaisyVariants.GetPropString(mProps, "Height", "h-10").ToLowerCase.Trim
	If heightSpec = "auto" Or heightSpec = "h-auto" Then
		mbAutoResize = True
		mHeightExplicit = False
	Else
		mHeight = Max(1dip, B4XDaisyVariants.GetPropSizeDip(mProps, "Height", "h-10"))
		mHeightExplicit = mProps.ContainsKey("Height")
	End If
	mPadding = B4XDaisyVariants.GetPropString(mProps, "Padding", mPadding)
	mMargin = B4XDaisyVariants.GetPropString(mProps, "Margin", mMargin)
    mBackgroundColor = B4XDaisyVariants.GetPropColor(mProps, "BackgroundColor", 0x00FFFFFF)
    mTextColor = B4XDaisyVariants.GetPropColor(mProps, "TextColor", mTextColor)
    mTextSizeSpec = B4XDaisyVariants.GetPropString(mProps, "TextSize", mTextSizeSpec)
    mTextSize = ResolveTextSize(mTextSizeSpec)
    mText = B4XDaisyVariants.GetPropString(mProps, "Text", mText)
    mRounded = B4XDaisyVariants.GetPropString(mProps, "Rounded", mRounded)

    ' Backward compatibility: migrate legacy RoundedBox=True designer prop
    If mProps.ContainsKey("RoundedBox") Then
        Dim bLegacyBox As Boolean = B4XDaisyVariants.GetPropBool(mProps, "RoundedBox", False)
        If bLegacyBox And (mRounded = "theme" Or mRounded = "") Then
            mRounded = "rounded-box"
        End If
    End If
    mShadow = B4XDaisyVariants.NormalizeShadow(B4XDaisyVariants.GetPropString(mProps, "Shadow", mShadow))
     mPlaceContentCenter = B4XDaisyVariants.GetPropBool(mProps, "PlaceContentCenter", mPlaceContentCenter)
     mBorderWidth = B4XDaisyVariants.GetPropInt(mProps, "BorderWidth", mBorderWidth)
     mBorderColor = B4XDaisyVariants.GetPropColor(mProps, "BorderColor", 0xFF000000)
     mBorderStyle = NormalizeBorderStyle(B4XDaisyVariants.GetPropString(mProps, "BorderStyle", mBorderStyle))
     mBorderReliefStrength = ClampReliefStrength(B4XDaisyVariants.GetPropInt(mProps, "BorderReliefStrength", mBorderReliefStrength))
     mAutoReliefByStyle = B4XDaisyVariants.GetPropBool(mProps, "AutoReliefByStyle", mAutoReliefByStyle)
     mIsSkeleton = B4XDaisyVariants.GetPropBool(mProps, "IsSkeleton", mIsSkeleton)
     mVariant = B4XDaisyVariants.NormalizeVariant(B4XDaisyVariants.GetPropString(mProps, "Variant", mVariant))
     If mVariant <> "none" Then ApplyVariantColors
     mbAutoResize = B4XDaisyVariants.GetPropBool(mProps, "AutoResize", mbAutoResize)
     ApplyStyle
End Sub

Private Sub BuildRuntimeProps(iWidth As Int, iHeight As Int) As Map
	Dim props As Map
	props.Initialize
	props.Put("Width", B4XDaisyVariants.ResolvePxSizeSpec(iWidth))
	props.Put("Height", B4XDaisyVariants.ResolvePxSizeSpec(iHeight))
	props.Put("Padding", mPadding)
	props.Put("Margin", mMargin)
	props.Put("BackgroundColor", mBackgroundColor)
	props.Put("TextColor", mTextColor)
	props.Put("TextSize", mTextSizeSpec)
	props.Put("Text", mText)
	props.Put("Rounded", mRounded)
	props.Put("Shadow", mShadow)
	props.Put("PlaceContentCenter", mPlaceContentCenter)
	props.Put("BorderWidth", mBorderWidth)
	props.Put("BorderColor", mBorderColor)
	props.Put("BorderStyle", mBorderStyle)
	props.Put("BorderReliefStrength", mBorderReliefStrength)
	props.Put("AutoReliefByStyle", mAutoReliefByStyle)
	props.Put("IsSkeleton", mIsSkeleton)
	props.Put("Variant", mVariant)
	props.Put("AutoResize", mbAutoResize)
	Return props
End Sub







Public Sub Base_Resize (dWidth As Double, dHeight As Double)
    If mBase.IsInitialized = False Then Return
    
    If inResize Then Return
    inResize = True
    ApplyStyle
	Dim host As B4XRect
	host.Initialize(0, 0, Max(1dip, dWidth), Max(1dip, dHeight))
	Dim box As Map = BuildBoxModel
	Dim outerRect As B4XRect = B4XDaisyBoxModel.ResolveOuterRect(host, box)
	Dim contentRect As B4XRect = B4XDaisyBoxModel.ResolveContentRect(outerRect, box)
    
    ' Layout children
    For i = 0 To mBase.NumberOfViews - 1
        Dim v As B4XView = mBase.GetView(i)
        
        If v = lblContent Then
            v.Visible = True
            v.SetLayoutAnimated(0, contentRect.Left, contentRect.Top, contentRect.Width, contentRect.Height)
            If mPlaceContentCenter Then
                v.SetTextAlignment("CENTER", "CENTER")
            Else
                v.SetTextAlignment("TOP", "LEFT")
            End If

        Else If v = pnlSkeleton Then
             'Managed by Base_Resize / DrawSkeleton
             v.SetLayoutAnimated(0, 0, 0, mBase.Width, mBase.Height)
             If v.IsInitialized Then
                 cvs.Resize(v.Width, v.Height)
                 DrawSkeleton
             End If

        Else
            'Other children
            If mPlaceContentCenter Then
                 v.SetLayoutAnimated(0, contentRect.Left + (contentRect.Width - v.Width) / 2, contentRect.Top + (contentRect.Height - v.Height) / 2, v.Width, v.Height)
            End If
        End If
    Next
    If mbAutoResize Then DoAutoResize
    inResize = False
End Sub

Private Sub BuildBoxModel As Map
	Dim box As Map = B4XDaisyBoxModel.CreateDefaultModel
	ApplySpacingSpecToBox(box, mPadding, mMargin)
	Return box
End Sub

Private Sub GetLineHeightMultiple As Float
	Dim tm As Map = B4XDaisyVariants.TailwindTextMetrics(mTextSizeSpec, mTextSize, mTextSize * 1.5)
	Dim fontPx As Float = Max(1, tm.GetDefault("font_size", mTextSize))
	Dim linePx As Float = Max(fontPx, tm.GetDefault("line_height_px", fontPx * 1.5))
	Return Max(1, linePx / fontPx)
End Sub

' Returns the pixel height needed to fully display wrapped text in the given content width.
Private Sub GetPreferredHeight(iContentWidth As Int) As Int
	If lblContent.IsInitialized = False Then
		Return Max(1dip, (mTextSize * 1.5) + 8dip)
	End If
	Dim lbl As Label = lblContent
	Dim savedW As Int = lbl.Width
	lbl.Width = Max(1dip, iContentWidth)
	lbl.SingleLine = False
	Dim sample As String = IIf(mText.Length = 0, " ", mText)
	Dim h As Int = tu.MeasureMultilineTextHeight(lbl, sample)
	Dim multiple As Float = GetLineHeightMultiple
	If multiple > 1.05 Then h = h * multiple
	lbl.Width = savedW
	Dim bm As Map = BuildBoxModel
	Dim padV As Float = bm.GetDefault("padding_top", 0) + bm.GetDefault("padding_bottom", 0)
	Return Max(1dip, h + padV + 4dip)
End Sub

' Resizes mBase to fit content. Two modes:
'   - Text-only (no external child views): height wraps text using CSS line-height math.
'   - Has external children: height = bottom of deepest child + bottom padding.
' Does NOT call Base_Resize to avoid recursion.
Private Sub DoAutoResize
	If mBase.IsInitialized = False Then Return
	If lblContent.IsInitialized = False Then Return
	' Detect external children (anything that is not lblContent or pnlSkeleton)
	Dim externalBottom As Int = 0
	Dim hasExternal As Boolean = False
	Dim i As Int
	For i = 0 To mBase.NumberOfViews - 1
		Dim v As B4XView = mBase.GetView(i)
		Dim isInternal As Boolean = (v = lblContent)
		If isInternal = False Then
			If pnlSkeleton.IsInitialized Then
				If v = pnlSkeleton Then isInternal = True
			End If
		End If
		If isInternal = False Then
			hasExternal = True
			Dim childBottom As Int = v.Top + v.Height
			If childBottom > externalBottom Then externalBottom = childBottom
		End If
	Next
	Dim bm As Map = BuildBoxModel
	Dim newH As Int
	If hasExternal Then
		Dim padBottom As Float = bm.GetDefault("padding_bottom", 0)
		Dim marginBottom As Float = bm.GetDefault("margin_bottom", 0)
		newH = Max(16dip, externalBottom + padBottom + marginBottom)
	Else
		Dim contentW As Int = Max(1dip, lblContent.Width)
		newH = GetPreferredHeight(contentW)
	End If
	If Abs(mBase.Height - newH) <= 1 Then Return
	mBase.SetLayoutAnimated(0, mBase.Left, mBase.Top, mBase.Width, newH)
	Dim host As B4XRect
	host.Initialize(0, 0, mBase.Width, newH)
	Dim outerRect As B4XRect = B4XDaisyBoxModel.ResolveOuterRect(host, bm)
	Dim contentRect As B4XRect = B4XDaisyBoxModel.ResolveContentRect(outerRect, bm)
	lblContent.SetLayoutAnimated(0, contentRect.Left, contentRect.Top, contentRect.Width, contentRect.Height)
	If pnlSkeleton.IsInitialized Then
		pnlSkeleton.SetLayoutAnimated(0, 0, 0, mBase.Width, newH)
		cvs.Resize(mBase.Width, newH)
	End If
End Sub

Private Sub ApplySpacingSpecToBox(mBox As Map, sPaddingSpec As String, sMarginSpec As String)
	Dim rtl As Boolean = False
	Dim p As String = IIf(sPaddingSpec = Null, "", sPaddingSpec.Trim)
	Dim m As String = IIf(sMarginSpec = Null, "", sMarginSpec.Trim)
	If p.Length > 0 Then
		If B4XDaisyVariants.ContainsAny(p, Array As String("p-", "px-", "py-", "pt-", "pr-", "pb-", "pl-", "ps-", "pe-")) Then
			B4XDaisyBoxModel.ApplyPaddingUtilities(mBox, p, rtl)
		Else
			Dim pv As Float = B4XDaisyBoxModel.TailwindSpacingToDip(p, 0dip)
			mBox.Put("padding_left", pv)
			mBox.Put("padding_right", pv)
			mBox.Put("padding_top", pv)
			mBox.Put("padding_bottom", pv)
		End If
	End If
	If m.Length > 0 Then
		If B4XDaisyVariants.ContainsAny(m, Array As String("m-", "mx-", "my-", "mt-", "mr-", "mb-", "ml-", "ms-", "me-", "-m-", "-mx-", "-my-", "-mt-", "-mr-", "-mb-", "-ml-", "-ms-", "-me-")) Then
			B4XDaisyBoxModel.ApplyMarginUtilities(mBox, m, rtl)
		Else
			Dim mv As Float = B4XDaisyBoxModel.TailwindSpacingToDip(m, 0dip)
			mBox.Put("margin_left", mv)
			mBox.Put("margin_right", mv)
			mBox.Put("margin_top", mv)
			mBox.Put("margin_bottom", mv)
		End If
	End If
End Sub

Public Sub AddToParent(vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int) As B4XView
	Dim empty As B4XView
	If vParent.IsInitialized = False Then Return empty
	Dim w As Int = Max(1dip, iWidth)
	Dim h As Int = Max(1dip, iHeight)
	Dim p As Panel
	p.Initialize("")
	Dim b As B4XView = p
	b.Color = xui.Color_Transparent
	b.SetLayoutAnimated(0, 0, 0, w, h)
	Dim props As Map = BuildRuntimeProps(w, h)
	Dim dummy As Label
	DesignerCreateView(b, dummy, props)
	vParent.AddView(mBase, iLeft, iTop, w, h)
	Return mBase
End Sub

Private Sub ResolvePxSizeSpec(fSizeDip As Float) As String
	Dim px As Int = Max(1, Round(fSizeDip / 1dip))
	Return px & "px"
End Sub

''' <summary>
''' Declarative mount entry (2-arg CallSub-compatible convention).
''' Mounts into the given host with automatic height; invoked internally by
''' B4XDaisyColumn/Row/Scaffold so page code stays free of AddToParent calls.
''' Returns the root view.
''' </summary>
Public Sub MountDeclarative(vHost As B4XView, iWidth As Int) As B4XView
    Return AddToParent(vHost, 0, 0, iWidth, 0)
End Sub

Public Sub View As B4XView
	Dim empty As B4XView
	If mBase.IsInitialized = False Then Return empty
	Return mBase
End Sub
Public Sub AddViewToContent(vChildView As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int)
	If mBase.IsInitialized = False Then Return
	mBase.AddView(vChildView, iLeft, iTop, iWidth, iHeight)
End Sub

Sub IsReady As Boolean
	Return mBase.IsInitialized And mBase.Width > 0 And mBase.Height > 0
End Sub

Private Sub ApplyStyle
    lblContent.TextColor = mTextColor
    lblContent.TextSize = mTextSize
    lblContent.Text = mText
    ApplyBorderVisual
    ApplyBorderVisual
    ApplyShadow
    ApplySkeletonVisual
End Sub

Private Sub ApplySkeletonVisual
	If mIsSkeleton Then
		EnsureSkeletonPanel
		pnlSkeleton.Visible = True
        pnlSkeleton.BringToFront
		StartAnimation
	Else
		StopAnimation
		If pnlSkeleton.IsInitialized Then
			pnlSkeleton.Visible = False
		End If
	End If
End Sub

Private Sub EnsureSkeletonPanel
	If pnlSkeleton.IsInitialized And pnlSkeleton.Parent.IsInitialized Then
		Return
	End If
	If pnlSkeleton.IsInitialized Then pnlSkeleton.RemoveViewFromParent
	
	Dim p As Panel
	p.Initialize("")
	pnlSkeleton = p
	pnlSkeleton.Visible = False
	mBase.AddView(pnlSkeleton, 0, 0, mBase.Width, mBase.Height)
	cvs.Initialize(pnlSkeleton)
End Sub

Public Sub StartAnimation
    mAnimStartTime = DateTime.Now
    mAnimTimer.Enabled = True
End Sub

Public Sub StopAnimation
    mAnimTimer.Enabled = False
End Sub

Private Sub AnimTimer_Tick
    ' Calculate progress using ease-in-out timing
    Dim elapsed As Long = DateTime.Now - mAnimStartTime
    Dim t As Float = (elapsed Mod mAnimDuration) / mAnimDuration
    
    ' Ease-in-out cubic
    If t < 0.5 Then
        t = 4 * t * t * t
    Else
        t = 1 - Power(-2 * t + 2, 3) / 2
    End If
    
    ' Map progress: -0.5 (-50%) -> 1.5 (150%) (Left to Right)
    mAnimProgress = -0.5 + (t * 2.0)
    
    DrawSkeleton
End Sub

Private Sub DrawSkeleton
    If pnlSkeleton.IsInitialized = False Then Return
    Dim w As Float = pnlSkeleton.Width
    Dim h As Float = pnlSkeleton.Height
    If w <= 0 Or h <= 0 Then Return
    
    cvs.ClearRect(cvs.TargetRect)
    DrawBlockSkeleton(w, h)
    cvs.Invalidate
End Sub

Private Sub DrawBlockSkeleton(fW As Float, fH As Float)
    Dim radius As Float = B4XDaisyVariants.ResolveRoundedRadiusDip(mRounded, Min(fW, fH))
    If mRounded = "rounded-box" Or mRounded = "theme" Then radius = 14dip
    
    ' Draw base rounded rectangle
    Dim basePath As B4XPath
    basePath.InitializeRoundedRect(CreateRect(0, 0, fW, fH), radius)
    cvs.DrawPath(basePath, mSkeletonBaseColor, True, 0)
    
    Dim shimmerCenter As Float = mAnimProgress * fW
    Dim shimmerWidth As Float = fW * 0.2
    Dim numStrips As Int = 30
    Dim stripW As Float = shimmerWidth * 2 / numStrips
    Dim skew As Float = fH

    ' ---- SAVE & CLIP the native canvas to the rounded rect ----
    #If B4A
    Dim jo As JavaObject = cvs
    Dim b4aCanvas As JavaObject = jo.GetFieldJO("cvs")       ' B4XCanvas ? B4A Canvas
    Dim nativeCanvas As JavaObject = b4aCanvas.GetFieldJO("canvas") ' B4A Canvas ? android.graphics.Canvas
    
    Dim clipPath As JavaObject
    clipPath.InitializeNewInstance("android.graphics.Path", Null)
    Dim f0 As Float = 0
    Dim rectF As JavaObject
    rectF.InitializeNewInstance("android.graphics.RectF", Array(f0, f0, fW, fH))
    Dim pathDir As JavaObject
    pathDir.InitializeStatic("android.graphics.Path.Direction")
    clipPath.RunMethod("addRoundRect", Array(rectF, radius, radius, pathDir.GetField("CW")))
    
    nativeCanvas.RunMethod("save", Null)
    nativeCanvas.RunMethod("clipPath", Array(clipPath))
    #End If
    
    ' Draw shimmer strips (now clipped automatically)
    For i = 0 To numStrips - 1
        Dim stripX As Float = shimmerCenter - shimmerWidth + (i * stripW)
        If stripX + stripW + skew < 0 Or stripX > fW Then Continue
        
        Dim distFromCenter As Float = Abs((i - numStrips / 2.0) / (numStrips / 2.0))
        Dim alpha As Int = Max(0, 255 * (1 - distFromCenter * distFromCenter))
        Dim stripColor As Int = SetAlpha(mSkeletonShimmerColor, alpha)
        
        Dim p As B4XPath
        p.Initialize(stripX + skew, 0)
        p.LineTo(stripX + skew + stripW, 0)
        p.LineTo(stripX + stripW, fH)
        p.LineTo(stripX, fH)
        cvs.DrawPath(p, stripColor, True, 0)
    Next
    
    ' ---- RESTORE canvas (removes the clip) ----
    #If B4A
    nativeCanvas.RunMethod("restore", Null)
    #End If
End Sub


Private Sub SetAlpha (iColor As Int, iAlpha As Int) As Int
    Dim r As Int = Bit.And(Bit.ShiftRight(iColor, 16), 0xFF)
    Dim g As Int = Bit.And(Bit.ShiftRight(iColor, 8), 0xFF)
    Dim b As Int = Bit.And(iColor, 0xFF)
    Return Bit.Or(Bit.ShiftLeft(iAlpha, 24), Bit.Or(Bit.ShiftLeft(r, 16), Bit.Or(Bit.ShiftLeft(g, 8), b)))
End Sub

Private Sub CreateRect(fLeft As Float, fTop As Float, fRight As Float, fBottom As Float) As B4XRect
	Dim r As B4XRect
	r.Initialize(fLeft, fTop, fRight, fBottom)
	Return r
End Sub





Private Sub ApplyBorderVisual
	Dim bw As Int = Max(0, mBorderWidth)
	Dim radius As Float
	If mRounded = "rounded-box" Or mRounded = "theme" Then
		radius = 8dip
	Else If mRounded <> "none" Then
		radius = B4XDaisyVariants.ResolveRoundedRadiusDip(mRounded, Min(mBase.Width, mBase.Height))
	Else
		radius = 0
	End If
	Dim style As String = NormalizeBorderStyle(mBorderStyle)
	
	If style = "none" Or style = "hidden" Or bw = 0 Then
		mBase.SetColorAndBorder(mBackgroundColor, 0, xui.Color_Transparent, radius)
		Return
	End If
	
	#If B4A
	Try
		Select Case style
			Case "solid"
				ApplySingleStrokeNative(bw, mBorderColor, radius, 0, 0)
				Return
			Case "dashed"
				ApplySingleStrokeNative(bw, mBorderColor, radius, Max(4dip, bw * 3), Max(3dip, bw * 2))
				Return
			Case "dotted"
				Dim dotW As Int = Max(1dip, bw)
				ApplySingleStrokeNative(dotW, mBorderColor, radius, dotW, Max(2dip, dotW * 1.5))
				Return
			Case "double"
				If ApplyDoubleBorderNative(bw, mBorderColor, radius) Then Return
			Case "groove"
				If ApplyGrooveRidgeNative(True, bw, mBorderColor, radius) Then Return
			Case "ridge"
				If ApplyGrooveRidgeNative(False, bw, mBorderColor, radius) Then Return
			Case "inset"
				If ApplyInsetOutsetNative(True, bw, mBorderColor, radius) Then Return
			Case "outset"
				If ApplyInsetOutsetNative(False, bw, mBorderColor, radius) Then Return
		End Select
		'Fallback branch for unknown style token on B4A
		ApplySingleStrokeNative(bw, mBorderColor, radius, 0, 0)
		Return
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDivision.ApplyBorderVisual: " & LastException.Message)
	End Try 'ignore
#End If
	
	mBase.SetColorAndBorder(mBackgroundColor, bw, mBorderColor, radius)
End Sub

#If B4A
Private Sub ApplySingleStrokeNative(iStrokeWidth As Int, iStrokeColor As Int, fRadius As Float, fDashWidth As Float, fDashGap As Float)
	Dim gd As JavaObject = CreateSolidDrawable(mBackgroundColor, fRadius, 0, 0)
	If fDashWidth > 0 And fDashGap > 0 Then
		gd.RunMethod("setStroke", Array(iStrokeWidth, iStrokeColor, fDashWidth, fDashGap))
	Else
		gd.RunMethod("setStroke", Array(iStrokeWidth, iStrokeColor))
	End If
	SetNativeBackground(gd)
End Sub

Private Sub ApplyDoubleBorderNative(iBorderWidth As Int, iBorderColor As Int, fRadius As Float) As Boolean
	If iBorderWidth <= 1dip Then
		ApplySingleStrokeNative(iBorderWidth, iBorderColor, fRadius, 0, 0)
		Return True
	End If
	Dim lineW As Int = Max(1dip, iBorderWidth / 3)
	Dim gapW As Int = Max(1dip, iBorderWidth - (lineW * 2))
	Dim innerInset As Int = lineW + gapW

	Dim baseFill As JavaObject = CreateSolidDrawable(mBackgroundColor, fRadius, 0, 0)
	Dim outerStroke As JavaObject = CreateSolidDrawable(xui.Color_Transparent, fRadius, lineW, iBorderColor)
	Dim innerRadius As Float = Max(0, fRadius - innerInset)
	Dim innerStroke As JavaObject = CreateSolidDrawable(xui.Color_Transparent, innerRadius, lineW, iBorderColor)

	Dim layers(3) As Object
	layers(0) = baseFill
	layers(1) = outerStroke
	layers(2) = innerStroke
	Dim ld As JavaObject
	ld.InitializeNewInstance("android.graphics.drawable.LayerDrawable", Array(layers))
	ld.RunMethod("setLayerInset", Array(2, innerInset, innerInset, innerInset, innerInset))
	SetNativeBackground(ld)
	Return True
End Sub

Private Sub ApplyInsetOutsetNative(bIsInset As Boolean, iBorderWidth As Int, iBorderColor As Int, fRadius As Float) As Boolean
	Dim styleName As String
	If bIsInset Then
		styleName = "inset"
	Else
		styleName = "outset"
	End If
	Dim factors As Map = ResolveReliefFactors(styleName, False)
	Dim dark As Int = ShiftColor(iBorderColor, factors.Get("dark"))
	Dim light As Int = ShiftColor(iBorderColor, factors.Get("light"))
	Dim c1 As Int
	Dim c2 As Int
	If bIsInset Then
		c1 = dark : c2 = light
	Else
		c1 = light : c2 = dark
	End If

	Dim outerGrad As JavaObject = CreateGradientFillDrawable(c1, c2, fRadius)
	Dim innerRadius As Float = Max(0, fRadius - iBorderWidth)
	Dim innerFill As JavaObject = CreateSolidDrawable(mBackgroundColor, innerRadius, 0, 0)

	Dim layers(2) As Object
	layers(0) = outerGrad
	layers(1) = innerFill
	Dim ld As JavaObject
	ld.InitializeNewInstance("android.graphics.drawable.LayerDrawable", Array(layers))
	ld.RunMethod("setLayerInset", Array(1, iBorderWidth, iBorderWidth, iBorderWidth, iBorderWidth))
	SetNativeBackground(ld)
	Return True
End Sub

Private Sub ApplyGrooveRidgeNative(bIsGroove As Boolean, iBorderWidth As Int, iBorderColor As Int, fRadius As Float) As Boolean
	If iBorderWidth <= 1dip Then
		ApplySingleStrokeNative(iBorderWidth, iBorderColor, fRadius, 0, 0)
		Return True
	End If

	Dim styleName As String
	If bIsGroove Then
		styleName = "groove"
	Else
		styleName = "ridge"
	End If
	Dim factors As Map = ResolveReliefFactors(styleName, True)
	Dim dark As Int = ShiftColor(iBorderColor, factors.Get("dark"))
	Dim light As Int = ShiftColor(iBorderColor, factors.Get("light"))
	Dim outerA As Int
	Dim outerB As Int
	Dim innerA As Int
	Dim innerB As Int
	If bIsGroove Then
		outerA = dark : outerB = light
		innerA = light : innerB = dark
	Else
		outerA = light : outerB = dark
		innerA = dark : innerB = light
	End If

	Dim outerW As Int = Max(1dip, iBorderWidth / 2)
	Dim innerW As Int = Max(1dip, iBorderWidth - outerW)
	Dim totalInset As Int = outerW + innerW

	Dim outerGrad As JavaObject = CreateGradientFillDrawable(outerA, outerB, fRadius)
	Dim innerRadius As Float = Max(0, fRadius - outerW)
	Dim innerGrad As JavaObject = CreateGradientFillDrawable(innerA, innerB, innerRadius)
	Dim fillRadius As Float = Max(0, fRadius - totalInset)
	Dim centerFill As JavaObject = CreateSolidDrawable(mBackgroundColor, fillRadius, 0, 0)

	Dim layers(3) As Object
	layers(0) = outerGrad
	layers(1) = innerGrad
	layers(2) = centerFill
	Dim ld As JavaObject
	ld.InitializeNewInstance("android.graphics.drawable.LayerDrawable", Array(layers))
	ld.RunMethod("setLayerInset", Array(1, outerW, outerW, outerW, outerW))
	ld.RunMethod("setLayerInset", Array(2, totalInset, totalInset, totalInset, totalInset))
	SetNativeBackground(ld)
	Return True
End Sub

Private Sub CreateSolidDrawable(iFillColor As Int, fRadius As Float, iStrokeWidth As Int, iStrokeColor As Int) As JavaObject
	Dim gd As JavaObject
	gd.InitializeNewInstance("android.graphics.drawable.GradientDrawable", Null)
	gd.RunMethod("setShape", Array(0)) 'RECTANGLE
	gd.RunMethod("setColor", Array(iFillColor))
	gd.RunMethod("setCornerRadius", Array(fRadius))
	If iStrokeWidth > 0 Then gd.RunMethod("setStroke", Array(iStrokeWidth, iStrokeColor))
	Return gd
End Sub

Private Sub CreateGradientFillDrawable(iColorStart As Int, iColorEnd As Int, fRadius As Float) As JavaObject
	Dim gd As JavaObject
	gd.InitializeNewInstance("android.graphics.drawable.GradientDrawable", Null)
	gd.RunMethod("setShape", Array(0)) 'RECTANGLE
	Dim orient As JavaObject
	orient.InitializeStatic("android.graphics.drawable.GradientDrawable$Orientation")
	gd.RunMethod("setOrientation", Array(orient.GetField("TL_BR")))
	Dim cols(2) As Int
	cols(0) = iColorStart
	cols(1) = iColorEnd
	gd.RunMethod("setColors", Array(cols))
	gd.RunMethod("setCornerRadius", Array(fRadius))
	Return gd
End Sub

Private Sub SetNativeBackground(joDrawable As JavaObject)
	Dim jo As JavaObject = mBase
	jo.RunMethod("setBackground", Array(joDrawable))
End Sub
#End If

Private Sub ApplyShadow
    B4XDaisyVariants.ApplyElevation(mBase, mShadow)
End Sub

'Getters and Setters

Public Sub setWidth(oValue As Object)
    mWidth = Max(1dip, B4XDaisyVariants.TailwindSizeToDip(oValue, B4XDaisyVariants.ResolveWidthBase(mBase, mWidth)))
    mWidthExplicit = True
    If mBase.IsInitialized = False Then Return
    Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getWidth As Object
    Return mWidth
End Sub

Public Sub setHeight(oValue As Object)
	Dim s As String = IIf(oValue = Null, "", (oValue & "").ToLowerCase.Trim)
	If s = "auto" Or s = "h-auto" Then
		mbAutoResize = True
		mHeightExplicit = False
		If mBase.IsInitialized Then Base_Resize(mBase.Width, mBase.Height)
		Return
	End If
    mHeight = Max(1dip, B4XDaisyVariants.TailwindSizeToDip(oValue, B4XDaisyVariants.ResolveHeightBase(mBase, mHeight)))
    mHeightExplicit = True
    If mBase.IsInitialized = False Then Return
    Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getHeight As Object
	Return mHeight
End Sub

Public Sub setPadding(sValue As String)
	mPadding = IIf(sValue = Null, "", sValue)
	If mBase.IsInitialized = False Then Return
	ApplyStyle
End Sub

Public Sub getPadding As String
	Return mPadding
End Sub

Public Sub setMargin(sValue As String)
	mMargin = IIf(sValue = Null, "", sValue)
	If mBase.IsInitialized = False Then Return
	ApplyStyle
End Sub

Public Sub getMargin As String
	Return mMargin
End Sub

Public Sub setBackgroundColor(iColor As Int)
	mBackgroundColor = iColor
	If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getBackgroundColor As Int
    Return mBackgroundColor
End Sub

Public Sub setBackgroundColorVariant(sVariantName As String)
    Dim c As Int = B4XDaisyVariants.ResolveBackgroundColorVariant(sVariantName, mBackgroundColor)
    setBackgroundColor(c)
End Sub

Public Sub setTextColor(iColor As Int)
    mTextColor = iColor
    If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getTextColor As Int
    Return mTextColor
End Sub

Public Sub setTextColorVariant(sVariantName As String)
    Dim c As Int = B4XDaisyVariants.ResolveTextColorVariant(sVariantName, mTextColor)
    setTextColor(c)
End Sub

Public Sub setVariant(sValue As String)
    mVariant = B4XDaisyVariants.NormalizeVariant(sValue)
    ' Reset colors to defaults to ensure variant colors take full effect.
    mTextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", xui.Color_Black)
    mBackgroundColor = xui.Color_Transparent
    If mBase.IsInitialized = False Then Return
    ApplyVariantColors
    ApplyStyle
End Sub

Public Sub getVariant As String
    Return mVariant
End Sub

Private Sub ApplyVariantColors
    If mVariant = "none" Then Return
    Dim p As Map = B4XDaisyVariants.GetVariantPalette
    mBackgroundColor = B4XDaisyVariants.ResolveVariantColor(p, mVariant, "back", mBackgroundColor)
    mTextColor = B4XDaisyVariants.ResolveVariantColor(p, mVariant, "text", mTextColor)
End Sub

Public Sub setTextSize(oValue As Object)
    mTextSizeSpec = oValue
    mTextSize = ResolveTextSize(oValue)
    If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getTextSize As Float
    Return mTextSize
End Sub

Private Sub ResolveTextSize(oValue As Object) As Float
    If oValue = Null Then Return 16dip
    If IsNumber(oValue) Then Return Max(1, oValue)
    Dim s As String = oValue
    s = s.Trim
    If s.Length = 0 Then Return 16dip
    If IsNumber(s) Then Return Max(1, s)
    Dim tm As Map = B4XDaisyVariants.TailwindTextMetrics(s, 16dip, 16dip * 1.4)
    Return Max(1, tm.GetDefault("font_size", 16dip))
End Sub

Public Sub setText(sText As String)
    mText = sText
    If mBase.IsInitialized = False Then Return
    ApplyStyle
    Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getText As String
    Return mText
End Sub

Public Sub setRoundedBox(bValue As Boolean)
    If bValue Then
        setRounded("rounded-box")
    Else
        setRounded("rounded-none")
    End If
End Sub

Public Sub getRoundedBox As Boolean
    Return (mRounded = "rounded-box" Or mRounded = "theme")
End Sub



Public Sub setRounded(sValue As String)
    mRounded = IIf(sValue = Null, "none", sValue)
    If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getRounded As String
    Return mRounded
End Sub



Public Sub setShadow(sValue As String)
    mShadow = B4XDaisyVariants.NormalizeShadow(sValue)
    If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getShadow As String
    Return mShadow
End Sub

Public Sub setPlaceContentCenter(bValue As Boolean)
    mPlaceContentCenter = bValue
    If mBase.IsInitialized = False Then Return
    Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getPlaceContentCenter As Boolean
    Return mPlaceContentCenter
End Sub

Public Sub setBorderWidth(iValue As Int)
    mBorderWidth = iValue
    If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getBorderWidth As Int
    Return mBorderWidth
End Sub

Public Sub setBorderColor(iValue As Int)
    mBorderColor = iValue
    If mBase.IsInitialized = False Then Return
    ApplyStyle
End Sub

Public Sub getBorderColor As Int
    Return mBorderColor
End Sub

Public Sub setBorderColorVariant(sVariantName As String)
	Dim c As Int = B4XDaisyVariants.ResolveBorderColorVariant(sVariantName, mBorderColor)
	setBorderColor(c)
End Sub

Public Sub setBorderStyle(sValue As String)
	mBorderStyle = NormalizeBorderStyle(sValue)
	If mBase.IsInitialized = False Then Return
	ApplyStyle
End Sub

Public Sub getBorderStyle As String
	Return mBorderStyle
End Sub

Public Sub setBorderReliefStrength(iValue As Int)
	mBorderReliefStrength = ClampReliefStrength(iValue)
	If mBase.IsInitialized = False Then Return
	ApplyStyle
End Sub

Public Sub getBorderReliefStrength As Int
	Return mBorderReliefStrength
End Sub

Public Sub setAutoReliefByStyle(bValue As Boolean)
	mAutoReliefByStyle = bValue
	If mBase.IsInitialized = False Then Return
	ApplyStyle
End Sub

Public Sub getAutoReliefByStyle As Boolean
	Return mAutoReliefByStyle
End Sub

Public Sub setTag(oValue As Object)
	mTag = oValue
End Sub

Public Sub getTag As Object
	Return mTag
End Sub

Public Sub setIsSkeleton(bValue As Boolean)
	If mIsSkeleton = bValue Then Return
	mIsSkeleton = bValue
	If mBase.IsInitialized = False Then Return
	ApplyStyle
End Sub

Public Sub getIsSkeleton As Boolean
	Return mIsSkeleton
End Sub

Public Sub setAutoResize(bValue As Boolean)
	mbAutoResize = bValue
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getAutoResize As Boolean
	Return mbAutoResize
End Sub

' Helpers






Private Sub NormalizeBorderStyle(sValue As String) As String
	If sValue = Null Then Return "solid"
	Dim s As String = sValue.ToLowerCase.Trim
	Select Case s
		Case "none", "hidden", "solid", "double", "dashed", "dotted", "groove", "ridge", "inset", "outset"
			Return s
		Case Else
			Return "solid"
	End Select
End Sub

Private Sub ClampReliefStrength(iValue As Int) As Int
	Return Max(0, Min(100, iValue))
End Sub

Private Sub ResolveReliefFactors(sStyleName As String, bStrong As Boolean) As Map
	Dim effectiveStrength As Int = EffectiveReliefStrength(sStyleName, bStrong)
	Dim t As Float = ClampReliefStrength(effectiveStrength) / 100
	If bStrong = False Then t = t * 0.82
	Dim darkFactor As Float = 1 - (0.42 * t)
	Dim lightFactor As Float = 1 + (0.34 * t)
	Return CreateMap("dark": darkFactor, "light": lightFactor)
End Sub

Private Sub EffectiveReliefStrength(sStyleName As String, bStrong As Boolean) As Int
	Dim manual As Int = ClampReliefStrength(mBorderReliefStrength)
	If mAutoReliefByStyle = False Then Return manual
	
	Dim s As String = NormalizeBorderStyle(sStyleName)
	Select Case s
		Case "inset", "outset"
			Return RELIEF_PRESET_INSET_OUTSET
		Case "groove", "ridge"
			Return RELIEF_PRESET_GROOVE_RIDGE
		Case Else
			If bStrong Then
				Return Max(manual, RELIEF_PRESET_GROOVE_RIDGE)
			Else
				Return Max(manual, RELIEF_PRESET_INSET_OUTSET)
			End If
	End Select
End Sub

Private Sub ShiftColor(iColor As Int, fFactor As Float) As Int
	Dim a As Int = Bit.And(Bit.ShiftRight(iColor, 24), 0xFF)
	Dim r As Int = Bit.And(Bit.ShiftRight(iColor, 16), 0xFF)
	Dim g As Int = Bit.And(Bit.ShiftRight(iColor, 8), 0xFF)
	Dim b As Int = Bit.And(iColor, 0xFF)
	r = Max(0, Min(255, r * fFactor))
	g = Max(0, Min(255, g * fFactor))
	b = Max(0, Min(255, b * fFactor))
	Return Bit.Or(Bit.ShiftLeft(a, 24), Bit.Or(Bit.ShiftLeft(r, 16), Bit.Or(Bit.ShiftLeft(g, 8), b)))
End Sub

Private Sub lblContent_Click
	RaiseClick
End Sub

Private Sub RaiseClick
	Dim payload As Object = mTag
	If payload = Null Then payload = mBase
	If xui.SubExists(mCallBack, mEventName & "_Click", 1) Then
		CallSub2(mCallBack, mEventName & "_Click", payload)
	Else If xui.SubExists(mCallBack, mEventName & "_Click", 0) Then
		CallSub(mCallBack, mEventName & "_Click")
	End If
End Sub

Public Sub GetComputedHeight As Int
	If mBase.IsInitialized = False Then Return 0
	Return mBase.Height
End Sub

Public Sub RemoveViewFromParent
	If mBase.IsInitialized Then mBase.RemoveViewFromParent
End Sub


#Region B4XView Layout Wrapper Methods
Public Sub SetLayoutAnimated(iDuration As Int, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int)
	If mBase.IsInitialized Then mBase.SetLayoutAnimated(iDuration, iLeft, iTop, iWidth, iHeight)
End Sub

Public Sub setLeft(iValue As Int)
	If mBase.IsInitialized Then mBase.Left = iValue
End Sub

Public Sub getLeft As Int
	If mBase.IsInitialized Then Return mBase.Left
	Return 0
End Sub

Public Sub setTop(iValue As Int)
	If mBase.IsInitialized Then mBase.Top = iValue
End Sub

Public Sub getTop As Int
	If mBase.IsInitialized Then Return mBase.Top
	Return 0
End Sub

#End Region

#Region B4XView Z-Order and Visibility Methods
Public Sub BringToFront
	If mBase.IsInitialized Then mBase.BringToFront
End Sub

Public Sub SendToBack
	If mBase.IsInitialized Then mBase.SendToBack
End Sub

Public Sub setVisible(bValue As Boolean)
	If mBase.IsInitialized Then mBase.Visible = bValue
End Sub

Public Sub getVisible As Boolean
	If mBase.IsInitialized Then Return mBase.Visible
	Return False
End Sub

#End Region