//
//  SettingsTabView.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct SettingsTabView: View {
    @State private var refreshTrigger = false
    @State private var animateContent = false
    @State private var showingSignOutAlert = false
    
    // Sample data - in real app this would come from view model
    private let userProfile = UserProfile.sampleProfile
    private let settingsSections = SettingsSection.sampleSections
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 24) {
                // Settings Header
                SettingsHeader(profile: userProfile)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .opacity(animateContent ? 1 : 0)
                    .offset(y: animateContent ? 0 : -20)
                    .animation(.easeOut(duration: 0.6).delay(0.1), value: animateContent)
                
                // Payment Limit Card
                PaymentLimitCard()
                    .padding(.horizontal, 20)
                    .opacity(animateContent ? 1 : 0)
                    .offset(y: animateContent ? 0 : 30)
                    .animation(.easeOut(duration: 0.6).delay(0.3), value: animateContent)
                
                // Settings Sections
                ForEach(Array(settingsSections.enumerated()), id: \.offset) { index, section in
                    SettingsSectionView(section: enhancedSection(section))
                        .opacity(animateContent ? 1 : 0)
                        .offset(y: animateContent ? 0 : 30)
                        .animation(.easeOut(duration: 0.6).delay(Double(index) * 0.1 + 0.4), value: animateContent)
                }
                
                // Sign Out Section
                VStack(spacing: 16) {
                    Text("Account Actions")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)
                    
                    VStack(spacing: 12) {
                        // Sign Out Button
                        SignOutButton {
                            showingSignOutAlert = true
                        }
                        
                        // Delete Account Button
                        DeleteAccountButton {
                            // Delete account action
                            print("Delete account tapped")
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .opacity(animateContent ? 1 : 0)
                .offset(y: animateContent ? 0 : 30)
                .animation(.easeOut(duration: 0.6).delay(0.9), value: animateContent)
                
                // Bottom padding for safe area
                Color.clear
                    .frame(height: 20)
            }
        }
        .refreshable {
            // Pull to refresh action
            refreshTrigger.toggle()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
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
        .onAppear {
            withAnimation {
                animateContent = true
            }
        }
        .alert("Sign Out", isPresented: $showingSignOutAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Sign Out", role: .destructive) {
                // Sign out action
                print("User signed out")
            }
        } message: {
            Text("Are you sure you want to sign out?")
        }
    }
    
    // Enhanced section with proper actions
    private func enhancedSection(_ section: SettingsSection) -> SettingsSection {
        let enhancedItems = section.items.map { item in
            SettingsItem(
                title: item.title,
                subtitle: item.subtitle,
                icon: item.icon,
                iconColor: item.iconColor,
                itemType: item.itemType,
                hasDisclosure: item.hasDisclosure
            ) {
                handleSettingsAction(for: item.title)
            }
        }
        
        return SettingsSection(title: section.title, items: enhancedItems)
    }
    
    // Handle different settings actions
    private func handleSettingsAction(for itemTitle: String) {
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.impactOccurred()
        
        switch itemTitle {
        case "Edit Profile":
            print("Edit Profile tapped")
        case "Membership":
            print("Membership tapped")
        case "Payment Methods":
            print("Payment Methods tapped")
        case "Addresses":
            print("Addresses tapped")
        case "Notifications":
            print("Notifications tapped")
        case "Theme":
            print("Theme tapped")
        case "Language":
            print("Language tapped")
        case "Currency":
            print("Currency tapped")
        case "Privacy Settings":
            print("Privacy Settings tapped")
        case "Security":
            print("Security tapped")
        case "Data & Storage":
            print("Data & Storage tapped")
        case "Help Center":
            print("Help Center tapped")
        case "Contact Support":
            print("Contact Support tapped")
        case "Feedback":
            print("Feedback tapped")
        case "Rate App":
            print("Rate App tapped")
        case "Terms of Service":
            print("Terms of Service tapped")
        case "Privacy Policy":
            print("Privacy Policy tapped")
        default:
            print("\(itemTitle) tapped")
        }
    }
}

// Sign Out Button
struct SignOutButton: View {
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            
            let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
            impactFeedback.impactOccurred()
            
            action()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }) {
            HStack(spacing: 12) {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Text("Sign Out")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "FF0099").opacity(isPressed ? 0.8 : 0.6),
                                Color(hex: "FF0099").opacity(isPressed ? 0.6 : 0.4)
                            ]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color(hex: "FF0099").opacity(0.8), lineWidth: 1)
                    )
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
            .shadow(
                color: Color(hex: "FF0099").opacity(isPressed ? 0.4 : 0.2),
                radius: isPressed ? 12 : 8,
                x: 0,
                y: 4
            )
        }
        .buttonStyle(PlainButtonStyle())
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
    }
}

// Delete Account Button
struct DeleteAccountButton: View {
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            
            let impactFeedback = UIImpactFeedbackGenerator(style: .heavy)
            impactFeedback.impactOccurred()
            
            action()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }) {
            HStack(spacing: 12) {
                Image(systemName: "trash")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Color(hex: "FF4444"))
                
                Text("Delete Account")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(hex: "FF4444"))
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.white.opacity(isPressed ? 0.15 : 0.1),
                                Color.white.opacity(isPressed ? 0.1 : 0.05)
                            ]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color(hex: "FF4444").opacity(0.5), lineWidth: 1)
                    )
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
            .shadow(
                color: Color(hex: "FF4444").opacity(isPressed ? 0.3 : 0.1),
                radius: isPressed ? 8 : 4,
                x: 0,
                y: 2
            )
        }
        .buttonStyle(PlainButtonStyle())
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
    }
}

#Preview {
    SettingsTabView()
}