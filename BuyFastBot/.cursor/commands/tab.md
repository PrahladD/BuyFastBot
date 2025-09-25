---
description: Create a SwiftUI tab component with Market, Dashboard, and Settings
globs:
  - "*.swift"
alwaysApply: false
---

# Rule Details

- Clear the content from `MainContentView` and Use the `MainContentView` as the **root container** for the tab layout.
- Tabs consist of **Market**, **Dashboard**, and **Settings**.
- Each tab must have:
  - Apply the design base on `design_rule.mdc`
  - Reference the `images/tab.png` for the tab ui and replicate it
  - **Appropriate name** displayed below the icon.
  - **Icon above the name** using SF Symbols or custom images.
  - **Selected vs unselected states** with different colors, opacity, or scale.
  - Smooth **transition animations** when switching tabs.
  - tab names should use `#9D00FF` when in selected state 
- **State Management:**
  - Use `@State` or `@Binding` to track the currently selected tab.
  - Ensure the selection updates the content of `MainContentView`.
  - All UI updates must happen on the **MainActor** for thread safety.

- **Code Organization:**
  - Keep `MainContentView` clean; delegate each tab to its own `View` struct.
  - Apply consistent naming conventions for clarity.
  - Avoid deprecated SwiftUI APIs; follow Apple guidelines.
  - Create a folder for each tab such as `market, dashboard and settings` and place each tab files in respective folders: ie market -> MarketTabView and so on.
  - Do not implement the body of these tabviews.

# Example Structure

MainContentView
├─ MarketTabView
├─ DashboardTabView
└─ SettingsTabView

- Each `TabView` handles its own content and logic.
- Tab selection and state changes are managed in `MainContentView`.

