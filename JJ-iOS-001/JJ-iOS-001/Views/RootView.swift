import SwiftUI

struct RootView: View {
    @ObservedObject var viewModel: RootViewModel

    var body: some View {
        NavigationSplitView {
            List {
                Label("Inicio", systemImage: "house")
            }
            .navigationTitle(viewModel.title)
        } detail: {
            EmptyStateView(
                systemImage: "iphone.and.ipad",
                title: viewModel.title,
                message: "Proyecto base listo para comenzar el desarrollo."
            )
        }
    }
}

struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        RootView(viewModel: RootViewModel())
    }
}
