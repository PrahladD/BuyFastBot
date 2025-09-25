//
//  WatchListManager.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import Foundation
import SwiftUI

@MainActor
@Observable
class WatchListManager {
    static let shared = WatchListManager()
    
    private(set) var watchedProducts: [WatchedProduct] = []
    private(set) var paymentLimit: Double = 250.0
    private(set) var isAutoPayEnabled: Bool = true
    
    private init() {
        // Load initial sample data
        loadSampleData()
    }
    
    // MARK: - Watch List Management
    
    func addToWatchList(_ product: MarketItem) {
        let watchedProduct = WatchedProduct(
            id: product.id,
            name: product.name,
            price: product.salePrice,
            originalPrice: product.originalPrice,
            brand: product.brand,
            category: product.category,
            imageName: product.imageName,
            dateAdded: Date()
        )
        
        if !watchedProducts.contains(where: { $0.id == product.id }) {
            watchedProducts.append(watchedProduct)
            
            // Haptic feedback
            let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
            impactFeedback.impactOccurred()
        }
    }
    
    func removeFromWatchList(_ productId: UUID) {
        watchedProducts.removeAll { $0.id == productId }
        
        // Haptic feedback
        let impactFeedback = UIImpactFeedbackGenerator(style: .light)
        impactFeedback.impactOccurred()
    }
    
    func removeFromWatchList(_ productName: String) {
        watchedProducts.removeAll { $0.name == productName }
        
        // Haptic feedback
        let impactFeedback = UIImpactFeedbackGenerator(style: .light)
        impactFeedback.impactOccurred()
    }
    
    func isWatched(_ productId: UUID) -> Bool {
        return watchedProducts.contains { $0.id == productId }
    }
    
    func isWatched(_ productName: String) -> Bool {
        return watchedProducts.contains { $0.name == productName }
    }
    
    // MARK: - Payment Settings
    
    func updatePaymentLimit(_ newLimit: Double) {
        paymentLimit = max(50.0, min(1000.0, newLimit))
        
        // Haptic feedback
        let impactFeedback = UIImpactFeedbackGenerator(style: .light)
        impactFeedback.impactOccurred()
    }
    
    func toggleAutoPayment() {
        isAutoPayEnabled.toggle()
        
        // Haptic feedback
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.impactOccurred()
    }
    
    func setAutoPayment(_ enabled: Bool) {
        isAutoPayEnabled = enabled
    }
    
    // MARK: - Auto Purchase Logic
    
    func getEligibleProducts() -> [WatchedProduct] {
        return watchedProducts.filter { $0.price <= paymentLimit }
    }
    
    func canAutoPurchase(_ product: WatchedProduct) -> Bool {
        return isAutoPayEnabled && product.price <= paymentLimit
    }
    
    // MARK: - Sample Data
    
    private func loadSampleData() {
        // Create sample watched products
        let sampleProducts = [
            WatchedProduct(
                name: "iPhone 15 Pro Max",
                price: 999.99,
                originalPrice: 1199.99,
                brand: "Apple",
                category: .electronics,
                imageName: "iphone",
                dateAdded: Calendar.current.date(byAdding: .day, value: -3, to: Date()) ?? Date()
            ),
            WatchedProduct(
                name: "MacBook Air M3",
                price: 1099.99,
                originalPrice: 1299.99,
                brand: "Apple",
                category: .electronics,
                imageName: "laptopcomputer",
                dateAdded: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date()
            ),
            WatchedProduct(
                name: "AirPods Pro",
                price: 199.99,
                originalPrice: 249.99,
                brand: "Apple",
                category: .electronics,
                imageName: "airpods",
                dateAdded: Date()
            )
        ]
        
        watchedProducts = sampleProducts
    }
}

// MARK: - Watched Product Model

struct WatchedProduct: Identifiable, Codable {
    let id: UUID
    let name: String
    let price: Double
    let originalPrice: Double
    let brand: String
    let category: MarketCategory
    let imageName: String
    let dateAdded: Date
    
    init(id: UUID = UUID(), name: String, price: Double, originalPrice: Double, brand: String, category: MarketCategory, imageName: String, dateAdded: Date) {
        self.id = id
        self.name = name
        self.price = price
        self.originalPrice = originalPrice
        self.brand = brand
        self.category = category
        self.imageName = imageName
        self.dateAdded = dateAdded
    }
    
    var savings: Double {
        return originalPrice - price
    }
    
    var savingsPercentage: Double {
        return (savings / originalPrice) * 100
    }
}

// MARK: - Extensions

extension WatchedProduct {
    static func from(marketItem: MarketItem) -> WatchedProduct {
        return WatchedProduct(
            id: marketItem.id,
            name: marketItem.name,
            price: marketItem.salePrice,
            originalPrice: marketItem.originalPrice,
            brand: marketItem.brand,
            category: marketItem.category,
            imageName: marketItem.imageName,
            dateAdded: Date()
        )
    }
}
