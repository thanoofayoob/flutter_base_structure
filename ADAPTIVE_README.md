# Kachoda AI: Responsive & Adaptive Strategy

This project targets **Mobile**, **Tablet**, **Web/Desktop**, and **Foldables**. Since we currently only have Mobile designs, our immediate phase is **Strict Responsiveness**, while architecting the app to easily support **Adaptiveness** in the future.

## Phase 1: Responsive Foundations (Current Phase)
The immediate goal is that the app *never breaks* on any screen size. It must fluidly stretch, scale, wrap, or scroll its content. 

### Core Rules for Developers:
1.  **Never hardcode dimensions**: Do not use `width: 300` or `height: 800`. Use `Expanded`, `Flexible`, `BoxConstraints(maxWidth: ...)`, or let the child dictate its size.
2.  **Scroll Everything Dynamic**: Any column containing dynamic data or stacked text fields must be wrapped in a `SingleChildScrollView` or `ListView`. Content flows; it never clips.
3.  **Use Breakpoint Utilities**: Use `LayoutBuilder` or `MediaQuery` to detect screen widths, and adjust paddings and grid row counts. (e.g., A grid might show 2 columns on mobile, but 4 on a tablet).
4.  **Embrace Safe Areas**: Always wrap top-level bodies in `SafeArea` to handle device notches, gesture bars, and status bars.

## Phase 2: Adaptive & Foldable Architectures (Future Provision)
When tablet/web designs are complete, the app must structurally adapt (e.g., morphing a Bottom Navigation Bar into a Side Navigation Rail). We will provision for this now by centralizing our shell.

### The Provision (How we prepare):
Instead of hardcoding a `BottomNavigationBar` into `HomePage`, we will build a wrapper called `AdaptiveShellScaffold`. Currently, it will always just show a bottom navigation bar. But later, we only have to change *this one file* to make the entire app adaptive.

### Recommended Flutter Packages for Phase 2:
When we are ready to implement true adaptiveness and foldable support, we will leverage the official Flutter toolkit:

1.  **`flutter_adaptive_scaffold`**:
    *   *Purpose*: Officially maintained package by Google. It automatically transitions the root navigation from `BottomNavigationBar` (Mobile) to `NavigationRail` (Tablet) to `NavigationDrawer` (Desktop) based on screen width.
    *   *Why*: It saves hundreds of lines of boilerplate layout code.

2.  **`dual_screen`**:
    *   *Purpose*: Essential for Foldables (like Galaxy Z Fold or Surface Duo). It provides `TwoPane` widgets to automatically handle the hinge in the middle of the screen.
    *   *Usage Example*: On a foldable, an email list stays on the left screen, and reading the email happens on the right screen. If folded closed to the outer screen, it collapses into a standard mobile navigation stack.

---

### Execution Plan (Next Steps)
1.  **Design System Widgets**: Build base components (`KachodaCard`, `KachodaButton`) using fluid `BoxConstraints` rather than fixed sizes.
2.  **`ResponsiveUtils`**: Create a utility class exposing simple boolean getters like `ResponsiveUtils.isMobile(context)`. 
3.  **The Shell Provision**: Create a basic `KachodaAdaptiveScaffold` in `lib/shared/widgets/` to act as the root layout shell for the app, ready for future expansion.
