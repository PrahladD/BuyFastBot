---
description: Create a SwiftUI dashbord screen
globs:
  - "*.swift"
alwaysApply: false
---

# Rule Details

- DashboardTabView:
  - Apply the design base on `design_rule.mdc`
  - Reference the `images/dashbord.png` for the dashboard ui and replicate ui in the DashbordTabView.swift
  - Add default images for dumpy product data
  - mimic the line and bar graphs which can both bee previewed.
  - show my collections ui for past purchased products `LazyVStack` or `LazyVGrid`
  - Do not create extras Ui's or sections

- **Code Organization:**
  - Keep `DashboardTabView` clean; delegate each tab to its own `View` struct.
  - Apply consistent naming conventions for clarity.
  - Create a folder for each sub components under the parent view folder

