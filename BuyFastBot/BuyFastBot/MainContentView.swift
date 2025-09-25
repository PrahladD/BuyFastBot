//
//  MainContentView.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//  SwiftUI Tab Component with Market, Dashboard, and Settings
//

import SwiftUI

// MARK: - Tab Item Enum
enum TabItem: String, CaseIterable {
    case market = "Market"
    case dashboard = "Dashboard"
    case settings = "Settings"
    
    var icon: String {
        switch self {
        case .market:
            return "storefront.fill"
        case .dashboard:
            return "chart.bar.fill"
        case .settings:
            return "gearshape.fill"
        }
    }
    
    var unselectedIcon: String {
        switch self {
        case .market:
            return "storefront"
        case .dashboard:
            return "chart.bar"
        case .settings:
            return "gearshape"
        }
    }
}

// MARK: - Main Content View (Root Container)
struct MainContentView: View {
    @State private var selectedTab: TabItem = .market
    
    var body: some View {
        VStack(spacing: 0) {
            // Main Content Area
            ZStack {
                switch selectedTab {
                case .market:
                    MarketTabView()
                        .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
                case .dashboard:
                    DashboardTabView()
                        .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
                case .settings:
                    SettingsTabView()
                        .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .animation(.easeInOut(duration: 0.3), value: selectedTab)
            
            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
        }
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "0A0A23"),
                    Color(hex: "9D00FF").opacity(0.8)
                        ,
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .ignoresSafeArea(.all, edges: .bottom)
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: TabItem
    @Namespace private var tabSelection
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(TabItem.allCases, id: \.self) { tab in
                CustomTabBarItem(
                    tab: tab,
                    isSelected: selectedTab == tab,
                    namespace: tabSelection
                ) {
                    // Smooth animation with spring effect
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        selectedTab = tab
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 36) // Account for safe area
        .background(
            // Glassmorphism effect
            ZStack {
                // Background blur
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.black.opacity(0.75))
                    .blur(radius: 12)
                
                // Gradient overlay
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.white.opacity(0.15),
                                Color.white.opacity(0.05),
                                Color.clear
                            ]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                
                // Neon border effect
                RoundedRectangle(cornerRadius: 24)
                    .stroke(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "9D00FF").opacity(0.6),
                                Color(hex: "00FFFF"),
                                Color(hex: "FF0099")
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        lineWidth: 1
                    )
            }
        )
        .shadow(
            color: Color(hex: "9D00FF").opacity(0.3),
            radius: 12,
            x: 0,
            y: 4
        )
    }
}

// MARK: - Custom Tab Bar Item
struct CustomTabBarItem: View {
    let tab: TabItem
    let isSelected: Bool
    let namespace: Namespace.ID
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                // Icon with glow effect
                ZStack {
                    // Glow effect for selected state
                    if isSelected {
                        Image(systemName: tab.icon)
                            .font(.system(size: 22, weight: .bold))
                           
                    }
                    
                    // Main icon
                    Image(systemName: isSelected ? tab.icon : tab.unselectedIcon)
                        .font(.system(size: 22, weight: isSelected ? .bold : .medium))
                        .foregroundColor(isSelected ? Color(hex: "9D00FF") : Color.white.opacity(0.65))
                        .scaleEffect(isSelected ? 1.15 : 1.0)
                }
                
                // Tab Name (using #9D00FF when selected)
                Text(tab.rawValue)
                    .font(.system(size: 13, weight: isSelected ? .semibold : .medium, design: .rounded))
                    .foregroundColor(isSelected ? Color(hex: "9D00FF") : Color.white.opacity(0.65))
                    .scaleEffect(isSelected ? 1.05 : 1.0)
                
                // Selection Indicator
                if isSelected {
                    ZStack {
                        // Glow effect
                        Circle()
                            .fill(Color(hex: "9D00FF"))
                            .frame(width: 6, height: 6)
                            .opacity(0.8)
                        
                        // Main indicator
                        Circle()
                            .fill(Color(hex: "9D00FF"))
                            .frame(width: 5, height: 5)
                            .matchedGeometryEffect(id: "selectedTab", in: namespace)
                    }
                } else {
                    // Invisible placeholder to maintain layout
                    Circle()
                        .fill(Color.clear)
                        .frame(width: 5, height: 5)
                }
            }
            .frame(height: 70)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(PlainButtonStyle())
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.15)) {
                isPressed = pressing
            }
        }, perform: {})
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: isSelected)
        .animation(.easeInOut(duration: 0.15), value: isPressed)
    }
}

#Preview {
    MainContentView()
}
