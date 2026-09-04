import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 56))
                .foregroundStyle(Theme.primary.opacity(0.7))
            Text(title)
                .font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(Theme.secondaryText)
                .multilineTextAlignment(.center)
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.background)
    }
}

struct ProductsView: View {
    var body: some View {
        NavigationStack {
            EmptyStateView(
                icon: "bag",
                title: "暂无商品",
                message: "商品列表功能开发中，敬请期待"
            )
            .navigationTitle("商品")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct MessagesView: View {
    var body: some View {
        NavigationStack {
            EmptyStateView(
                icon: "message",
                title: "暂无消息",
                message: "您还没有收到任何消息"
            )
            .navigationTitle("消息")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            EmptyStateView(
                icon: "person.crop.circle",
                title: "我的",
                message: "登录后查看个人信息"
            )
            .navigationTitle("我的")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview("商品") {
    ProductsView()
}

#Preview("消息") {
    MessagesView()
}

#Preview("我的") {
    ProfileView()
}
