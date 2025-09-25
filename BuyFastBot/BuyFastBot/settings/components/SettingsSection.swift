//
//  SettingsSection.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct SettingsSectionView: View {
    let section: SettingsSection
    @State private var animateItems = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section Header
            Text(section.title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 20)
            
            // Section Items
            VStack(spacing: 8) {
                ForEach(Array(section.items.enumerated()), id: \.offset) { index, item in
                    SettingsItemRow(item: item)
                        .opacity(animateItems ? 1 : 0)
                        .offset(y: animateItems ? 0 : 20)
                        .animation(.easeOut(duration: 0.5).delay(Double(index) * 0.1), value: animateItems)
                }
            }
            .padding(.horizontal, 20)
        }
        .onAppear {
            withAnimation {
                animateItems = true
            }
        }
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 24) {
            ForEach(SettingsSection.sampleSections) { section in
                SettingsSectionView(section: section)
            }
        }
        .padding(.vertical)
    }
    .background(
        LinearGradient(
            gradient: Gradient(colors: [
                Color(hex: "0A0A23"),
                Color(hex: "9D00FF").opacity(0.8)
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
    )
}
