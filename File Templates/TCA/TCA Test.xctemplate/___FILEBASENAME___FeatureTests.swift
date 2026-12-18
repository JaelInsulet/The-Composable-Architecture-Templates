//___FILEHEADER___
// TCA template created by Jael Ruvalcaba.

import ComposableArchitecture
import XCTest

@testable import ___VARIABLE_productModuleName:identifier___

@MainActor
final class ___FILEBASENAMEASIDENTIFIER___: XCTestCase {

    private var store: TestStoreOf<___VARIABLE_productName:identifier___Feature>!

    override func setUp() {
        super.setUp()
        store = TestStore(
            initialState: ___VARIABLE_productName:identifier___Feature.State()
        ) {
            ___VARIABLE_productName:identifier___Feature()
        }
    }

    override func tearDown() {
        store = nil
        super.tearDown()
    }

    func testIncrement() async {
        await store.send(.increment) {
            $0.count = 1
        }
    }
}
