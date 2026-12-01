import XCTest
@testable import JJ_iOS_001

final class JJ_iOS_001Tests: XCTestCase {

    func testRootViewModelInitialState() {
        let viewModel = RootViewModel()
        XCTAssertEqual(viewModel.title, AppConstants.appName)
        XCTAssertTrue(viewModel.items.isEmpty)
    }

    func testAppConstantsAppNameIsNotEmpty() {
        XCTAssertFalse(AppConstants.appName.isEmpty)
    }
}
