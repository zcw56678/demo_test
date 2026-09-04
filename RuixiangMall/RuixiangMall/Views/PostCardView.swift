import SwiftUI

struct PostCardView: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            header
            Text(post.title)
                .font(.headline)
                .foregroundStyle(.primary)
            Text(post.content)
                .font(.subheadline)
                .foregroundStyle(Color.primary.opacity(0.85))
                .lineLimit(4)
                .lineSpacing(3)
            postImage
            metaRow
            statsRow
            ProductRowView(product: post.product)
        }
        .padding(14)
        .background(Theme.cardBackground)
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 10) {
            AvatarView(user: post.author, size: 44)
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(post.author.name)
                        .font(.subheadline.bold())
                    LevelBadge(level: post.author.level)
                }
                Text(post.author.role)
                    .font(.caption)
                    .foregroundStyle(Theme.secondaryText)
            }
            Spacer()
            Image(systemName: "ellipsis")
                .foregroundStyle(Theme.secondaryText)
                .padding(.top, 4)
        }
    }

    private var postImage: some View {
        RemoteImage(url: post.imageURL)
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(.white.opacity(0.9))
            }
    }

    private var metaRow: some View {
        HStack(spacing: 8) {
            Text(post.timeAgo)
                .font(.caption)
                .foregroundStyle(Theme.secondaryText)
            TagView(icon: "number", text: post.topic, iconColor: Theme.primary)
            TagView(icon: "smallcircle.filled.circle", text: post.circle, iconColor: .primary)
            Spacer(minLength: 0)
        }
        .lineLimit(1)
    }

    private var statsRow: some View {
        HStack(spacing: 24) {
            Spacer()
            StatItem(icon: "eye", count: post.viewCount)
            StatItem(icon: "bubble.right", count: post.commentCount)
            StatItem(icon: "hand.thumbsup", count: post.likeCount)
        }
    }
}

struct AvatarView: View {
    let user: User
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(user.avatarColor.gradient)
            Image(systemName: user.avatarSymbol)
                .font(.system(size: size * 0.45))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
    }
}

struct LevelBadge: View {
    let level: Int

    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: "flame.fill")
                .font(.system(size: 9))
            Text("Lv.\(level)")
                .font(.system(size: 10, weight: .bold))
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 6)
        .padding(.vertical, 2)
        .background(Theme.primary)
        .clipShape(Capsule())
    }
}

struct TagView: View {
    let icon: String
    let text: String
    let iconColor: Color

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(iconColor)
            Text(text)
                .font(.caption)
                .foregroundStyle(.primary)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(Theme.tagBackground)
        .clipShape(RoundedRectangle(cornerRadius: 6))
    }
}

struct StatItem: View {
    let icon: String
    let count: Int

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
            Text("\(count)")
        }
        .font(.subheadline)
        .foregroundStyle(Theme.secondaryText)
    }
}

struct ProductRowView: View {
    let product: Product

    var body: some View {
        HStack(spacing: 10) {
            RemoteImage(url: product.imageURL)
                .frame(width: 44, height: 44)
                .clipShape(RoundedRectangle(cornerRadius: 6))
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.subheadline)
                    .lineLimit(1)
                HStack(spacing: 8) {
                    Text(product.recommendation)
                        .font(.caption)
                        .foregroundStyle(Theme.secondaryText)
                    Text("点击购买 >")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Theme.primary)
                        .clipShape(RoundedRectangle(cornerRadius: 3))
                }
            }
            Spacer()
            Text("¥\(Int(product.price))")
                .font(.subheadline.bold())
                .foregroundStyle(Theme.primary)
        }
        .padding(10)
        .background(Theme.background)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct RemoteImage: View {
    let url: URL?

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure:
                placeholder(icon: "photo")
            case .empty:
                placeholder(icon: nil)
            @unknown default:
                placeholder(icon: "photo")
            }
        }
    }

    private func placeholder(icon: String?) -> some View {
        ZStack {
            LinearGradient(
                colors: [Color(white: 0.9), Color(white: 0.82)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            if let icon {
                Image(systemName: icon)
                    .font(.largeTitle)
                    .foregroundStyle(.white)
            } else {
                ProgressView()
            }
        }
    }
}

#Preview {
    ScrollView {
        PostCardView(post: MockData.posts[0])
    }
    .background(Theme.background)
}
