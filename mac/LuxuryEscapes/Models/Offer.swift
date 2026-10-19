import Foundation

struct Offer: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let location: String
    let category: OfferCategory
    let summary: String
    let price: Int
    let originalPrice: Int?
    let nights: Int?
    let rating: Double
    let inclusions: [String]

    var imageURL: URL {
        URL(string: "https://picsum.photos/seed/\(id)/800/500")!
    }

    var formattedPrice: String {
        price.formatted(.currency(code: "AUD").precision(.fractionLength(0)))
    }
}
