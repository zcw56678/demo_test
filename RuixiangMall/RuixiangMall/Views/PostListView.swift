import SwiftUI

struct PostListView: View {
    private let posts = MockData.posts

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 10) {
                    ForEach(posts) { post in
                        PostCardView(post: post)
                    }
                }
                .padding(.vertical, 10)
            }
            .background(Theme.background)
            .navigationTitle("帖子")
            .navigationBarTitleDisplayMode(.inline)
            .overlay(alignment: .bottomTrailing) {
                Button {
                } label: {
                    Image(systemName: "plus")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .frame(width: 56, height: 56)
                        .background(Theme.primary)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
                }
                .padding(20)
            }
        }
    }
}

#Preview {
    PostListView()
}
