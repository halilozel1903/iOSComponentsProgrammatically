import XCTest

final class ComponentsTests: AppTestCase {
    func testSearch() throws {
        open(expecting: "UIKit Catalog")
        try screenshot("catalog")
        app.searchFields.firstMatch.tap()
        app.searchFields.firstMatch.typeText("dots")
        expect("UIPageControl")
        XCTAssertFalse(app.staticTexts["UIButton"].exists)
    }

    func testButtonAndLabel() throws {
        show("UIButton")
        tap("Tap for haptics")
        expect("Tapped 1 time")
        show("UILabel")
        expect("Labels pick up Light and Dark mode")
    }

    func testSwitchSliderAndStepper() throws {
        show("UISwitch")
        app.switches.firstMatch.tap()
        expect("Notifications are on")
        show("UISlider")
        XCTAssertGreaterThan(app.sliders.firstMatch.frame.width, 200)
        app.sliders.firstMatch.adjust(toNormalizedSliderPosition: 1)
        expect("100%")
        show("UIStepper")
        for _ in 1...4 { app.steppers.buttons["Increment"].firstMatch.tap() }
        expect("5 tickets")
    }

    func testSegmentsAndProgress() throws {
        show("UISegmentedControl")
        tap("Grid")
        expect("uniform tiles")
        show("UIProgressView")
        tap("Simulate upload")
        let done = NSPredicate(format: "value == '100 percent'")
        wait(for: [expectation(for: done, evaluatedWith: app.progressIndicators.firstMatch)], timeout: 15)
    }

    func testTexts() throws {
        show("UITextField")
        app.textFields.firstMatch.tap()
        app.textFields.firstMatch.typeText("name@")
        expect("Enter an address")
        app.textFields.firstMatch.typeText("example.com")
        expect("Looks good.")
        show("UITextView")
        app.textViews.firstMatch.tap()
        app.textViews.firstMatch.typeText("Buy milk")
        expect("8 of 120")
    }

    func testDatePicker() throws {
        show("UIDatePicker")
        expect("Today")
        try screenshot("date-picker")
    }

    func testPagesAndAlerts() throws {
        show("UIPageControl")
        expect("Morning")
        app.scrollViews.firstMatch.swipeLeft()
        expect("Noon")
        let page = NSPredicate(format: "value CONTAINS '2'")
        wait(for: [expectation(for: page, evaluatedWith: app.pageIndicators.firstMatch)], timeout: 5)
        try screenshot("page-control")
        show("UIAlertController")
        tap("Show alert")
        tap("Delete")
        expect("You chose Delete")
        tap("Show action sheet")
        tap("Delete")
        expect("You chose Delete")
    }

    func testSmallApps() throws {
        open("LabelProgrammatically", expecting: "Label")
        try screenshot("label")
        open("ButtonProgrammatically", expecting: "Button")
        try screenshot("button")
    }

    /// Opens the page of a component from a fresh list.
    private func show(_ component: String) {
        open(expecting: "UIKit Catalog")
        let row = app.staticTexts[component].firstMatch
        // The search field floats over the last rows and would take the tap.
        let end = app.searchFields.firstMatch.frame.minY - 60
        for _ in 1...4 where !row.isHittable || row.frame.maxY > end { app.swipeUp() }
        row.tap()
        XCTAssertTrue(app.navigationBars[component].waitForExistence(timeout: 10))
    }
}
