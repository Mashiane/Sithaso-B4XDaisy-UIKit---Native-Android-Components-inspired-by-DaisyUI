B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@

#Event: Click (Tag As Object)

#DesignerProperty: Key: SvgAsset, DisplayName: SVG Asset, FieldType: String, DefaultValue:, Description: SVG file name from assets or full local path
#DesignerProperty: Key: Width, DisplayName: Width, FieldType: String, DefaultValue: w-6, Description: Tailwind size token or CSS size (eg w-6, 24px, 2rem)
#DesignerProperty: Key: Height, DisplayName: Height, FieldType: String, DefaultValue: h-6, Description: Tailwind size token or CSS size (eg h-6, 24px, 2rem)
#DesignerProperty: Key: Color, DisplayName: Color, FieldType: Color, DefaultValue: 0xFF3B82F6, Description: Icon color used when Preserve Colors is False
#DesignerProperty: Key: PreserveColors, DisplayName: Preserve Original Colors, FieldType: Boolean, DefaultValue: False, Description: Keep original SVG colors instead of applying tint color
#DesignerProperty: Key: Padding, DisplayName: Padding, FieldType: Int, DefaultValue: 0, Description: Inner padding in dip around the icon
#DesignerProperty: Key: BorderWidth, DisplayName: Border Width, FieldType: Int, DefaultValue: 0, Description: Border width in dip
#DesignerProperty: Key: BorderColor, DisplayName: Border Color, FieldType: Color, DefaultValue: 0x00000000, Description: Border color (transparent by default)
#DesignerProperty: Key: BackgroundColor, DisplayName: Background Color, FieldType: Color, DefaultValue: 0x00000000, Description: Background fill color (transparent by default)
#DesignerProperty: Key: Rounded, DisplayName: Rounded, FieldType: String, DefaultValue: rounded-none, List: theme|rounded-none|rounded-sm|rounded|rounded-md|rounded-lg|rounded-xl|rounded-2xl|rounded-3xl|rounded-full|rounded-box|rounded-field|rounded-selector, Description: Corner radius token.
#DesignerProperty: Key: Variant, DisplayName: Variant, FieldType: String, DefaultValue: none, List: none|neutral|primary|secondary|accent|info|success|warning|error, Description: DaisyUI semantic color variant (sets icon color).
#DesignerProperty: Key: Clickable, DisplayName: Clickable, FieldType: Boolean, DefaultValue: True, Description: When False, touch events pass through to parent (useful inside clickable list rows)
#DesignerProperty: Key: SvgContent, DisplayName: SVG Content, FieldType: String, DefaultValue:, Description: SVG inline string content.
#DesignerProperty: Key: SvgFile, DisplayName: SVG File, FieldType: String, DefaultValue:, Description: SVG file name from assets.

#IgnoreWarnings:12
Sub Class_Globals
	Private mEventName As String 'ignore
	Private mCallBack As Object 'ignore
	Public mBase As B4XView
	Private xui As XUI

	Private ivNative As B4XView

	Private mWidth As Float = 24dip
	Private mHeight As Float = 24dip
	Private mWidthExplicit As Boolean = False
	Private mHeightExplicit As Boolean = False
	Private SvgAssetPath As String = ""
	Private SvgMarkup As String = ""
	Private IconColor As Int = 0xFF3B82F6
	Private mPreserveColors As Boolean = False
	Private LastRenderer As String = ""
	Private mPadding As Float = 0dip
	Private mBorderWidth As Float = 0dip
	Private mBorderColor As Int = xui.Color_Transparent
	Private mBackgroundColor As Int = xui.Color_Transparent
	Private mRounded As String = "rounded-none"
	Private mVariant As String = "none"
	Private mTag As Object
	Private mClickable As Boolean = True
	Private inResize As Boolean = False
	Private mRenderPending As Boolean = False
	' Intended render size (set in Base_Resize). Used by TryRenderNative instead of
	' ivNative.Width/Height, because Android getWidth() lags behind SetLayoutAnimated
	' (layout applies next frame). Reading ivNative.Width at render time yields the
	' stale 1dip initial size, so the bitmap renders 1x1 and FIT_XY stretches it blank.
	Private mRenderW As Int = 0
	Private mRenderH As Int = 0
End Sub

Public Sub Initialize (oCallback As Object, sEventName As String)
	mEventName = sEventName
	mCallBack = oCallback
End Sub

Private Sub mBase_Click
    If mClickable = False Then Return
    Dim payload As Object = mTag
    If payload = Null Then payload = mBase
    
    If xui.SubExists(mCallBack, mEventName & "_Click", 1) Then
        CallSub2(mCallBack, mEventName & "_Click", payload)
    Else If xui.SubExists(mCallBack, mEventName & "_Click", 0) Then
        CallSub(mCallBack, mEventName & "_Click")
    End If
End Sub

Public Sub CreateView(iWidth As Int, iHeight As Int) As B4XView
	Dim p As Panel
	p.Initialize("mBase")
	Dim b As B4XView = p
	b.Color = xui.Color_Transparent
	b.SetLayoutAnimated(0, 0, 0, iWidth, iHeight)
	Dim props As Map = BuildRuntimeProps(iWidth, iHeight)
	Dim dummy As Label
	DesignerCreateView(b, dummy, props)
	Base_Resize(iWidth, iHeight)
	Return mBase
End Sub

Private Sub ResolvePxSizeSpec(fSizeDip As Float) As String
	Dim px As Int = Max(1, Round(fSizeDip / 1dip))
	Return px & "px"
End Sub

Public Sub DesignerCreateView (oBase As Object, lblLbl As Label, mProps As Map)
	mBase = oBase
	If mTag = Null Then mTag = mBase.Tag
	mBase.Tag = Me
	mBase.Color = xui.Color_Transparent

	Dim iv As ImageView
	iv.Initialize("")
	ivNative = iv
	ivNative.Color = xui.Color_Transparent
	mBase.AddView(ivNative, 0, 0, 1dip, 1dip)

	ConfigureNativeView
	ApplyDesignerProps(mProps)
	' Apply clickable state to native views
	#If B4A
	' On B4A, ivNative must never be clickable - it has no click listener
	' and would consume touches without forwarding them to mBase.
	If ivNative.IsInitialized Then
		Dim joIv As JavaObject = ivNative
		joIv.RunMethod("setClickable", Array(False))
	End If
	If mClickable = False Then
		Dim joClickable As JavaObject = mBase
		joClickable.RunMethod("setClickable", Array(False))
	End If
	#Else If B4J
	If mClickable = False Then
		mBase.Enabled = False
		If ivNative.IsInitialized Then ivNative.Enabled = False
	End If
	#Else If B4i
	If mClickable = False Then
		mBase.Enabled = False
		If ivNative.IsInitialized Then ivNative.Enabled = False
	End If
	#End If
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Private Sub ConfigureNativeView
	#If B4A
	Try
		Dim jo As JavaObject = ivNative
		jo.RunMethod("setBackgroundColor", Array(0))
		jo.RunMethod("setScaleType", Array(CreateScaleTypeFitXy))
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisySvgIcon.ConfigureNativeView: " & LastException.Message)
	End Try 'ignore
	#End If
End Sub

Private Sub CreateScaleTypeFitXy As Object
	#If B4A
	Dim jo As JavaObject
	jo.InitializeStatic("android.widget.ImageView$ScaleType")
	Return jo.GetField("FIT_XY")
	#Else
	Return Null
	#End If
End Sub

