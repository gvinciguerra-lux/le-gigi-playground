import SwiftUI

struct CategoryView: View {
    let category: OfferCategory

    var body: some View {
        List(MockOffers.offers(in: category)) { offer in
            LabeledContent {
                Text(offer.formattedPrice)
            } label: {
                Text(offer.title)
                Text(offer.location)
            }
        }
        .navigationTitle(category.title)
    }
}

#Preview {
    CategoryView(category: .hotels)
}
