import Foundation

enum MockOffers {
    static func offers(in category: OfferCategory) -> [Offer] {
        all.filter { $0.category == category }
    }

    static let all: [Offer] = [
        // Hotels
        Offer(id: "ubud-hanging-gardens", title: "Hanging Gardens of Bali", location: "Ubud, Bali", category: .hotels,
              summary: "Infinity pools suspended over the rainforest canopy.", price: 1_899, originalPrice: 3_250, nights: 5, rating: 4.8,
              inclusions: ["Daily breakfast", "Airport transfers", "60-minute spa treatment"]),
        Offer(id: "maldives-overwater", title: "Overwater Villa Escape", location: "North Malé Atoll, Maldives", category: .hotels,
              summary: "Private overwater villa with direct lagoon access.", price: 4_999, originalPrice: 8_400, nights: 5, rating: 4.9,
              inclusions: ["All-inclusive dining", "Seaplane transfers", "Sunset cruise"]),
        Offer(id: "kyoto-ryokan", title: "Traditional Ryokan Retreat", location: "Kyoto, Japan", category: .hotels,
              summary: "Tatami suites, private onsen and kaiseki dinners.", price: 2_490, originalPrice: 3_600, nights: 3, rating: 4.7,
              inclusions: ["Kaiseki dinner nightly", "Private onsen", "Tea ceremony"]),
        Offer(id: "amalfi-cliffside", title: "Cliffside Amalfi Hotel", location: "Positano, Italy", category: .hotels,
              summary: "Sea-view rooms carved into the Positano cliffs.", price: 3_199, originalPrice: 4_800, nights: 4, rating: 4.8,
              inclusions: ["Daily breakfast", "Boat day to Capri", "Welcome limoncello"]),
        Offer(id: "port-douglas-resort", title: "Reef & Rainforest Resort", location: "Port Douglas, Australia", category: .hotels,
              summary: "Lagoon pools between the Daintree and the reef.", price: 1_299, originalPrice: 2_100, nights: 4, rating: 4.6,
              inclusions: ["Daily breakfast", "Late checkout", "$100 dining credit"]),

        // Flights
        Offer(id: "syd-dps-business", title: "Sydney to Bali in Business", location: "Sydney → Denpasar", category: .flights,
              summary: "Lie-flat return business class.", price: 2_899, originalPrice: 4_200, nights: nil, rating: 4.5,
              inclusions: ["Return flights", "Lounge access", "2 × 32kg bags"]),
        Offer(id: "mel-nrt-premium", title: "Melbourne to Tokyo Premium Economy", location: "Melbourne → Tokyo", category: .flights,
              summary: "Extra legroom and priority boarding.", price: 1_749, originalPrice: 2_300, nights: nil, rating: 4.4,
              inclusions: ["Return flights", "Priority boarding", "Premium dining"]),
        Offer(id: "bne-mle-business", title: "Brisbane to the Maldives", location: "Brisbane → Malé", category: .flights,
              summary: "Business class via Singapore.", price: 4_150, originalPrice: 5_900, nights: nil, rating: 4.6,
              inclusions: ["Return flights", "Lounge access", "Chauffeur transfer"]),

        // Tours
        Offer(id: "japan-golden-route", title: "Japan's Golden Route", location: "Tokyo to Osaka, Japan", category: .tours,
              summary: "12 days through Tokyo, Hakone, Kyoto and Osaka.", price: 6_995, originalPrice: 8_500, nights: 11, rating: 4.9,
              inclusions: ["Bullet train pass", "Expert local guide", "Most meals"]),
        Offer(id: "italy-highlights", title: "Highlights of Italy", location: "Rome to Venice, Italy", category: .tours,
              summary: "Rome, Florence, Tuscany and Venice in style.", price: 5_490, originalPrice: 6_800, nights: 10, rating: 4.7,
              inclusions: ["Boutique hotels", "Wine tasting", "Skip-the-line entry"]),
        Offer(id: "morocco-desert", title: "Moroccan Desert Journey", location: "Marrakech, Morocco", category: .tours,
              summary: "Souks, the Atlas Mountains and a Sahara camp.", price: 3_890, originalPrice: 4_900, nights: 9, rating: 4.8,
              inclusions: ["Luxury desert camp", "Camel trek", "Private driver"]),

        // Experiences
        Offer(id: "cappadocia-balloon", title: "Sunrise Hot Air Balloon", location: "Cappadocia, Türkiye", category: .experiences,
              summary: "Float over fairy chimneys at dawn.", price: 399, originalPrice: 520, nights: nil, rating: 4.9,
              inclusions: ["1-hour flight", "Champagne toast", "Hotel pickup"]),
        Offer(id: "reef-heli", title: "Great Barrier Reef by Helicopter", location: "Cairns, Australia", category: .experiences,
              summary: "Scenic flight to a private reef pontoon.", price: 849, originalPrice: 1_100, nights: nil, rating: 4.8,
              inclusions: ["Scenic flight", "Snorkel gear", "Lunch"]),
        Offer(id: "tuscany-cooking", title: "Tuscan Cooking Class", location: "Chianti, Italy", category: .experiences,
              summary: "Hands-on pasta class at a vineyard estate.", price: 289, originalPrice: nil, nights: nil, rating: 4.7,
              inclusions: ["Market visit", "Long lunch with wine", "Recipe book"]),

        // Cruises
        Offer(id: "med-yacht-cruise", title: "Mediterranean Yacht Cruise", location: "Athens to Venice", category: .cruises,
              summary: "Small-ship cruise through the Greek Isles and Croatia.", price: 7_490, originalPrice: 10_200, nights: 10, rating: 4.8,
              inclusions: ["All meals & drinks", "Shore excursions", "Gratuities"]),
        Offer(id: "alaska-glacier", title: "Alaska Glacier Discovery", location: "Vancouver to Seward", category: .cruises,
              summary: "Inside Passage and Hubbard Glacier.", price: 4_290, originalPrice: 5_800, nights: 7, rating: 4.6,
              inclusions: ["Balcony stateroom", "Specialty dining", "Wi-Fi"]),
        Offer(id: "kimberley-expedition", title: "Kimberley Coast Expedition", location: "Broome to Darwin, Australia", category: .cruises,
              summary: "Waterfalls, gorges and ancient rock art.", price: 12_990, originalPrice: 15_500, nights: 10, rating: 4.9,
              inclusions: ["Helicopter flight", "Expedition guides", "All meals"]),

        // Transport
        Offer(id: "amalfi-chauffeur", title: "Amalfi Coast Private Chauffeur", location: "Naples, Italy", category: .transport,
              summary: "Full-day driver along the coast road.", price: 690, originalPrice: 850, nights: nil, rating: 4.7,
              inclusions: ["Mercedes vehicle", "English-speaking driver", "Flexible stops"]),
        Offer(id: "swiss-rail-pass", title: "Swiss Travel Pass First Class", location: "Switzerland", category: .transport,
              summary: "Unlimited first-class trains, boats and buses.", price: 980, originalPrice: nil, nights: nil, rating: 4.8,
              inclusions: ["8-day pass", "Scenic routes included", "Museum entry"]),
        Offer(id: "bali-transfers", title: "Bali Luxury Transfers", location: "Denpasar, Bali", category: .transport,
              summary: "Private airport and hotel transfers.", price: 149, originalPrice: 220, nights: nil, rating: 4.5,
              inclusions: ["Return transfers", "Meet & greet", "Cold towels & water"]),
    ]
}