Private Sub ApplyDesignerProps(mProps As Map)
	mWidth = Max(1dip, B4XDaisyVariants.GetPropSizeDip(mProps, "Width", "w-6"))
	mHeight = Max(1dip, B4XDaisyVariants.GetPropSizeDip(mProps, "Height", "h-6"))
	IconColor = B4XDaisyVariants.GetPropColor(mProps, "Color", B4XDaisyVariants.GetTokenColor("--color-accent", 0xFF3B82F6))
	mPreserveColors = B4XDaisyVariants.GetPropBool(mProps, "PreserveColors", mPreserveColors)
	mPadding = Max(0, B4XDaisyVariants.GetPropFloat(mProps, "Padding", 0))
	mBorderWidth = Max(0, B4XDaisyVariants.GetPropFloat(mProps, "BorderWidth", 0))
	mBorderColor = B4XDaisyVariants.GetPropColor(mProps, "BorderColor", 0x00000000)
	mBackgroundColor = B4XDaisyVariants.GetPropColor(mProps, "BackgroundColor", 0x00000000)
	mRounded = B4XDaisyVariants.GetPropString(mProps, "Rounded", mRounded)

	' Backward compatibility: migrate legacy RoundedBox=True
	If mProps.ContainsKey("RoundedBox") Then
	    Dim bLegacyBox As Boolean = B4XDaisyVariants.GetPropBool(mProps, "RoundedBox", False)
	    If bLegacyBox And (mRounded = "theme" Or mRounded = "") Then
	        mRounded = "rounded-box"
	    End If
	End If
	If mProps.ContainsKey("Width") Then mWidthExplicit = True
	If mProps.ContainsKey("Height") Then mHeightExplicit = True
	setSvgAsset(B4XDaisyVariants.GetPropString(mProps, "SvgAsset", SvgAssetPath))
	Dim v As String = B4XDaisyVariants.NormalizeVariant(B4XDaisyVariants.GetPropString(mProps, "Variant", "none"))
	If v <> "none" Then
		IconColor = B4XDaisyVariants.ResolveVariantColor(B4XDaisyVariants.GetVariantPalette, v, "back", IconColor)
	End If
	mVariant = v
	mClickable = B4XDaisyVariants.GetPropBool(mProps, "Clickable", mClickable)
	SvgMarkup = B4XDaisyVariants.GetPropString(mProps, "SvgContent", SvgMarkup)
	Dim fName As String = B4XDaisyVariants.GetPropString(mProps, "SvgFile", "")
	If fName.Length > 0 Then setSvgFile(File.DirAssets, fName)
End Sub

Private Sub BuildRuntimeProps(iWidth As Int, iHeight As Int) As Map
	Dim props As Map
	props.Initialize
	props.Put("Width", ResolvePxSizeSpec(iWidth))
	props.Put("Height", ResolvePxSizeSpec(iHeight))
	props.Put("SvgAsset", SvgAssetPath)
	props.Put("Color", IconColor)
	props.Put("PreserveColors", mPreserveColors)
	props.Put("Padding", mPadding)
	props.Put("BorderWidth", mBorderWidth)
	props.Put("BorderColor", mBorderColor)
	props.Put("BackgroundColor", mBackgroundColor)
	props.Put("Rounded", mRounded)
	props.Put("Variant", mVariant)
	props.Put("Clickable", mClickable)
	props.Put("SvgContent", SvgMarkup)
	Return props
End Sub







Public Sub Base_Resize (dWidth As Double, dHeight As Double)
	If mBase.IsInitialized = False Then Return
	If ivNative.IsInitialized = False Then Return

	If inResize Then Return
	inResize = True
	Dim hostW As Int = Max(1dip, dWidth)
	Dim hostH As Int = Max(1dip, dHeight)
	If mBase.Width <> hostW Or mBase.Height <> hostH Then
		mBase.SetLayoutAnimated(0, mBase.Left, mBase.Top, hostW, hostH)
	End If
	Dim box As Map = BuildBoxModel
	Dim hostRect As B4XRect
	hostRect.Initialize(0, 0, hostW, hostH)
	Dim borderRect As B4XRect = B4XDaisyBoxModel.ResolveBorderRect(hostRect, box)
	Dim contentAbs As B4XRect = B4XDaisyBoxModel.ResolveContentRect(borderRect, box)
	Dim contentRect As B4XRect = B4XDaisyBoxModel.ToLocalRect(contentAbs, hostRect)
	ApplySurfaceStyle(box)
	Dim contentW As Int = Max(1dip, Round(contentRect.Width))
	Dim contentH As Int = Max(1dip, Round(contentRect.Height))
	Dim drawW As Int = Min(contentW, Max(1dip, Round(mWidth)))
	Dim drawH As Int = Min(contentH, Max(1dip, Round(mHeight)))
	mRenderW = drawW
	mRenderH = drawH
	Dim x As Int = Round(contentRect.Left + (contentW - drawW) / 2)
	Dim y As Int = Round(contentRect.Top + (contentH - drawH) / 2)

	ivNative.SetLayoutAnimated(0, x, y, drawW, drawH)
	RenderSvg
	inResize = False
End Sub

Public Sub ResizeToParent(vParentView As B4XView)
	If vParentView.IsInitialized = False Then Return
	Base_Resize(vParentView.Width, vParentView.Height)
End Sub

Public Sub AddToParent(vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int) As B4XView
	Dim empty As B4XView
	If vParent.IsInitialized = False Then Return empty
	Dim w As Int = iWidth
	If w <= 0 Then w = mWidth
	If w <= 0 Then w = 24dip
	Dim h As Int = iHeight
	If h <= 0 Then h = mHeight
	If h <= 0 Then h = w
	Dim p As Panel
	p.Initialize("mBase")
	Dim b As B4XView = p
	b.Color = xui.Color_Transparent
	b.SetLayoutAnimated(0, 0, 0, w, h)
	Dim props As Map = BuildRuntimeProps(w, h)
	Dim dummy As Label
	DesignerCreateView(b, dummy, props)
	vParent.AddView(mBase, iLeft, iTop, w, h)
	Base_Resize(w, h)
	Return mBase
End Sub

''' <summary>
''' Declarative mount entry (2-arg CallSub-compatible convention).
''' Mounts into the given host with automatic height; invoked internally by
''' B4XDaisyColumn/Row/Scaffold so page code stays free of AddToParent calls.
''' Returns the root view.
''' </summary>
Public Sub MountDeclarative(vHost As B4XView, iWidth As Int) As B4XView
    Dim w As Int = iWidth
    If w <= 0 Or w >= 100%x Then w = mWidth
    If w <= 0 Then w = 24dip
    Dim h As Int = mHeight
    If h <= 0 Then h = w
    Return AddToParent(vHost, 0, 0, w, h)
End Sub

Public Sub Reflow(iWidth As Int) As Int
    Dim w As Int = iWidth
    If w <= 0 Or w >= 100%x Then w = getPreferredWidth
    Dim h As Int = getPreferredHeight
    Base_Resize(w, h)
    Return h
End Sub

Public Sub getPreferredWidth As Int
    If mWidth > 0 And mWidth < 100%x Then Return mWidth
    If mBase.IsInitialized And mBase.Width > 0 And mBase.Width < 100%x Then Return mBase.Width
    Return 24dip
End Sub

Public Sub getPreferredHeight As Int
    If mHeight > 0 Then Return mHeight
    If mBase.IsInitialized And mBase.Height > 0 Then Return mBase.Height
    Return 24dip
End Sub

Public Sub View As B4XView
	Dim empty As B4XView
	If mBase.IsInitialized = False Then Return empty
	Return mBase
End Sub
Public Sub GetActualHeight As Int
	If mBase.IsInitialized Then Return mBase.Height
	Return 0
End Sub

Public Sub GetActualWidth As Int
	If mBase.IsInitialized Then Return mBase.Width
	Return 0
End Sub

' Returns the inner image view where the SVG is actually rendered.
' Use this for overlays (like indicators) that should anchor to the glyph bounds.
Public Sub GetContentView As B4XView
	Dim empty As B4XView
	If ivNative.IsInitialized Then Return ivNative
	If mBase.IsInitialized Then Return mBase
	Return empty
End Sub

Public Sub setSvgAsset(sPath As String)
    If sPath = Null Then sPath = ""
    SvgAssetPath = sPath.Trim
    SvgMarkup = ""

    ' Guard: Don't render during early initialization
    If mBase.IsInitialized = False Then Return
    If ivNative.IsInitialized = False Then Return

    ' Mark render pending if view does not have meaningful size yet
    If mRenderW < 4dip Or mRenderH < 4dip Then
        mRenderPending = True
        Return
    End If

    RenderSvg
End Sub

