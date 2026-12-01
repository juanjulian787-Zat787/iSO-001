import SwiftUI

@main
struct JJ_iOS_001App: App {
    private let environment = AppEnvironment()

    var body: some Scene {
        WindowGroup {
            RootView(viewModel: environment.makeRootViewModel())
        }
    }
}
