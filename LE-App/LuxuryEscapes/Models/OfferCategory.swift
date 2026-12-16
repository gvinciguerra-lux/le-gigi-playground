import Foundation

enum OfferCategory: String, CaseIterable, Identifiable, Hashable {
    case hotels, flights, tours, experiences, cruises, transport

    var id: Self { self }

    var title: String {
        switch self {
        case .hotels: "Hotels"
        case .flights: "Flights"
        case .tours: "Tours"
        case .experiences: "Experiences"
        case .cruises: "Cruises"
        case .transport: "Transport"
        }
    }

    var systemImage: String {
        switch self {
        case .hotels: "bed.double"
        case .flights: "airplane.up.right"
        case .tours: "map"
        case .experiences: "ticket"
        case .cruises: "ferry"
        case .transport: "car"
        }
    }
}
