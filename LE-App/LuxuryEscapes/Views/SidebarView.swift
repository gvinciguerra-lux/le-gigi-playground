import SwiftUI

struct SidebarView: View {
    @Binding var selection: SidebarItem?

    var body: some View {
        List(selection: $selection) {
            Label("Discover", systemImage: "star")
                .tag(SidebarItem.discover)

            Section("Categories") {
                ForEach(OfferCategory.allCases) { category in
                    Label(category.title, systemImage: category.systemImage)
                        .tag(SidebarItem.category(category))
                }
            }
        }
        .navigationSplitViewColumnWidth(min: 200, ideal: 220)
    }
}
