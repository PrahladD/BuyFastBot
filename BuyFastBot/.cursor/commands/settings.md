---
description: Create a SwiftUI market screen
globs:
  - "*.swift"
alwaysApply: false
---

# Rule Details

- DashboardTabView:
  - Apply the design base on `design_rule.mdc`
  - Reference the `images/settings.png` for the settings ui and replicate ui in the SettingsTabView.swift
  - Add default images for dumpy product data
  - use proper colors and themes.
  - make all the actionable components clickable and reactive
  - Do not create extras Ui's or sections that are not in the provided image reference
  - there should be a section set a `$` limit for automatic payment on based on the limit set on certain products ie ar marked as `Watch` this component should be fully reactive.
  - should also be able to add the products available on `MarketTabView` to the `Watch List` on the `Watch Component` this functionality should happen seemlessly.

- **Code Organization:**
  - Reference the `images/settings.png` for the settings ui and replicate ui in the MarketTabSettingsTabViewView.swift
` clean; delegate each tab to its own `View` struct.
  - Apply consistent naming conventions for clarity.
  - Create a folder for each sub components under the parent view folder