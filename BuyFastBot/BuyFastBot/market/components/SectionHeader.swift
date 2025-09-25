//
//  SectionHeader.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct SectionHeader: View {
    let title: String
    let subtitle: String
    let showViewAll: Bool
    let viewAllAction: (() -> Void)?
    
    init(title: String, subtitle: String, showViewAll: Bool = true, viewAllAction: (() -> Void)? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.showViewAll = showViewAll
        self.viewAllAction = viewAllAction
    }
    
    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            if showViewAll {
                Button(action: {
                    viewAllAction?()
                }) {
                    HStack(spacing: 4) {
                        Text("View All")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(Color(hex: "00FFFF"))
                        
                        Image(systemName: "arrow.right")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(Color(hex: "00FFFF"))
                    }
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        SectionHeader(
            title: "🔥 Hot Deals",
            subtitle: "Limited time offers"
        )
        
        SectionHeader(
            title: "Categories",
            subtitle: "Shop by category",
            showViewAll: false
        )
    }
    .padding()
    .background(Color(hex: "0A0A23"))
}
