import Foundation
import SwiftUI

struct User: Identifiable, Hashable {
    let id: UUID
    let name: String
    let avatarSymbol: String
    let avatarColor: Color
    let level: Int
    let role: String

    init(name: String, avatarSymbol: String, avatarColor: Color, level: Int, role: String = "普通用户") {
        self.id = UUID()
        self.name = name
        self.avatarSymbol = avatarSymbol
        self.avatarColor = avatarColor
        self.level = level
        self.role = role
    }
}

struct Product: Identifiable, Hashable {
    let id: UUID
    let name: String
    let recommendation: String
    let imageURL: URL?
    let price: Double

    init(name: String, recommendation: String, imageURL: String, price: Double) {
        self.id = UUID()
        self.name = name
        self.recommendation = recommendation
        self.imageURL = URL(string: imageURL)
        self.price = price
    }
}

struct Post: Identifiable, Hashable {
    let id: UUID
    let author: User
    let title: String
    let content: String
    let imageURL: URL?
    let timeAgo: String
    let topic: String
    let circle: String
    let viewCount: Int
    let commentCount: Int
    let likeCount: Int
    let product: Product

    init(
        author: User,
        title: String,
        content: String,
        imageURL: String,
        timeAgo: String,
        topic: String,
        circle: String = "瑞享生活",
        viewCount: Int,
        commentCount: Int,
        likeCount: Int,
        product: Product
    ) {
        self.id = UUID()
        self.author = author
        self.title = title
        self.content = content
        self.imageURL = URL(string: imageURL)
        self.timeAgo = timeAgo
        self.topic = topic
        self.circle = circle
        self.viewCount = viewCount
        self.commentCount = commentCount
        self.likeCount = likeCount
        self.product = product
    }
}
