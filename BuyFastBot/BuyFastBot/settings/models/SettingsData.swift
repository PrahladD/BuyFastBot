//
//  SettingsData.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import Foundation

struct SettingsSection: Identifiable {
    let id: UUID = UUID()
    let title: String
    let items: [SettingsItem]
}

struct SettingsItem: Identifiable {
    let id: UUID = UUID()
    let title: String
    let subtitle: String?
    let icon: String
    let iconColor: String
    let itemType: SettingsItemType
    let hasDisclosure: Bool
    let action: () -> Void
    
    init(title: String, subtitle: String? = nil, icon: String, iconColor: String = "9D00FF", itemType: SettingsItemType = .navigation, hasDisclosure: Bool = true, action: @escaping () -> Void = {}) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.iconColor = iconColor
        self.itemType = itemType
        self.hasDisclosure = hasDisclosure
        self.action = action
    }
}

enum SettingsItemType {
    case navigation
    case toggle
    case selection
    case action
    case info
}

struct UserProfile {
    let id: UUID = UUID()
    let name: String
    let email: String
    let avatar: String
    let membershipTier: MembershipTier
    let joinDate: Date
    let totalSavings: Double
    let totalOrders: Int
}

enum MembershipTier: String, CaseIterable {
    case basic = "Basic"
    case premium = "Premium"
    case elite = "Elite"
    
    var color: String {
        switch self {
        case .basic:
            return "39FF14"
        case .premium:
            return "00FFFF"
        case .elite:
            return "FF0099"
        }
    }
    
    var benefits: [String] {
        switch self {
        case .basic:
            return ["Basic deals access", "Standard support"]
        case .premium:
            return ["Exclusive deals", "Priority support", "Free shipping"]
        case .elite:
            return ["VIP deals", "24/7 support", "Free shipping", "Personal advisor"]
        }
    }
}

// Sample settings data
extension UserProfile {
    static let sampleProfile = UserProfile(
        name: "Prahlad Dhungana",
        email: "prahlad@buyfast.com",
        avatar: "person.circle.fill",
        membershipTier: .premium,
        joinDate: Calendar.current.date(byAdding: .year, value: -2, to: Date()) ?? Date(),
        totalSavings: 2847.50,
        totalOrders: 127
    )
}

// Payment Settings Data
struct PaymentSettings {
    var autoPayEnabled: Bool
    var paymentLimit: Double
    var watchedProducts: [String]
    
    static let sample = PaymentSettings(
        autoPayEnabled: true,
        paymentLimit: 250.0,
        watchedProducts: ["iPhone 15 Pro", "MacBook Air M3", "AirPods Pro"]
    )
}

extension SettingsSection {
    static let sampleSections: [SettingsSection] = [
        SettingsSection(
            title: "Account",
            items: [
                SettingsItem(
                    title: "Edit Profile",
                    subtitle: "Update your personal information",
                    icon: "person.crop.circle",
                    iconColor: "9D00FF"
                ),
                SettingsItem(
                    title: "Membership",
                    subtitle: "Manage your membership plan",
                    icon: "crown",
                    iconColor: "FFD700"
                ),
                SettingsItem(
                    title: "Payment Methods",
                    subtitle: "Manage cards and payment options",
                    icon: "creditcard",
                    iconColor: "00FFFF"
                ),
                SettingsItem(
                    title: "Addresses",
                    subtitle: "Shipping and billing addresses",
                    icon: "location",
                    iconColor: "39FF14"
                )
            ]
        ),
        SettingsSection(
            title: "Preferences",
            items: [
                SettingsItem(
                    title: "Notifications",
                    subtitle: "Push notifications and alerts",
                    icon: "bell",
                    iconColor: "FF0099"
                ),
                SettingsItem(
                    title: "Theme",
                    subtitle: "App appearance and theme",
                    icon: "paintbrush",
                    iconColor: "9D00FF"
                ),
                SettingsItem(
                    title: "Language",
                    subtitle: "English",
                    icon: "globe",
                    iconColor: "00FFFF"
                ),
                SettingsItem(
                    title: "Currency",
                    subtitle: "USD ($)",
                    icon: "dollarsign.circle",
                    iconColor: "39FF14"
                )
            ]
        ),
        SettingsSection(
            title: "Privacy & Security",
            items: [
                SettingsItem(
                    title: "Privacy Settings",
                    subtitle: "Control your data and privacy",
                    icon: "lock.shield",
                    iconColor: "FF0099"
                ),
                SettingsItem(
                    title: "Security",
                    subtitle: "Two-factor authentication",
                    icon: "key",
                    iconColor: "FFD700"
                ),
                SettingsItem(
                    title: "Data & Storage",
                    subtitle: "Manage app data and cache",
                    icon: "internaldrive",
                    iconColor: "9D00FF"
                )
            ]
        ),
        SettingsSection(
            title: "Support",
            items: [
                SettingsItem(
                    title: "Help Center",
                    subtitle: "FAQs and tutorials",
                    icon: "questionmark.circle",
                    iconColor: "00FFFF"
                ),
                SettingsItem(
                    title: "Contact Support",
                    subtitle: "Get help from our team",
                    icon: "message",
                    iconColor: "39FF14"
                ),
                SettingsItem(
                    title: "Feedback",
                    subtitle: "Share your thoughts",
                    icon: "heart.text.square",
                    iconColor: "FF0099"
                ),
                SettingsItem(
                    title: "Rate App",
                    subtitle: "Rate us on App Store",
                    icon: "star",
                    iconColor: "FFD700"
                )
            ]
        ),
        SettingsSection(
            title: "About",
            items: [
                SettingsItem(
                    title: "Terms of Service",
                    subtitle: "Read our terms and conditions",
                    icon: "doc.text",
                    iconColor: "9D00FF"
                ),
                SettingsItem(
                    title: "Privacy Policy",
                    subtitle: "How we handle your data",
                    icon: "hand.raised",
                    iconColor: "00FFFF"
                ),
                SettingsItem(
                    title: "App Version",
                    subtitle: "v2.1.0 (Build 2124)",
                    icon: "info.circle",
                    iconColor: "39FF14",
                    hasDisclosure: false
                )
            ]
        )
    ]
}
