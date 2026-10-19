import SwiftUI

struct ShelfView: View {
    let shelf: DiscoverShelf

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(shelf.title)
                .font(.title2.bold())
                .padding(.horizontal, 24)

            ScrollView(.horizontal) {
                LazyHStack(alignment: .top, spacing: 20) {
                    ForEach(shelf.stories) { story in
                        StoryItem(story: story)
                            .containerRelativeFrame(.horizontal, count: 4, spacing: 20)
                    }
                }
                .scrollTargetLayout()
            }
            .contentMargins(.horizontal, 24, for: .scrollContent)
            .scrollTargetBehavior(.viewAligned)
            .scrollIndicators(.hidden)
        }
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
