//
//  MyAppUITests.swift
//  MyAppUITests
//
//  Created by Julian Richter on 03.04.26.
//
// I am the UI test shell for the app.
// I need deterministic setup or UI tests will waste your life one flaky run at a time.

import XCTest

final class MyAppUITests: XCTestCase {

    override func setUpWithError() throws {
        // I stop on first failure so the report points at the real problem instead of the fallout.
        continueAfterFailure = false
    }

    override func tearDownWithError() throws {
        // I keep teardown empty until the tests do something that actually needs cleanup.
    }

    @MainActor
    func testExample() throws {
        // If the app does not launch cleanly, I have no business arguing about downstream UI behavior.
        let app = XCUIApplication()
        app.launch()
    }

    @MainActor
    func testLaunchPerformance() throws {
        // I measure launch time because it is one of the few metrics users notice immediately.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
