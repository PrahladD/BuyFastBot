---
description: Create a SwiftUI market screen
globs:
  - "*.swift"
alwaysApply: false
---

# Rule Details

- DashboardTabView:
  - Apply the design base on `design_rule.mdc`
  - Reference the `images/market.png` for the market ui and replicate ui in the MarketTabView.swift
  - Add default images for dumpy product data
  - Use `LazyVStack` or `LazyVGrid` with smooth and cool animations for each sections.
  - Do not create extras Ui's or sections that are not in the provided image reference

- **Code Organization:**
  - Keep `  - Reference the `images/market.png` for the market ui and replicate ui in the MarketTabView.swift
` clean; delegate each tab to its own `View` struct.
  - Apply consistent naming conventions for clarity.
  - Create a folder for each sub components under the parent view folder

