import Foundation

struct AppEnvironment {
    let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }

    func makeRootViewModel() -> RootViewModel {
        RootViewModel()
    }
}
