# Theme component registry

## Why this exists

`B4XView.Tag` is application-visible state. Components in this library also use it for legacy instance routing, preserve its initial value in their own `mTag` field, or expose a component-level Tag property. Some components write user Tag values back to the native view. It is therefore not a reliable place for the theme engine to discover component instances.

The theme engine must not inspect `View.Tag` to find `UpdateTheme` implementations.

## Registration contract

A theme-aware component registers its view and instance from `DesignerCreateView`, immediately after assigning `mBase`:

```vb
mBase = oBase
B4XDaisyVariants.RegisterThemeComponent(mBase, Me)
```

The component must expose:

```vb
Public Sub UpdateTheme
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub
```

Registration is idempotent for a view: registering the same view again replaces its component reference instead of adding a duplicate.

## Page lifecycle

Theme application traverses the supplied root and its descendants. For each view, it looks up a registered component by view reference and calls its `UpdateTheme` method. The traversal does not read or write `Tag`.

When a page is permanently discarded, unregister its tree before clearing or removing its views:

```vb
B4XDaisyVariants.UnregisterThemePage(Root)
```

For a single component removed independently of its page, call `UnregisterThemeComponent` with that component's base view before removing it.

This cleanup is important because the registry is process-wide and holds object references. It is not a weak-reference registry. Composite components that own detached theme-aware children can implement the optional `OnThemeUnregister` hook; the dropdown uses this to unregister its detached menu tree.

## Composite components

A composite component should refresh its own visual state in `UpdateTheme`. Theme-aware children that are registered and present in the page view tree are refreshed by the traversal. Do not call each child's `UpdateTheme` again from the parent unless the child is detached from that tree. The registry deduplicates updates during a page-theme pass.

Use the public `UpdateThemeTree(vRootView)` helper when a composite owns a cached subtree that is detached from the supplied page root. It recursively refreshes registered descendants and participates in the current page-pass deduplication. Dropdown uses `UpdateThemeComponent` for its detached Menu root. Tab uses `UpdateThemeTree` for all cached content panels because inactive tab panels are detached from the visible content host; otherwise those panels could reveal stale colours when selected later.

## Tag compatibility boundary

This registry removes the theme engine's dependency on `B4XView.Tag`; it does not rewrite every existing component's Tag implementation. The audit found that most component-level Tag setters store values in `mTag`, while Loading and OTP also wrote those values back to the native view Tag. Those two setters now keep the component Tag in `mTag` and leave the native Tag alone. `B4XDaisyImage` exposes a public `Tag` field. Existing native Tag uses for radio-group routing and validation remain outside this change and require a separate compatibility audit. `B4XDaisyVariants.SetStyleVariable` also has a legacy Tag-Map storage path; no in-repository call sites were found during this audit.

## Current scope and verification

The registry is wired into the existing theme-aware component set, including Button and Card. This is a source-level implementation. It has not yet been compiled or exercised in B4A, B4i, or B4J. See `COMPONENT-CONFORMANCE.md` for the component-by-component source audit and `THEME-VALIDATION.md` for strict theme registration/selection APIs. In particular, validate object-reference equality in the B4X List-backed registry and verify page cleanup against actual navigation and component-removal lifecycles before treating this as production-ready.
