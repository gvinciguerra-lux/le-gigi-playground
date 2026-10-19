import SwiftUI

struct DiscoverView: View {
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 40) {
                ForEach(MockDiscover.shelves) { shelf in
                    ShelfView(shelf: shelf)
                }
            }
            .padding(.vertical, 24)
        }
        .navigationTitle("Discover")
    }
}

#Preview {
    DiscoverView()
}
