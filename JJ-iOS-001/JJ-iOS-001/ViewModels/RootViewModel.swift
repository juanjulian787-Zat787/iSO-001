import Foundation

final class RootViewModel: ObservableObject {
    @Published private(set) var title: String = AppConstants.appName
    @Published private(set) var items: [String] = []
}
