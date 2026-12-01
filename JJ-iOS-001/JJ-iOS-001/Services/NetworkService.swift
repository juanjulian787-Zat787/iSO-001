import Foundation

protocol NetworkServiceProtocol {
    func performRequest(_ request: URLRequest) async throws -> (Data, URLResponse)
}

struct NetworkService: NetworkServiceProtocol {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func performRequest(_ request: URLRequest) async throws -> (Data, URLResponse) {
        try await session.data(for: request)
    }
}
