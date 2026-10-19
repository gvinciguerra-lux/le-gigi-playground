import SwiftUI

struct ShelfView: View {
    let shelf: DiscoverShelf

    private let spacing: CGFloat = 16
    private let minimumItemWidth: CGFloat = 220

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Divider()
            Text(shelf.title)
                .font(.title.weight(.semibold))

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
            .scrollTargetBehavior(.viewAligned)
            .scrollIndicators(.hidden)
        }
        .padding(.horizontal, 30)
    }

    /// Matches the Mac App Store shelves: the column count steps 2 → 3 → 5 (never 4),
    /// moving up a step only when every item can stay at least `minimumItemWidth` wide.
    /// The visible items then stretch to fill the row exactly.
    private func itemWidth(in width: CGFloat) -> CGFloat {
        let columns = [5, 3].map(CGFloat.init).first { count in
            (width - spacing * (count - 1)) / count >= minimumItemWidth
        } ?? 2
        return (width - spacing * (columns - 1)) / columns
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
            // One Text so headline + summary share a 3-line budget, like the App Store:
            // a two-line headline leaves one line for the summary.
            Text("\(Text(story.headline).font(.title2))\n\(Text(story.offer.summary).font(.title3).foregroundStyle(.secondary))")
                .lineLimit(3)
        }
    }
}

#Preview {
    ShelfView(shelf: MockDiscover.shelves[0])
}
