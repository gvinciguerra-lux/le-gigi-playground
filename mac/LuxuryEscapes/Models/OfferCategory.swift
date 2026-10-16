import Foundation

enum OfferCategory: String, CaseIterable, Identifiable, Hashable {
    case hotels, tours, cruises, experiences, ultraLux

    var id: Self { self }

    var title: String {
        switch self {
        case .hotels: "Hotels"
        case .tours: "Tours"
        case .cruises: "Cruises"
        case .experiences: "Experiences"
        case .ultraLux: "Ultra Lux"
        }
    }

    var systemImage: String {
        switch self {
        case .hotels: "bed.double"
        case .tours: "map"
        case .cruises: "ferry"
        case .experiences: "sparkles"
        case .ultraLux: "crown"
        }
    }
}
