//
//  ProductData.swift
//  BuyFastBot
//
//  Created by Prahlad Dhungana on 2025-09-25.
//

import Foundation

struct Product: Identifiable {
    let id: UUID = UUID()
    let name: String
    let originalPrice: Double
    let salePrice: Double
    let imageName: String
    let category: ProductCategory
    let purchaseDate: Date
    let rating: Double
    let brand: String
    
    var savings: Double {
        return originalPrice - salePrice
    }
    
    var savingsPercentage: Double {
        return (savings / originalPrice) * 100
    }
}

enum ProductCategory: String, CaseIterable {
    case electronics = "Electronics"
    case clothing = "Clothing"
    case home = "Home & Garden"
    case beauty = "Beauty"
    case books = "Books"
    case sports = "Sports"
    
    var icon: String {
        switch self {
        case .electronics:
            return "iphone"
        case .clothing:
            return "tshirt"
        case .home:
            return "house"
        case .beauty:
            return "sparkles"
        case .books:
            return "book"
        case .sports:
            return "figure.run"
        }
    }
}

struct PurchaseCollection {
    let id: UUID = UUID()
    let title: String
    let products: [Product]
    let totalSavings: Double
    let month: String
}

// Sample product data with default SF Symbol representations
extension Product {
    static let sampleProducts: [Product] = [
        Product(
            name: "iPhone 15 Pro",
            originalPrice: 999.99,
            salePrice: 849.99,
            imageName: "iphone",
            category: .electronics,
            purchaseDate: Date().addingTimeInterval(-86400 * 2),
            rating: 4.8,
            brand: "Apple"
        ),
        Product(
            name: "Nike Air Max",
            originalPrice: 129.99,
            salePrice: 89.99,
            imageName: "figure.run",
            category: .sports,
            purchaseDate: Date().addingTimeInterval(-86400 * 5),
            rating: 4.6,
            brand: "Nike"
        ),
        Product(
            name: "MacBook Air M3",
            originalPrice: 1299.99,
            salePrice: 1099.99,
            imageName: "laptopcomputer",
            category: .electronics,
            purchaseDate: Date().addingTimeInterval(-86400 * 7),
            rating: 4.9,
            brand: "Apple"
        ),
        Product(
            name: "Levi's Jeans",
            originalPrice: 79.99,
            salePrice: 49.99,
            imageName: "tshirt",
            category: .clothing,
            purchaseDate: Date().addingTimeInterval(-86400 * 10),
            rating: 4.3,
            brand: "Levi's"
        ),
        Product(
            name: "Smart Home Hub",
            originalPrice: 199.99,
            salePrice: 149.99,
            imageName: "homekit",
            category: .home,
            purchaseDate: Date().addingTimeInterval(-86400 * 12),
            rating: 4.5,
            brand: "Amazon"
        ),
        Product(
            name: "Wireless Headphones",
            originalPrice: 299.99,
            salePrice: 199.99,
            imageName: "headphones",
            category: .electronics,
            purchaseDate: Date().addingTimeInterval(-86400 * 15),
            rating: 4.7,
            brand: "Sony"
        ),
        Product(
            name: "Coffee Maker",
            originalPrice: 159.99,
            salePrice: 99.99,
            imageName: "cup.and.saucer",
            category: .home,
            purchaseDate: Date().addingTimeInterval(-86400 * 18),
            rating: 4.4,
            brand: "Keurig"
        ),
        Product(
            name: "Skincare Set",
            originalPrice: 89.99,
            salePrice: 59.99,
            imageName: "sparkles",
            category: .beauty,
            purchaseDate: Date().addingTimeInterval(-86400 * 20),
            rating: 4.2,
            brand: "CeraVe"
        )
    ]
}

extension PurchaseCollection {
    static let sampleCollections: [PurchaseCollection] = [
        PurchaseCollection(
            title: "December Purchases",
            products: Array(Product.sampleProducts.prefix(3)),
            totalSavings: 450.00,
            month: "Dec"
        ),
        PurchaseCollection(
            title: "November Deals",
            products: Array(Product.sampleProducts.dropFirst(3).prefix(3)),
            totalSavings: 180.00,
            month: "Nov"
        ),
        PurchaseCollection(
            title: "October Finds",
            products: Array(Product.sampleProducts.dropFirst(6)),
            totalSavings: 120.00,
            month: "Oct"
        )
    ]
}
