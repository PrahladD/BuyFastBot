//
//  RecentActivityCard.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct RecentActivityCard: View {
    let activity: RecentActivity
    @State private var isPressed = false
    
    private var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: activity.date, relativeTo: Date())
    }
    
    var body: some View {
        HStack(spacing: 16) {
            // Activity Icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                activityGradientColors[0],
                                activityGradientColors[1]
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 44, height: 44)
                
                Image(systemName: activity.type.icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
            }
            
            // Activity Details
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                Text(timeAgo)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            // Amount and Savings
            VStack(alignment: .trailing, spacing: 4) {
                if activity.amount > 0 {
                    Text("-$\(activity.amount, specifier: "%.2f")")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if activity.savings > 0 {
                    Text("+$\(activity.savings, specifier: "%.2f")")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Color(hex: "39FF14"))
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.08),
                            Color.white.opacity(0.03)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(hex: "F2F2F2").opacity(0.1), lineWidth: 1)
                )
        )
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
    }
    
    private var activityGradientColors: [Color] {
        switch activity.type {
        case .purchase:
            return [Color(hex: "9D00FF"), Color(hex: "FF0099")]
        case .saving:
            return [Color(hex: "39FF14"), Color(hex: "00FFFF")]
        case .cashback:
            return [Color(hex: "00FFFF"), Color(hex: "9D00FF")]
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        ForEach(RecentActivity.sampleData, id: \.id) { activity in
            RecentActivityCard(activity: activity)
        }
    }
    .padding()
    .background(Color(hex: "0A0A23"))
}
