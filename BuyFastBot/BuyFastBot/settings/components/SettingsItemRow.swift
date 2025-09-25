//
//  SettingsItemRow.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct SettingsItemRow: View {
    let item: SettingsItem
    @State private var isPressed = false
    @State private var isToggled = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            
            // Haptic feedback
            let impactFeedback = UIImpactFeedbackGenerator(style: .light)
            impactFeedback.impactOccurred()
            
            // Execute action
            item.action()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }) {
            HStack(spacing: 16) {
                // Icon
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(hex: item.iconColor),
                                    Color(hex: item.iconColor).opacity(0.7)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: item.icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                }
                .shadow(color: Color(hex: item.iconColor).opacity(0.3), radius: 4, x: 0, y: 2)
                
                // Content
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.title)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    if let subtitle = item.subtitle {
                        Text(subtitle)
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.white.opacity(0.7))
                            .lineLimit(2)
                    }
                }
                
                Spacer()
                
                // Right Accessory
                Group {
                    switch item.itemType {
                    case .toggle:
                        Toggle("", isOn: $isToggled)
                            .toggleStyle(CustomToggleStyle())
                            .scaleEffect(0.8)
                    case .selection, .navigation:
                        if item.hasDisclosure {
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white.opacity(0.4))
                        }
                    case .action, .info:
                        EmptyView()
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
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
                            .stroke(
                                Color(hex: "F2F2F2").opacity(isPressed ? 0.3 : 0.2),
                                lineWidth: 1
                            )
                    )
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
            .shadow(
                color: Color(hex: item.iconColor).opacity(isPressed ? 0.3 : 0.1),
                radius: isPressed ? 8 : 4,
                x: 0,
                y: 2
            )
        }
        .buttonStyle(PlainButtonStyle())
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
    }
}

struct CustomToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            
            RoundedRectangle(cornerRadius: 16)
                .fill(configuration.isOn ? 
                      LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "9D00FF"),
                            Color(hex: "00FFFF")
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                      ) :
                      LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.2),
                            Color.white.opacity(0.1)
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                      )
                )
                .frame(width: 50, height: 28)
                .overlay(
                    Circle()
                        .fill(Color.white)
                        .frame(width: 22, height: 22)
                        .offset(x: configuration.isOn ? 11 : -11)
                        .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 1)
                )
                .onTapGesture {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        configuration.isOn.toggle()
                    }
                }
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        SettingsItemRow(item: SettingsSection.sampleSections[0].items[0])
        SettingsItemRow(item: SettingsSection.sampleSections[1].items[0])
        SettingsItemRow(item: SettingsSection.sampleSections[2].items[0])
    }
    .padding()
    .background(Color(hex: "0A0A23"))
}
