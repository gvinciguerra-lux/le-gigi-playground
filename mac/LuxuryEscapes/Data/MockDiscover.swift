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
        DiscoverShelf(title: "Once-in-a-Lifetime Moments", stories: [
            story("BUCKET LIST", "Float over fairy chimneys at dawn", "cappadocia-balloon"),
            story("BUCKET LIST", "See the reef from above", "reef-heli"),
            story("EXPEDITION", "Sail Australia's last frontier", "kimberley-expedition"),
            story("TASTE OF TRAVEL", "Make pasta among the vines", "tuscany-cooking"),
            story("ADVENTURE", "Sleep under Saharan stars", "morocco-desert"),
        ]),
        DiscoverShelf(title: "Getting There in Style", stories: [
            story("FLY BETTER", "Lie flat all the way to Bali", "syd-dps-business"),
            story("FLY BETTER", "Stretch out to Tokyo", "mel-nrt-premium"),
            story("ON THE ROAD", "Let someone else take the coast road", "amalfi-chauffeur"),
            story("ON THE RAILS", "Switzerland through a window seat", "swiss-rail-pass"),
            story("SET SAIL", "Island-hop the Greek Isles", "med-yacht-cruise"),
        ]),
    ]

    private static func story(_ eyebrow: String, _ headline: String, _ offerID: String) -> DiscoverStory {
        guard let offer = MockOffers.all.first(where: { $0.id == offerID }) else {
            preconditionFailure("Unknown offer id \(offerID)")
        }
        return DiscoverStory(eyebrow: eyebrow, headline: headline, offer: offer)
    }
}
