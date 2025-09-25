//
//  ProductCard.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import SwiftUI

struct ProductCard: View {
    let product: Product
    @State private var isPressed = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Product Image & Category
            ZStack(alignment: .topTrailing) {
                // Product Image Background
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "9D00FF").opacity(0.3),
                                Color(hex: "00FFFF").opacity(0.2)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 120)
                
                // SF Symbol as Product Image
                Image(systemName: product.imageName)
                    .font(.system(size: 40, weight: .light))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Savings Badge
                VStack(spacing: 2) {
                    Text("SAVE")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(.white)
                    Text("$\(Int(product.savings))")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(hex: "39FF14"))
                )
                .offset(x: -8, y: 8)
            }
            
            // Product Details
            VStack(alignment: .leading, spacing: 6) {
                // Brand & Category
                HStack {
                    Text(product.brand)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(Color(hex: "00FFFF"))
                    
                    Spacer()
                    
                    Text(product.category.rawValue)
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }
                
                // Product Name
                Text(product.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                // Rating
                HStack(spacing: 4) {
                    ForEach(0..<5) { index in
                        Image(systemName: index < Int(product.rating) ? "star.fill" : "star")
                            .font(.system(size: 10))
                            .foregroundColor(Color(hex: "39FF14"))
                    }
                    
                    Text("\(product.rating, specifier: "%.1f")")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                // Pricing
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text("$\(product.salePrice, specifier: "%.2f")")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Text("$\(product.originalPrice, specifier: "%.2f")")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.6))
                            .strikethrough()
                    }
                    
                    Text("\(Int(product.savingsPercentage))% OFF")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(Color(hex: "FF0099"))
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 12)
        }
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.1),
                            Color.white.opacity(0.05)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color(hex: "F2F2F2").opacity(0.2), lineWidth: 1)
                )
        )
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .shadow(
            color: Color(hex: "9D00FF").opacity(0.2),
            radius: isPressed ? 12 : 8,
            x: 0,
            y: 4
        )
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
}

#Preview {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
        ForEach(Array(Product.sampleProducts.prefix(4))) { product in
            ProductCard(product: product)
        }
    }
    .padding()
    .background(Color(hex: "0A0A23"))
}