''' Sets the SVG file from the specified directory and file name.
Public Sub setSvgFile(sDir As String, sFileName As String)
	Try
		SvgAssetPath = File.Combine(sDir, sFileName)
		If File.Exists(sDir, sFileName) Then
			SvgMarkup = File.ReadString(sDir, sFileName).Trim
		Else
			SvgMarkup = ""
		End If
	Catch
		SvgMarkup = ""
	End Try
	If mBase.IsInitialized = False Then Return
	If mRenderW < 4dip Or mRenderH < 4dip Then
		mRenderPending = True
		Return
	End If
	RenderSvg
End Sub


Public Sub getSvgAsset As String
	Return SvgAssetPath
End Sub

Public Sub setSvgContent(sContent As String)
	If sContent = Null Then sContent = ""
	SvgMarkup = sContent.Trim
	If mBase.IsInitialized = False Then Return
	If mRenderW < 4dip Or mRenderH < 4dip Then
		mRenderPending = True
		Return
	End If
	RenderSvg
End Sub

Public Sub getSvgContent As String
	Return SvgMarkup
End Sub

Public Sub setColor(iValue As Int)
	IconColor = iValue
	If mBase.IsInitialized = False Then Return
	RenderSvg
End Sub

Public Sub getColor As Int
	Return IconColor
End Sub

Public Sub setColorVariant(sVariantName As String)
	Dim c As Int = B4XDaisyVariants.ResolveVariantColor(B4XDaisyVariants.DefaultPalette, sVariantName, "back", IconColor)
	setColor(c)
End Sub

Public Sub setVariant(sValue As String)
	mVariant = B4XDaisyVariants.NormalizeVariant(sValue)
	If mVariant <> "none" Then
		' Reset manual overrides to ensure variant colors take full effect.
		mBackgroundColor = xui.Color_Transparent
		mBorderColor = xui.Color_Transparent
		IconColor = B4XDaisyVariants.ResolveVariantColor(B4XDaisyVariants.GetVariantPalette, mVariant, "back", IconColor)
	End If
	If mBase.IsInitialized = False Then Return
	RenderSvg
End Sub

Public Sub getVariant As String
	Return mVariant
End Sub

Public Sub setPreserveOriginalColors(bValue As Boolean)
	mPreserveColors = bValue
	If mBase.IsInitialized = False Then Return
	RenderSvg
End Sub

Public Sub getPreserveOriginalColors As Boolean
	Return mPreserveColors
End Sub

Public Sub setPreserveColors(bValue As Boolean)
	mPreserveColors = bValue
	If mBase.IsInitialized = False Then Return
	RenderSvg
End Sub

Public Sub getPreserveColors As Boolean
	Return getPreserveOriginalColors
End Sub

Public Sub getLastRenderer As String
	Return LastRenderer
End Sub

Public Sub setTag(oValue As Object)
	mTag = oValue
End Sub

Public Sub getTag As Object
	Return mTag
End Sub

Public Sub setWidth(oValue As Object)
	mWidth = Max(1dip, B4XDaisyVariants.TailwindSizeToDip(oValue, B4XDaisyVariants.ResolveWidthBase(mBase, mWidth)))
	mWidthExplicit = True
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getWidth As Float
	Return mWidth
End Sub

Public Sub setHeight(oValue As Object)
	mHeight = Max(1dip, B4XDaisyVariants.TailwindSizeToDip(oValue, B4XDaisyVariants.ResolveHeightBase(mBase, mHeight)))
	mHeightExplicit = True
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getHeight As Float
	Return mHeight
End Sub

Public Sub setPadding(fValue As Float)
	mPadding = Max(0, fValue)
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getPadding As Float
	Return mPadding
End Sub

Public Sub setBorderWidth(fValue As Float)
	mBorderWidth = Max(0, fValue)
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getBorderWidth As Float
	Return mBorderWidth
End Sub

Public Sub setBorderColor(iValue As Int)
	mBorderColor = iValue
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getBorderColor As Int
	Return mBorderColor
End Sub

Public Sub setBorderColorVariant(sVariantName As String)
	Dim c As Int = B4XDaisyVariants.ResolveBorderColorVariant(sVariantName, mBorderColor)
	setBorderColor(c)
End Sub

Public Sub setBackgroundColor(iValue As Int)
	mBackgroundColor = iValue
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub getBackgroundColor As Int
	Return mBackgroundColor
End Sub

Public Sub setBackgroundColorVariant(sVariantName As String)
	Dim c As Int = B4XDaisyVariants.ResolveBackgroundColorVariant(sVariantName, mBackgroundColor)
	setBackgroundColor(c)
End Sub

Public Sub setRounded(sValue As String)
	mRounded = IIf(sValue = Null, "rounded-none", sValue.ToLowerCase.Trim)
	If mBase.IsInitialized Then Refresh
End Sub

Public Sub getRounded As String
	Return mRounded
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

Public Sub setSize(oValue As Object)
	Dim s As Float = Max(1dip, B4XDaisyVariants.TailwindSizeToDip(oValue, Min(mWidth, mHeight)))
	mWidth = s
	mHeight = s
	mWidthExplicit = True
	mHeightExplicit = True
	If mBase.IsInitialized = False Then Return
	Base_Resize(mBase.Width, mBase.Height)
End Sub

Public Sub Refresh
	RenderSvg
End Sub

Private Sub RenderSvg
	If ivNative.IsInitialized = False Then Return
	If SvgMarkup.Trim.Length = 0 And SvgAssetPath.Trim.Length = 0 Then
		ivNative.Visible = False
		LastRenderer = "blank"
		Return
	End If
	Dim svg As String = GetResolvedSvgContent
	If svg.Length = 0 Then
		ivNative.Visible = False
		LastRenderer = "none"
		Return
	End If

	If TryRenderNative(svg) Then
		ivNative.Visible = True
		LastRenderer = "native"
		Return
	End If

	ivNative.Visible = False
	LastRenderer = "none"
End Sub

Private Sub TryRenderNative(sSvg As String) As Boolean
	#If B4A
	Try
		Dim w As Int = Max(1dip, mRenderW)
		Dim h As Int = Max(1dip, mRenderH)
		' Fallback: if no Base_Resize has run yet (mRenderW/H still 0), use the view size.
		If w <= 1dip And ivNative.Width > 1dip Then w = ivNative.Width
		If h <= 1dip And ivNative.Height > 1dip Then h = ivNative.Height
		Dim cacheKey As String = SvgAssetPath & "_" & sSvg.Length & "_" & w & "_" & h & "_" & IconColor & "_" & mPreserveColors
		Dim cachedBmp As B4XBitmap = B4XDaisyApp.GetCachedSvgBitmap(cacheKey)
		If cachedBmp.IsInitialized Then
			ivNative.SetBitmap(cachedBmp)
			Return True
		End If
		Dim jo As JavaObject = Me
		Dim o As Object = jo.RunMethod("nativeRenderSvgToBitmap", Array(sSvg, w, h, IconColor, mPreserveColors))
		If o = Null Then Return False
		Dim bmp As B4XBitmap = o
		If bmp.IsInitialized = False Then Return False
		B4XDaisyApp.PutCachedSvgBitmap(cacheKey, bmp)
		ivNative.SetBitmap(bmp)
		Return True
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisySvgIcon.TryRenderNative: " & LastException.Message)
	End Try 'ignore
	#End If
	Return False
End Sub

Private Sub GetResolvedSvgContent As String
	Dim raw As String = SvgMarkup.Trim
	If raw.Length = 0 And SvgAssetPath.Length > 0 Then raw = B4XDaisyApp.GetCachedSvgText(SvgAssetPath, "").Trim
	If raw.Length = 0 Then Return ""
	If raw.StartsWith("<?xml") Then
		Dim endPi As Int = raw.IndexOf("?>")
		If endPi >= 0 Then raw = raw.SubString(endPi + 2).Trim
	End If
	Return raw
End Sub

Private Sub DefaultFallbackSvg As String
	Return "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'>" & _
		"<circle cx='12' cy='12' r='10' fill='none' stroke='currentColor' stroke-width='2'/>" & _
		"<path d='M7 12h10M12 7v10' stroke='currentColor' stroke-width='2' stroke-linecap='round'/></svg>"
End Sub

Private Sub ReadTextFromPath(sPath As String) As String
	If sPath = Null Then Return ""
	Dim p As String = sPath.Trim
	If p.Length = 0 Then Return ""

	Try
		Dim slash1 As Int = p.LastIndexOf("/")
		Dim slash2 As Int = p.LastIndexOf("\")
		Dim slash As Int = Max(slash1, slash2)
		Dim fn As String = p
		If slash >= 0 Then
			Dim dir As String = p.SubString2(0, slash)
			fn = p.SubString(slash + 1)
			If dir.Length > 0 And fn.Length > 0 And File.Exists(dir, fn) Then
				Return File.ReadString(dir, fn)
			End If
		End If
		If File.Exists(File.DirAssets, p) Then 
			Return File.ReadString(File.DirAssets, p)
		Else If File.Exists(File.DirAssets, fn) Then
			Return File.ReadString(File.DirAssets, fn)
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisySvgIcon.ReadTextFromPath: " & LastException.Message)
	End Try 'ignore
	Return ""
End Sub

' removed forwarding helpers; call variant methods directly

Private Sub BuildBoxModel As Map
	Dim box As Map = B4XDaisyBoxModel.CreateDefaultModel
	box.Put("padding_left", mPadding)
	box.Put("padding_top", mPadding)
	box.Put("padding_right", mPadding)
	box.Put("padding_bottom", mPadding)
	box.Put("border_width", mBorderWidth)
	box.Put("radius", IIf(mRounded = "rounded-box" Or mRounded = "theme", B4XDaisyVariants.GetRadiusBoxDip(8dip), 0))
	Return box
End Sub

Private Sub ApplySurfaceStyle(mBox As Map)
	Dim bw As Int = Max(0, mBox.GetDefault("border_width", 0))
	Dim radius As Float = Max(0, mBox.GetDefault("radius", 0))
	mBase.SetColorAndBorder(mBackgroundColor, bw, mBorderColor, radius)
End Sub

#If Java
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.Xml;
import org.xmlpull.v1.XmlPullParser;
import java.io.StringReader;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

private static final Pattern NUMBER_PATTERN = Pattern.compile("[-+]?((\\d+\\.?\\d*)|(\\.\\d+))(?:[eE][-+]?\\d+)?");
private static final Pattern TRANSFORM_PATTERN = Pattern.compile("([a-zA-Z]+)\\s*\\(([^\\)]*)\\)");

private static class RenderState {
	final Map<String, String> style = new HashMap<String, String>();
	final Matrix matrix = new Matrix();
	boolean hidden = false;
	float opacityMul = 1f;

	RenderState copy() {
		RenderState r = new RenderState();
		r.style.putAll(style);
		r.matrix.set(matrix);
		r.hidden = hidden;
		r.opacityMul = opacityMul;
		return r;
	}
}

private static class ShapeDef {
	final Path path;
	final Map<String, String> style;
	final Matrix matrix;
	final float opacityMul;

	ShapeDef(Path sourcePath, Map<String, String> sourceStyle, Matrix sourceMatrix, float sourceOpacityMul) {
		this.path = new Path(sourcePath);
		this.style = new HashMap<String, String>(sourceStyle);
		this.matrix = new Matrix(sourceMatrix);
		this.opacityMul = sourceOpacityMul;
	}
}

public Bitmap nativeRenderSvgToBitmap(String svg, int width, int height, int tintColor, boolean preserveColors) {
	try {
		if (svg == null) return null;
		width = Math.max(1, width);
		height = Math.max(1, height);
		String raw = stripXmlProlog(svg);
		float[] vb = parseViewBox(raw);
		float minX = 0f, minY = 0f, vbW = 24f, vbH = 24f;
		if (vb != null && vb.length == 4 && vb[2] > 0 && vb[3] > 0) {
			minX = vb[0];
			minY = vb[1];
			vbW = vb[2];
			vbH = vb[3];
		} else {
			float[] wh = parseRootWidthHeight(raw);
			if (wh != null && wh[0] > 0 && wh[1] > 0) {
				vbW = wh[0];
				vbH = wh[1];
			}
		}

		Bitmap bmp = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
		Canvas canvas = new Canvas(bmp);
		float sx = (float) width / vbW;
		float sy = (float) height / vbH;
		float scale = Math.min(sx, sy);
		float tx = (width - vbW * scale) / 2f;
		float ty = (height - vbH * scale) / 2f;
		canvas.save();
		canvas.translate(tx, ty);
		canvas.scale(scale, scale);
		canvas.translate(-minX, -minY);

		XmlPullParser parser = Xml.newPullParser();
		parser.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false);
		parser.setInput(new StringReader(raw));

		int eventType = parser.getEventType();
		boolean drewAny = false;
		int defsDepth = 0;
		Deque<RenderState> states = new ArrayDeque<RenderState>();
		Map<String, ShapeDef> defs = new HashMap<String, ShapeDef>();
		states.push(new RenderState());

		while (eventType != XmlPullParser.END_DOCUMENT) {
			if (eventType == XmlPullParser.START_TAG) {
				String tagRaw = parser.getName();
				String tag = tagRaw == null ? "" : tagRaw.toLowerCase(Locale.US);
				RenderState parent = states.peek();
				RenderState state = parent == null ? new RenderState() : parent.copy();
				applyStateFromTag(state, parser);
				states.push(state);

				if ("defs".equals(tag)) defsDepth++;

				if ("use".equals(tag)) {
					if (!state.hidden && defsDepth == 0 && drawUseElement(canvas, parser, defs, state, tintColor, preserveColors)) {
						drewAny = true;
					}
				} else {
					Path path = buildPathFromElement(parser, tag);
					if (path != null) {
						String id = normalizeId(getAttr(parser, "id"));
						if (id != null && id.length() > 0) defs.put(id, new ShapeDef(path, state.style, state.matrix, state.opacityMul));
						if (!state.hidden && defsDepth == 0) {
							Path drawPath = new Path(path);
							if (!state.matrix.isIdentity()) drawPath.transform(state.matrix);
							if (drawElement(canvas, drawPath, tintColor, preserveColors, state.style, state.opacityMul)) drewAny = true;
						}
					}
				}
			} else if (eventType == XmlPullParser.END_TAG) {
				String tagRaw = parser.getName();
				String tag = tagRaw == null ? "" : tagRaw.toLowerCase(Locale.US);
				if ("defs".equals(tag) && defsDepth > 0) defsDepth--;
				if (states.size() > 1) states.pop();
			}
			eventType = parser.next();
		}
		canvas.restore();
		if (!drewAny) return null;
		return bmp;
	} catch (Throwable t) {
		return null;
	}
}

private static String stripXmlProlog(String s) {
	if (s == null) return "";
	String trimmed = s.trim();
	if (trimmed.startsWith("<?xml")) {
		int idx = trimmed.indexOf("?>");
		if (idx >= 0) return trimmed.substring(idx + 2).trim();
	}
	return trimmed;
}

private static float[] parseViewBox(String svg) {
	Matcher m = Pattern.compile("viewBox\\s*=\\s*['\\\"]([^'\\\"]+)['\\\"]", Pattern.CASE_INSENSITIVE).matcher(svg);
	if (!m.find()) return null;
	return parseFloatList(m.group(1), 4);
}

private static float[] parseRootWidthHeight(String svg) {
	Matcher m = Pattern.compile("<svg[^>]*>", Pattern.CASE_INSENSITIVE).matcher(svg);
	if (!m.find()) return null;
	String root = m.group();
	Matcher mw = Pattern.compile("width\\s*=\\s*['\\\"]([^'\\\"]+)['\\\"]", Pattern.CASE_INSENSITIVE).matcher(root);
	Matcher mh = Pattern.compile("height\\s*=\\s*['\\\"]([^'\\\"]+)['\\\"]", Pattern.CASE_INSENSITIVE).matcher(root);
	if (!mw.find() || !mh.find()) return null;
	float w = parseSvgNumber(mw.group(1), -1f);
	float h = parseSvgNumber(mh.group(1), -1f);
	if (w <= 0 || h <= 0) return null;
	return new float[]{w, h};
}

private static float[] parseFloatList(String text, int expectedAtLeast) {
	if (text == null) return null;
	String[] parts = text.trim().replace(",", " ").split("\\s+");
	if (parts.length < expectedAtLeast) return null;
	float[] out = new float[parts.length];
	for (int i = 0; i < parts.length; i++) {
		out[i] = parseSvgNumber(parts[i], 0f);
	}
	return out;
}

private static float parseSvgNumber(String text, float fallback) {
	if (text == null) return fallback;
	String s = text.trim().toLowerCase(Locale.US);
	if (s.isEmpty()) return fallback;
	s = s.replace("px", "").replace("%", "").trim();
	try {
		return Float.parseFloat(s);
	} catch (Throwable t) {
		return fallback;
	}
}

private static void applyStateFromTag(RenderState state, XmlPullParser parser) {
	Map<String, String> inlineStyle = parseStyle(getAttr(parser, "style"));

	int n = parser.getAttributeCount();
	for (int i = 0; i < n; i++) {
		String keyRaw = parser.getAttributeName(i);
		String valueRaw = parser.getAttributeValue(i);
		if (keyRaw == null || valueRaw == null) continue;
		String key = keyRaw.trim().toLowerCase(Locale.US);
		String value = valueRaw.trim();
		if (key.length() == 0 || value.length() == 0) continue;
		if ("transform".equals(key)) continue;
		if ("id".equals(key) || "href".equals(key) || "xlink:href".equals(key)) continue;
		state.style.put(key, value);
	}

	for (Map.Entry<String, String> e : inlineStyle.entrySet()) {
		state.style.put(e.getKey(), e.getValue());
	}

	String display = firstNonEmpty(inlineStyle.get("display"), getAttr(parser, "display"));
	String visibility = firstNonEmpty(inlineStyle.get("visibility"), getAttr(parser, "visibility"));
	if (equalsIgnoreCase(display, "none") || equalsIgnoreCase(visibility, "hidden") || equalsIgnoreCase(visibility, "collapse")) {
		state.hidden = true;
	}

	String opacityText = firstNonEmpty(inlineStyle.get("opacity"), getAttr(parser, "opacity"));
	if (opacityText != null) {
		state.opacityMul = state.opacityMul * clamp01(parseSvgNumber(opacityText, 1f));
	}

	String transformText = firstNonEmpty(inlineStyle.get("transform"), getAttr(parser, "transform"));
	Matrix local = parseTransform(transformText);
	if (local != null) state.matrix.postConcat(local);
}

private static Matrix parseTransform(String text) {
	if (text == null) return null;
	String s = text.trim();
	if (s.length() == 0) return null;
	Matrix out = new Matrix();
	Matcher m = TRANSFORM_PATTERN.matcher(s);
	boolean found = false;
	while (m.find()) {
		String fn = m.group(1).toLowerCase(Locale.US);
		float[] args = parseNumberList(m.group(2));
		Matrix step = new Matrix();
		if ("translate".equals(fn)) {
			float tx = args.length > 0 ? args[0] : 0f;
			float ty = args.length > 1 ? args[1] : 0f;
			step.postTranslate(tx, ty);
			found = true;
		} else if ("scale".equals(fn)) {
			float sx = args.length > 0 ? args[0] : 1f;
			float sy = args.length > 1 ? args[1] : sx;
			step.postScale(sx, sy);
			found = true;
		} else if ("rotate".equals(fn)) {
			float deg = args.length > 0 ? args[0] : 0f;
			if (args.length >= 3) step.postRotate(deg, args[1], args[2]);
			else step.postRotate(deg);
			found = true;
		} else if ("matrix".equals(fn) && args.length >= 6) {
			float[] vals = new float[]{args[0], args[2], args[4], args[1], args[3], args[5], 0f, 0f, 1f};
			step.setValues(vals);
			found = true;
		} else if ("skewx".equals(fn) && args.length >= 1) {
			float t = (float) Math.tan(Math.toRadians(args[0]));
			float[] vals = new float[]{1f, t, 0f, 0f, 1f, 0f, 0f, 0f, 1f};
			step.setValues(vals);
			found = true;
		} else if ("skewy".equals(fn) && args.length >= 1) {
			float t = (float) Math.tan(Math.toRadians(args[0]));
			float[] vals = new float[]{1f, 0f, 0f, t, 1f, 0f, 0f, 0f, 1f};
			step.setValues(vals);
			found = true;
		}
		out.postConcat(step);
	}
	if (!found || out.isIdentity()) return null;
	return out;
}

private static float[] parseNumberList(String text) {
	if (text == null) return new float[0];
	List<Float> values = new ArrayList<Float>();
	Matcher m = NUMBER_PATTERN.matcher(text);
	while (m.find()) {
		try {
			values.add(Float.parseFloat(m.group()));
		} catch (Throwable ignored) {}
	}
	float[] out = new float[values.size()];
	for (int i = 0; i < values.size(); i++) out[i] = values.get(i);
	return out;
}

private static String firstNonEmpty(String a, String b) {
	if (a != null) {
		String aa = a.trim();
		if (aa.length() > 0) return aa;
	}
	if (b != null) {
		String bb = b.trim();
		if (bb.length() > 0) return bb;
	}
	return null;
}

private static boolean equalsIgnoreCase(String a, String b) {
	if (a == null || b == null) return false;
	return a.trim().equalsIgnoreCase(b.trim());
}

private static String normalizeId(String id) {
	if (id == null) return null;
	String s = id.trim();
	if (s.length() == 0) return null;
	if (s.startsWith("#")) s = s.substring(1);
	return s;
}

private static Path buildPathFromElement(XmlPullParser parser, String tagName) {
	if (tagName == null) return null;
	String tag = tagName.toLowerCase(Locale.US);
	switch (tag) {
		case "path":
			return buildPathTag(parser);
		case "rect":
			return buildRectTag(parser);
		case "circle":
			return buildCircleTag(parser);
		case "ellipse":
			return buildEllipseTag(parser);
		case "line":
			return buildLineTag(parser);
		case "polyline":
			return buildPolyTag(parser, false);
		case "polygon":
			return buildPolyTag(parser, true);
		default:
			return null;
	}
}

private static boolean drawUseElement(Canvas canvas, XmlPullParser parser, Map<String, ShapeDef> defs, RenderState state, int tintColor, boolean preserveColors) {
	String href = firstNonEmpty(getAttr(parser, "href"), getAttr(parser, "xlink:href"));
	String id = normalizeId(href);
	if (id == null || id.length() == 0) return false;
	ShapeDef def = defs.get(id);
	if (def == null) return false;

	Path path = new Path(def.path);
	Matrix m = new Matrix(def.matrix);
	float x = parseSvgNumber(getAttr(parser, "x"), 0f);
	float y = parseSvgNumber(getAttr(parser, "y"), 0f);
	if (x != 0f || y != 0f) {
		Matrix offset = new Matrix();
		offset.postTranslate(x, y);
		m.postConcat(offset);
	}
	if (!state.matrix.isIdentity()) m.postConcat(state.matrix);
	if (!m.isIdentity()) path.transform(m);

	Map<String, String> mergedStyle = new HashMap<String, String>(def.style);
	mergedStyle.putAll(state.style);
	float opacity = def.opacityMul * state.opacityMul;
	return drawElement(canvas, path, tintColor, preserveColors, mergedStyle, opacity);
}

private static Path buildPathTag(XmlPullParser parser) {
	String d = getAttr(parser, "d");
	if (d == null || d.trim().isEmpty()) return null;
	return createPathFromPathDataCompat(d.trim());
}

private static Path buildRectTag(XmlPullParser parser) {
	float x = parseSvgNumber(getAttr(parser, "x"), 0f);
	float y = parseSvgNumber(getAttr(parser, "y"), 0f);
	float w = parseSvgNumber(getAttr(parser, "width"), 0f);
	float h = parseSvgNumber(getAttr(parser, "height"), 0f);
	if (w <= 0f || h <= 0f) return null;
	float rx = parseSvgNumber(getAttr(parser, "rx"), 0f);
	float ry = parseSvgNumber(getAttr(parser, "ry"), 0f);
	Path p = new Path();
	RectF r = new RectF(x, y, x + w, y + h);
	if (rx > 0f || ry > 0f) {
		if (rx <= 0f) rx = ry;
		if (ry <= 0f) ry = rx;
		p.addRoundRect(r, rx, ry, Path.Direction.CW);
	} else {
		p.addRect(r, Path.Direction.CW);
	}
	return p;
}

private static Path buildCircleTag(XmlPullParser parser) {
	float cx = parseSvgNumber(getAttr(parser, "cx"), 0f);
	float cy = parseSvgNumber(getAttr(parser, "cy"), 0f);
	float r = parseSvgNumber(getAttr(parser, "r"), 0f);
	if (r <= 0f) return null;
	Path p = new Path();
	p.addCircle(cx, cy, r, Path.Direction.CW);
	return p;
}

private static Path buildEllipseTag(XmlPullParser parser) {
	float cx = parseSvgNumber(getAttr(parser, "cx"), 0f);
	float cy = parseSvgNumber(getAttr(parser, "cy"), 0f);
	float rx = parseSvgNumber(getAttr(parser, "rx"), 0f);
	float ry = parseSvgNumber(getAttr(parser, "ry"), 0f);
	if (rx <= 0f || ry <= 0f) return null;
	Path p = new Path();
	p.addOval(new RectF(cx - rx, cy - ry, cx + rx, cy + ry), Path.Direction.CW);
	return p;
}

private static Path buildLineTag(XmlPullParser parser) {
	float x1 = parseSvgNumber(getAttr(parser, "x1"), 0f);
	float y1 = parseSvgNumber(getAttr(parser, "y1"), 0f);
	float x2 = parseSvgNumber(getAttr(parser, "x2"), 0f);
	float y2 = parseSvgNumber(getAttr(parser, "y2"), 0f);
	Path p = new Path();
	p.moveTo(x1, y1);
	p.lineTo(x2, y2);
	return p;
}

private static Path buildPolyTag(XmlPullParser parser, boolean closePath) {
	String pts = getAttr(parser, "points");
	if (pts == null || pts.trim().isEmpty()) return null;
	String[] parts = pts.trim().replace(",", " ").split("\\s+");
	if (parts.length < 4) return null;
	Path p = new Path();
	float x0 = parseSvgNumber(parts[0], 0f);
	float y0 = parseSvgNumber(parts[1], 0f);
	p.moveTo(x0, y0);
	for (int i = 2; i + 1 < parts.length; i += 2) {
		float x = parseSvgNumber(parts[i], x0);
		float y = parseSvgNumber(parts[i + 1], y0);
		p.lineTo(x, y);
	}
	if (closePath) p.close();
	return p;
}

private static boolean drawElement(Canvas canvas, Path path, int tintColor, boolean preserveColors, Map<String, String> style, float opacityMul) {
	if (style == null) style = new HashMap<String, String>();
	String fillValue = style.get("fill");
	String strokeValue = style.get("stroke");
	String strokeWidthValue = style.get("stroke-width");
	String fillOpacityValue = style.get("fill-opacity");
	String strokeOpacityValue = style.get("stroke-opacity");
	String lineCap = style.get("stroke-linecap");
	String lineJoin = style.get("stroke-linejoin");
	String fillRule = style.get("fill-rule");
	String dashArrayText = style.get("stroke-dasharray");
	String dashOffsetText = style.get("stroke-dashoffset");

	boolean fillNone = isNone(fillValue);
	boolean strokeNone = isNone(strokeValue);

	float fillOpacity = clamp01(parseSvgNumber(fillOpacityValue, 1f));
	float strokeOpacity = clamp01(parseSvgNumber(strokeOpacityValue, 1f));
	float strokeWidth = Math.max(0f, parseSvgNumber(strokeWidthValue, 1f));

	int currentColor = tintColor;
	if (preserveColors) {
		String colorValue = style.get("color");
		if (colorValue != null && colorValue.trim().length() > 0) {
			currentColor = parseColor(colorValue, tintColor, tintColor);
		}
	}

	int fillColor = preserveColors ? parseColor(fillValue, currentColor, currentColor) : tintColor;
	int strokeColor = preserveColors ? parseColor(strokeValue, Color.TRANSPARENT, currentColor) : tintColor;
	boolean drew = false;

	if (!fillNone) {
		Path drawPath = path;
		if ("evenodd".equalsIgnoreCase(fillRule)) {
			drawPath = new Path(path);
			drawPath.setFillType(Path.FillType.EVEN_ODD);
		}
		Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
		fillPaint.setStyle(Paint.Style.FILL);
		fillPaint.setColor(applyAlpha(fillColor, opacityMul * fillOpacity));
		canvas.drawPath(drawPath, fillPaint);
		drew = true;
	}

	if (!strokeNone && strokeWidth > 0f) {
		Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
		strokePaint.setStyle(Paint.Style.STROKE);
		strokePaint.setStrokeWidth(strokeWidth);
		strokePaint.setColor(applyAlpha(strokeColor, opacityMul * strokeOpacity));
		strokePaint.setStrokeCap(parseLineCap(lineCap));
		strokePaint.setStrokeJoin(parseLineJoin(lineJoin));
		float miter = parseSvgNumber(style.get("stroke-miterlimit"), 4f);
		if (miter > 0f) strokePaint.setStrokeMiter(miter);

		float[] dashValues = parseNumberList(dashArrayText);
		if (!isNone(dashArrayText) && dashValues.length > 0) {
			if (dashValues.length == 1) {
				float d = Math.max(1f, dashValues[0]);
				dashValues = new float[]{d, d};
			} else if ((dashValues.length % 2) == 1) {
				float[] expanded = new float[dashValues.length * 2];
				for (int i = 0; i < expanded.length; i++) expanded[i] = dashValues[i % dashValues.length];
				dashValues = expanded;
			}
			float dashOffset = parseSvgNumber(dashOffsetText, 0f);
			strokePaint.setPathEffect(new DashPathEffect(dashValues, dashOffset));
		}
		canvas.drawPath(path, strokePaint);
		drew = true;
	}
	return drew;
}

private static Paint.Cap parseLineCap(String value) {
	if (value == null) return Paint.Cap.BUTT;
	String v = value.trim().toLowerCase(Locale.US);
	if ("round".equals(v)) return Paint.Cap.ROUND;
	if ("square".equals(v)) return Paint.Cap.SQUARE;
	return Paint.Cap.BUTT;
}

private static Paint.Join parseLineJoin(String value) {
	if (value == null) return Paint.Join.MITER;
	String v = value.trim().toLowerCase(Locale.US);
	if ("round".equals(v)) return Paint.Join.ROUND;
	if ("bevel".equals(v)) return Paint.Join.BEVEL;
	return Paint.Join.MITER;
}

private static int parseColor(String value, int fallback, int currentColor) {
	if (value == null || value.trim().isEmpty()) return fallback;
	String s = value.trim().toLowerCase(Locale.US);
	if ("currentcolor".equals(s)) return currentColor;
	if ("none".equals(s) || "transparent".equals(s)) return Color.TRANSPARENT;
	if (s.startsWith("url(")) return fallback;
	try {
		if (s.startsWith("rgba(") && s.endsWith(")")) {
			String body = s.substring(5, s.length() - 1);
			String[] p = body.split(",");
			if (p.length == 4) {
				int r = Math.round(parseSvgNumber(p[0], 0f));
				int g = Math.round(parseSvgNumber(p[1], 0f));
				int b = Math.round(parseSvgNumber(p[2], 0f));
				float a = clamp01(parseSvgNumber(p[3], 1f));
				return Color.argb(Math.round(a * 255f), clamp255(r), clamp255(g), clamp255(b));
			}
		}
		if (s.startsWith("rgb(") && s.endsWith(")")) {
			String body = s.substring(4, s.length() - 1);
			String[] p = body.split(",");
			if (p.length == 3) {
				int r = Math.round(parseSvgNumber(p[0], 0f));
				int g = Math.round(parseSvgNumber(p[1], 0f));
				int b = Math.round(parseSvgNumber(p[2], 0f));
				return Color.rgb(clamp255(r), clamp255(g), clamp255(b));
			}
		}
		if (s.startsWith("#") && s.length() == 4) {
			char r = s.charAt(1), g = s.charAt(2), b = s.charAt(3);
			s = "#" + r + r + g + g + b + b;
		}
		return Color.parseColor(s);
	} catch (Throwable t) {
		return fallback;
	}
}

private static int applyAlpha(int color, float alphaMul) {
	float mul = clamp01(alphaMul);
	int a = Math.round(Color.alpha(color) * mul);
	return Color.argb(clamp255(a), Color.red(color), Color.green(color), Color.blue(color));
}

private static int clamp255(int v) {
	return Math.max(0, Math.min(255, v));
}

private static float clamp01(float v) {
	return Math.max(0f, Math.min(1f, v));
}

private static boolean isNone(String value) {
	if (value == null) return false;
	String v = value.trim().toLowerCase(Locale.US);
	return "none".equals(v) || "transparent".equals(v);
}

private static String coalesce(String a, String b) {
	return (a != null && !a.trim().isEmpty()) ? a : b;
}

private static Map<String, String> parseStyle(String styleText) {
	Map<String, String> out = new HashMap<String, String>();
	if (styleText == null) return out;
	String[] rules = styleText.split(";");
	for (String rule : rules) {
		if (rule == null) continue;
		String s = rule.trim();
		if (s.isEmpty()) continue;
		int p = s.indexOf(':');
		if (p <= 0 || p >= s.length() - 1) continue;
		String k = s.substring(0, p).trim().toLowerCase(Locale.US);
		String v = s.substring(p + 1).trim();
		if (!k.isEmpty() && !v.isEmpty()) out.put(k, v);
	}
	return out;
}

private static String getAttr(XmlPullParser parser, String name) {
	if (parser == null || name == null) return null;
	String v = parser.getAttributeValue(null, name);
	if (v != null) return v;
	int n = parser.getAttributeCount();
	for (int i = 0; i < n; i++) {
		String an = parser.getAttributeName(i);
		if (an != null && an.equalsIgnoreCase(name)) {
			return parser.getAttributeValue(i);
		}
	}
	return null;
}

private static Path createPathFromPathDataCompat(String data) {
	if (data == null || data.trim().isEmpty()) return null;
	return parsePathDataManual(data);
}

private static Path parsePathDataManual(String data) {
	Path out = new Path();
	if (data == null) return out;
	PathScanner sc = new PathScanner(data);
	float currentX = 0f, currentY = 0f, startX = 0f, startY = 0f;
	float lastC2X = 0f, lastC2Y = 0f, lastQX = 0f, lastQY = 0f;
	char cmd = 0;
	char prevCmd = 0;

	while (sc.hasMore()) {
		if (sc.peekIsCommand()) {
			cmd = sc.nextCommand();
		} else if (cmd == 0) {
			break;
		}

		boolean rel = Character.isLowerCase(cmd);
		char u = Character.toUpperCase(cmd);
		switch (u) {
			case 'M': {
				if (!sc.hasNumber()) break;
				float x = sc.nextFloat();
				float y = sc.nextFloat();
				if (rel) { x += currentX; y += currentY; }
				out.moveTo(x, y);
				currentX = x; currentY = y; startX = x; startY = y;
				while (sc.hasNumber()) {
					x = sc.nextFloat();
					y = sc.nextFloat();
					if (rel) { x += currentX; y += currentY; }
					out.lineTo(x, y);
					currentX = x; currentY = y;
				}
				lastC2X = currentX; lastC2Y = currentY; lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			case 'L': {
				while (sc.hasNumber()) {
					float x = sc.nextFloat();
					float y = sc.nextFloat();
					if (rel) { x += currentX; y += currentY; }
					out.lineTo(x, y);
					currentX = x; currentY = y;
				}
				lastC2X = currentX; lastC2Y = currentY; lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			case 'H': {
				while (sc.hasNumber()) {
					float x = sc.nextFloat();
					if (rel) x += currentX;
					out.lineTo(x, currentY);
					currentX = x;
				}
				lastC2X = currentX; lastC2Y = currentY; lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			case 'V': {
				while (sc.hasNumber()) {
					float y = sc.nextFloat();
					if (rel) y += currentY;
					out.lineTo(currentX, y);
					currentY = y;
				}
				lastC2X = currentX; lastC2Y = currentY; lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			case 'C': {
				while (sc.hasNumber()) {
					float x1 = sc.nextFloat(), y1 = sc.nextFloat();
					float x2 = sc.nextFloat(), y2 = sc.nextFloat();
					float x = sc.nextFloat(), y = sc.nextFloat();
					if (rel) {
						x1 += currentX; y1 += currentY;
						x2 += currentX; y2 += currentY;
						x += currentX; y += currentY;
					}
					out.cubicTo(x1, y1, x2, y2, x, y);
					lastC2X = x2; lastC2Y = y2;
					currentX = x; currentY = y;
				}
				lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			case 'S': {
				while (sc.hasNumber()) {
					float x2 = sc.nextFloat(), y2 = sc.nextFloat();
					float x = sc.nextFloat(), y = sc.nextFloat();
					float x1 = currentX, y1 = currentY;
					char p = Character.toUpperCase(prevCmd);
					if (p == 'C' || p == 'S') {
						x1 = 2 * currentX - lastC2X;
						y1 = 2 * currentY - lastC2Y;
					}
					if (rel) {
						x2 += currentX; y2 += currentY;
						x += currentX; y += currentY;
					}
					out.cubicTo(x1, y1, x2, y2, x, y);
					lastC2X = x2; lastC2Y = y2;
					currentX = x; currentY = y;
				}
				lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			case 'Q': {
				while (sc.hasNumber()) {
					float x1 = sc.nextFloat(), y1 = sc.nextFloat();
					float x = sc.nextFloat(), y = sc.nextFloat();
					if (rel) {
						x1 += currentX; y1 += currentY;
						x += currentX; y += currentY;
					}
					out.quadTo(x1, y1, x, y);
					lastQX = x1; lastQY = y1;
					currentX = x; currentY = y;
				}
				lastC2X = currentX; lastC2Y = currentY;
				prevCmd = cmd;
				break;
			}
			case 'T': {
				while (sc.hasNumber()) {
					float x = sc.nextFloat(), y = sc.nextFloat();
					float x1 = currentX, y1 = currentY;
					char p = Character.toUpperCase(prevCmd);
					if (p == 'Q' || p == 'T') {
						x1 = 2 * currentX - lastQX;
						y1 = 2 * currentY - lastQY;
					}
					if (rel) { x += currentX; y += currentY; }
					out.quadTo(x1, y1, x, y);
					lastQX = x1; lastQY = y1;
					currentX = x; currentY = y;
				}
				lastC2X = currentX; lastC2Y = currentY;
				prevCmd = cmd;
				break;
			}
			case 'A': {
				while (sc.hasNumber()) {
					float rx = sc.nextFloat(), ry = sc.nextFloat();
					float angle = sc.nextFloat();
					int laf = sc.nextArcFlag();
					int sf = sc.nextArcFlag();
					float x = sc.nextFloat(), y = sc.nextFloat();
					if (rel) { x += currentX; y += currentY; }
					if (!addSimpleArc(out, currentX, currentY, x, y, rx, ry, angle, laf != 0, sf != 0)) {
						out.lineTo(x, y);
					}
					currentX = x; currentY = y;
					lastC2X = currentX; lastC2Y = currentY; lastQX = currentX; lastQY = currentY;
				}
				prevCmd = cmd;
				break;
			}
			case 'Z': {
				out.close();
				currentX = startX; currentY = startY;
				lastC2X = currentX; lastC2Y = currentY; lastQX = currentX; lastQY = currentY;
				prevCmd = cmd;
				break;
			}
			default: {
				sc.skipToNextCommand();
				prevCmd = cmd;
				break;
			}
		}
	}
	return out;
}

private static boolean addSimpleArc(Path path, float x0, float y0, float x1, float y1, float rx, float ry, float rotation, boolean largeArc, boolean sweep) {
	if (path == null) return false;
	if (Math.abs(x0 - x1) < 0.0001f && Math.abs(y0 - y1) < 0.0001f) return true;
	rx = Math.abs(rx);
	ry = Math.abs(ry);
	if (rx <= 0f || ry <= 0f) return false;
	drawArc(path, x0, y0, x1, y1, rx, ry, rotation, largeArc, sweep);
	return true;
}

private static void drawArc(Path path, float x0, float y0, float x1, float y1, float rx, float ry, float angle, boolean largeArc, boolean sweep) {
	double theta = Math.toRadians(angle);
	double cosTheta = Math.cos(theta);
	double sinTheta = Math.sin(theta);
	double x0p = (x0 * cosTheta + y0 * sinTheta) / rx;
	double y0p = (-x0 * sinTheta + y0 * cosTheta) / ry;
	double x1p = (x1 * cosTheta + y1 * sinTheta) / rx;
	double y1p = (-x1 * sinTheta + y1 * cosTheta) / ry;
	double dx = x0p - x1p;
	double dy = y0p - y1p;
	double xm = (x0p + x1p) / 2.0;
	double ym = (y0p + y1p) / 2.0;
	double dsq = dx * dx + dy * dy;
	if (dsq == 0.0) return;

	double disc = 1.0 / dsq - 0.25;
	if (disc < 0.0) {
		double scale = Math.sqrt(dsq) / 1.99999;
		drawArc(path, x0, y0, x1, y1, (float) (rx * scale), (float) (ry * scale), angle, largeArc, sweep);
		return;
	}

	double s = Math.sqrt(disc);
	double sdx = s * dx;
	double sdy = s * dy;
	double cxp;
	double cyp;
	if (largeArc == sweep) {
		cxp = xm - sdy;
		cyp = ym + sdx;
	} else {
		cxp = xm + sdy;
		cyp = ym - sdx;
	}

	double eta0 = Math.atan2(y0p - cyp, x0p - cxp);
	double eta1 = Math.atan2(y1p - cyp, x1p - cxp);
	double sweepAngle = eta1 - eta0;
	if (sweep != (sweepAngle >= 0.0)) {
		sweepAngle += (sweepAngle > 0.0) ? -2.0 * Math.PI : 2.0 * Math.PI;
	}

	double cx = cxp * rx;
	double cy = cyp * ry;
	double centerX = cx * cosTheta - cy * sinTheta;
	double centerY = cx * sinTheta + cy * cosTheta;
	arcToBezier(path, centerX, centerY, rx, ry, theta, eta0, sweepAngle);
}

private static void arcToBezier(Path path, double cx, double cy, double rx, double ry, double theta, double start, double sweep) {
	int segments = (int) Math.ceil(Math.abs(sweep * 4.0 / Math.PI));
	if (segments <= 0) return;
	double cosTheta = Math.cos(theta);
	double sinTheta = Math.sin(theta);
	double eta1 = start;
	double e1x = cx + rx * cosTheta * Math.cos(eta1) - ry * sinTheta * Math.sin(eta1);
	double e1y = cy + rx * sinTheta * Math.cos(eta1) + ry * cosTheta * Math.sin(eta1);
	double ep1x = -rx * cosTheta * Math.sin(eta1) - ry * sinTheta * Math.cos(eta1);
	double ep1y = -rx * sinTheta * Math.sin(eta1) + ry * cosTheta * Math.cos(eta1);
	double anglePerSegment = sweep / segments;

	for (int i = 0; i < segments; i++) {
		double eta2 = eta1 + anglePerSegment;
		double sinEta2 = Math.sin(eta2);
		double cosEta2 = Math.cos(eta2);
		double e2x = cx + rx * cosTheta * cosEta2 - ry * sinTheta * sinEta2;
		double e2y = cy + rx * sinTheta * cosEta2 + ry * cosTheta * sinEta2;
		double ep2x = -rx * cosTheta * sinEta2 - ry * sinTheta * cosEta2;
		double ep2y = -rx * sinTheta * sinEta2 + ry * cosTheta * cosEta2;
		double tanDiff2 = Math.tan((eta2 - eta1) / 2.0);
		double alpha = Math.sin(eta2 - eta1) * (Math.sqrt(4.0 + 3.0 * tanDiff2 * tanDiff2) - 1.0) / 3.0;
		double q1x = e1x + alpha * ep1x;
		double q1y = e1y + alpha * ep1y;
		double q2x = e2x - alpha * ep2x;
		double q2y = e2y - alpha * ep2y;
		path.cubicTo((float) q1x, (float) q1y, (float) q2x, (float) q2y, (float) e2x, (float) e2y);
		eta1 = eta2;
		e1x = e2x;
		e1y = e2y;
		ep1x = ep2x;
		ep1y = ep2y;
	}
}

private static class PathScanner {
	private final String s;
	private final int len;
	private int i = 0;

	PathScanner(String data) {
		s = data == null ? "" : data;
		len = s.length();
	}

	boolean hasMore() {
		skipSeparators();
		return i < len;
	}

	boolean peekIsCommand() {
		skipSeparators();
		return i < len && isCommand(s.charAt(i));
	}

	char nextCommand() {
		return i < len ? s.charAt(i++) : 0;
	}

	boolean hasNumber() {
		skipSeparators();
		if (i >= len) return false;
		char c = s.charAt(i);
		return c == '+' || c == '-' || c == '.' || (c >= '0' && c <= '9');
	}

	int nextArcFlag() {
		skipSeparators();
		if (i >= len) return 0;
		char c = s.charAt(i);
		if (c == '0' || c == '1') {
			i++;
			return c == '1' ? 1 : 0;
		}
		return nextFloat() != 0f ? 1 : 0;
	}

	float nextFloat() {
		skipSeparators();
		int start = i;
		if (i < len && (s.charAt(i) == '+' || s.charAt(i) == '-')) i++;
		boolean hasDot = false;
		boolean hasExp = false;
		while (i < len) {
			char c = s.charAt(i);
			if (c >= '0' && c <= '9') {
				i++;
			} else if (c == '.' && !hasDot) {
				hasDot = true;
				i++;
			} else if ((c == 'e' || c == 'E') && !hasExp) {
				hasExp = true;
				i++;
				if (i < len && (s.charAt(i) == '+' || s.charAt(i) == '-')) i++;
			} else {
				break;
			}
		}
		String token = s.substring(start, i).trim();
		if (token.length() == 0 || "+".equals(token) || "-".equals(token) || ".".equals(token)) return 0f;
		try {
			return Float.parseFloat(token);
		} catch (Throwable t) {
			return 0f;
		}
	}

	void skipToNextCommand() {
		while (i < len && !isCommand(s.charAt(i))) i++;
	}

	private void skipSeparators() {
		while (i < len) {
			char c = s.charAt(i);
			if (Character.isWhitespace(c) || c == ',') i++;
			else break;
		}
	}

	private static boolean isCommand(char c) {
		switch (c) {
			case 'M': case 'm': case 'Z': case 'z':
			case 'L': case 'l': case 'H': case 'h':
			case 'V': case 'v': case 'C': case 'c':
			case 'S': case 's': case 'Q': case 'q':
			case 'T': case 't': case 'A': case 'a':
				return true;
			default:
				return false;
		}
	}
}
#End If

Public Sub GetComputedHeight As Int
	If mBase.IsInitialized = False Then Return 0
	Return mBase.Height
End Sub

''' Sets whether the icon intercepts touch events.
''' When False, touches pass through to the parent view (e.g. a list row).
''' When True, the icon handles clicks normally.
Public Sub setClickable(bValue As Boolean)
	mClickable = bValue
	#If B4A
	If mBase.IsInitialized Then
		Dim joBase As JavaObject = mBase
		joBase.RunMethod("setClickable", Array(bValue))
		If ivNative.IsInitialized Then
			Dim joIv As JavaObject = ivNative
			joIv.RunMethod("setClickable", Array(False))
		End If
	End If
	#Else If B4J
	If mBase.IsInitialized Then
		mBase.Enabled = bValue
		If ivNative.IsInitialized Then ivNative.Enabled = bValue
	End If
	#Else If B4i
	If mBase.IsInitialized Then
		mBase.Enabled = bValue
		If ivNative.IsInitialized Then ivNative.Enabled = bValue
	End If
	#End If
End Sub

''' Gets whether the icon is clickable.
Public Sub getClickable As Boolean
	Return mClickable
End Sub

Public Sub RemoveViewFromParent
	If mBase.IsInitialized Then mBase.RemoveViewFromParent
End Sub

#Region Base Properties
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
