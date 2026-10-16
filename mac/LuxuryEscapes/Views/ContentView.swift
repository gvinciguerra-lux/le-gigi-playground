import SwiftUI

struct ContentView: View {
    @State private var selection: SidebarItem? = .discover
    @State private var searchText = ""

    var body: some View {
        NavigationSplitView {
            SidebarView(selection: $selection)
        } detail: {
            NavigationStack {
                detail
            }
        }
        .searchable(text: $searchText, placement: .sidebar, prompt: "Search")
    }

    @ViewBuilder
    private var detail: some View {
        switch selection {
        case .discover:
            ContentUnavailableView("Discover", systemImage: "star", description: Text("Coming in stage 3"))
                .navigationTitle("Discover")
        case .category(let category):
            ContentUnavailableView(category.title, systemImage: category.systemImage, description: Text("Coming in stage 4"))
                .navigationTitle(category.title)
        case nil:
            ContentUnavailableView("Select an item", systemImage: "sidebar.left")
        }
    }
}

#Preview {
    ContentView()
}
