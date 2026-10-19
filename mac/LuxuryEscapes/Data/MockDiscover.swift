import Foundation

enum MockDiscover {
    static let shelves: [DiscoverShelf] = [
        DiscoverShelf(title: "Escapes We Can't Stop Thinking About", stories: [
            story("ESCAPES WE LOVE", "Sleep above the jungle", "ubud-hanging-gardens"),
            story("ESCAPES WE LOVE", "Wake up on the water", "maldives-overwater"),
            story("ULTRA LUX", "Slow down in old Kyoto", "kyoto-ryokan"),
            story("NEW DEAL", "Your balcony is the Mediterranean", "amalfi-cliffside"),
            story("ESCAPES WE LOVE", "Where the rainforest meets the reef", "port-douglas-resort"),
        ]),
    ]

    private static func story(_ eyebrow: String, _ headline: String, _ offerID: String) -> DiscoverStory {
        guard let offer = MockOffers.all.first(where: { $0.id == offerID }) else {
            preconditionFailure("Unknown offer id \(offerID)")
        }
        return DiscoverStory(eyebrow: eyebrow, headline: headline, offer: offer)
    }
}
