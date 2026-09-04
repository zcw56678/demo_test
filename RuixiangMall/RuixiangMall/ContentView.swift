import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            PostListView()
                .tabItem {
                    Label("帖子", systemImage: "doc.text.image")
                }

            ProductsView()
                .tabItem {
                    Label("商品", systemImage: "bag")
                }

            MessagesView()
                .tabItem {
                    Label("消息", systemImage: "message")
                }

            ProfileView()
                .tabItem {
                    Label("我的", systemImage: "person")
                }
        }
        .tint(Theme.primary)
    }
}

#Preview {
    ContentView()
}
