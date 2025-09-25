//
//  SettingsHeader.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct SettingsHeader: View {
    let profile: UserProfile
    @State private var isPressed = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Header Title
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Settings")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Manage your account and preferences")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                // Notification Bell
                Button(action: {
                    // Notifications action
                }) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.15),
                                        Color.white.opacity(0.05)
                                    ]),
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 44, height: 44)
                        
                        Image(systemName: "bell")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                        
                        // Notification Badge
                        Circle()
                            .fill(Color(hex: "FF0099"))
                            .frame(width: 12, height: 12)
                            .offset(x: 12, y: -12)
                    }
                }
            }
            
            // Profile Card
            Button(action: {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    withAnimation(.easeInOut(duration: 0.1)) {
                        isPressed = false
                    }
                }
            }) {
                HStack(spacing: 16) {
                    // Profile Avatar
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color(hex: profile.membershipTier.color),
                                        Color(hex: profile.membershipTier.color).opacity(0.7)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: profile.avatar)
                            .font(.system(size: 28, weight: .medium))
                            .foregroundColor(.white)
                        
                        // Membership Badge
                        VStack(spacing: 0) {
                            Spacer()
                            HStack {
                                Spacer()
                                
                                ZStack {
                                    Circle()
                                        .fill(Color(hex: profile.membershipTier.color))
                                        .frame(width: 20, height: 20)
                                    
                                    Image(systemName: profile.membershipTier == .elite ? "crown.fill" : 
                                          profile.membershipTier == .premium ? "star.fill" : "checkmark")
                                        .font(.system(size: 10, weight: .bold))
                                        .foregroundColor(.white)
                                }
                                .shadow(color: Color(hex: profile.membershipTier.color).opacity(0.5), radius: 4, x: 0, y: 2)
                            }
                        }
                    }
                    .shadow(color: Color(hex: profile.membershipTier.color).opacity(0.4), radius: 12, x: 0, y: 4)
                    
                    // Profile Info
                    VStack(alignment: .leading, spacing: 6) {
                        Text(profile.name)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(profile.email)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.7))
                        
                        // Membership & Stats
                        HStack(spacing: 12) {
                            HStack(spacing: 4) {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color(hex: profile.membershipTier.color))
                                Text(profile.membershipTier.rawValue)
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(Color(hex: profile.membershipTier.color))
                            }
                            
                            Text("•")
                                .foregroundColor(.white.opacity(0.5))
                            
                            Text("$\(Int(profile.totalSavings)) saved")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    // Edit Icon
                    Image(systemName: "pencil.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(Color(hex: "00FFFF"))
                        .background(
                            Circle()
                                .fill(Color.black.opacity(0.3))
                                .frame(width: 28, height: 28)
                        )
                }
                .padding(20)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(isPressed ? 0.15 : 0.12),
                                    Color.white.opacity(isPressed ? 0.1 : 0.06)
                                ]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(hex: profile.membershipTier.color).opacity(0.6),
                                            Color(hex: profile.membershipTier.color).opacity(0.3)
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1
                                )
                        )
                )
                .scaleEffect(isPressed ? 0.98 : 1.0)
                .shadow(
                    color: Color(hex: profile.membershipTier.color).opacity(isPressed ? 0.4 : 0.2),
                    radius: isPressed ? 16 : 12,
                    x: 0,
                    y: 6
                )
            }
            .buttonStyle(PlainButtonStyle())
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
        }
    }
}

#Preview {
    SettingsHeader(profile: UserProfile.sampleProfile)
        .padding()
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
