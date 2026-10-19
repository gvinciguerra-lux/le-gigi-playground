import SwiftUI

struct ShelfView: View {
    let shelf: DiscoverShelf

    private let spacing: CGFloat = 16
    private let minimumItemWidth: CGFloat = 280
    private let gutter: CGFloat = 30

    @State private var position = ScrollPosition(idType: DiscoverStory.ID.self)
    @State private var visibleIDs: [DiscoverStory.ID] = []
    @State private var rowWidth: CGFloat = 0
    @State private var isHovering = false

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
            .scrollPosition($position)
            .scrollTargetBehavior(.viewAligned)
            .scrollIndicators(.hidden)
            .onScrollTargetVisibilityChange(idType: DiscoverStory.ID.self, threshold: 0.9) { ids in
                visibleIDs = ids
            }
            .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { rowWidth = $0 }
            .overlay(alignment: .topLeading) {
                pageButton(.backward)
                    .offset(x: -gutter)
            }
            .overlay(alignment: .topTrailing) {
                pageButton(.forward)
                    .offset(x: gutter)
            }
        }
        .padding(.horizontal, gutter)
        .onHover { isHovering = $0 }
    }

    // MARK: - Paging chevrons (approved custom addition, matches the App Store's hover arrows)

    private enum PageDirection { case backward, forward }

    private var visibleIndices: ClosedRange<Int>? {
        let indices = shelf.stories.indices.filter { visibleIDs.contains(shelf.stories[$0].id) }
        guard let first = indices.first, let last = indices.last else { return nil }
        return first...last
    }

    private func canPage(_ direction: PageDirection) -> Bool {
        guard let visible = visibleIndices else { return false }
        return switch direction {
        case .backward: visible.lowerBound > 0
        case .forward: visible.upperBound < shelf.stories.count - 1
        }
    }

    private func page(_ direction: PageDirection) {
        guard let visible = visibleIndices else { return }
        let target = switch direction {
        case .backward: max(0, visible.lowerBound - visible.count)
        case .forward: min(shelf.stories.count - 1, visible.upperBound + 1)
        }
        withAnimation {
            position.scrollTo(id: shelf.stories[target].id, anchor: .leading)
        }
    }

    private func pageButton(_ direction: PageDirection) -> some View {
        Button {
            page(direction)
        } label: {
            Image(systemName: direction == .forward ? "chevron.right" : "chevron.left")
                .font(.system(size: 30, weight: .light))
                .frame(width: gutter, height: itemWidth(in: rowWidth) * 9 / 16)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .foregroundStyle(.tint)
        .accessibilityLabel(direction == .forward ? "Next" : "Previous")
        .opacity(isHovering && canPage(direction) ? 1 : 0)
        .animation(.default, value: isHovering)
        .allowsHitTesting(canPage(direction))
    }

    /// Matches the Mac App Store shelves: the column count steps 2 → 3 → 5 (never 4),
    /// moving up a step only when every item can stay at least `minimumItemWidth` wide.
    /// The visible items then stretch to fill the row exactly.
    private func itemWidth(in width: CGFloat) -> CGFloat {
        let columns: [CGFloat] = [5, 3]
        let count = columns.first { columnWidth(count: $0, in: width) >= minimumItemWidth } ?? 2
        return columnWidth(count: count, in: width)
    }

    private func columnWidth(count: CGFloat, in width: CGFloat) -> CGFloat {
        (width - spacing * (count - 1)) / count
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
