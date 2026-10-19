import Foundation

struct DiscoverStory: Identifiable, Hashable, Sendable {
    let eyebrow: String
    let headline: String
    let offer: Offer

    var id: String { offer.id }
}

struct DiscoverShelf: Identifiable, Hashable, Sendable {
    let title: String
    let stories: [DiscoverStory]

    var id: String { title }
}
