import SwiftUI

struct ShelfView: View {
    let shelf: DiscoverShelf

    private let spacing: CGFloat = 20
    private let minimumItemWidth: CGFloat = 260

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Divider()
                .padding(.horizontal, 24)
            Text(shelf.title)
                .font(.title2.bold())
                .padding(.horizontal, 24)

            ScrollView(.horizontal) {
                LazyHStack(alignment: .top, spacing: spacing) {
                    ForEach(shelf.stories) { story in
                        StoryItem(story: story)
                            .containerRelativeFrame(.horizontal) { width, _ in
                                itemWidth(in: width)
                            }
                    }
                }
                .scrollTargetLayout()
            }
            .contentMargins(.horizontal, 24, for: .scrollContent)
            .scrollTargetBehavior(.viewAligned)
            .scrollIndicators(.hidden)
        }
    }

    /// Like the App Store shelves: fit as many whole columns as the width allows,
    /// then stretch them so the visible items exactly fill the row.
    private func itemWidth(in width: CGFloat) -> CGFloat {
        let columns = max(1, Int((width + spacing) / (minimumItemWidth + spacing)))
        return (width - spacing * CGFloat(columns - 1)) / CGFloat(columns)
    }
}

private struct StoryItem: View {
    let story: DiscoverStory

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Color.secondary.opacity(0.15)
                .aspectRatio(16 / 9, contentMode: .fit)
                .overlay {
                    AsyncImage(url: story.offer.imageURL) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                }
                .clipShape(.rect(cornerRadius: 12))
                .padding(.bottom, 8)

            Text(story.eyebrow)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            Text(story.headline)
                .font(.title3)
                .lineLimit(2)
            Text(story.offer.summary)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
    }
}

#Preview {
    ShelfView(shelf: MockDiscover.shelves[0])
}
