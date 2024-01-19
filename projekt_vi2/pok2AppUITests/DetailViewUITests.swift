//
//  DetailViewUITests.swift
//  pok2
//
//  Created by Lucie Pacáková on 29.12.2023.
//

import XCTest

class DetailViewUITests: XCTestCase {
    var app: XCUIApplication!
    
    // we can exclude textField and secureField to computed properties as this button
    // so we don't have to create them in every function
    var button: XCUIElement {
        app.buttons["nextCoffeeButton"]
    }
    var row: XCUIElement {
        app.buttons["personRow"]
    }
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }
    
    override func tearDownWithError() throws {
        takeScreenshotOfFailedTest()
        app = nil
    }
    
    func takeScreenshotOfFailedTest() {
        // this function is written twice -> perfect example for parentClass
        let screenshot = XCUIScreen.main.screenshot()
        let attachment = XCTAttachment(image: screenshot.image)
        attachment.lifetime = .deleteOnSuccess
        add(attachment)
    }
    
    func testInitClickableRow() {
//        let exists = NSPredicate(format: "exists == 1")
//
//        expectation(for: exists, evaluatedWith: row, handler: nil)
//        waitForExpectations(timeout: 10, handler: nil)
        
        XCTAssertTrue(row.waitForExistence(timeout: 5))
    }
    
    func testClickOnRowAndNavigateToDetailView(){
        row.tap()
        
        XCTAssert(button.exists)
    }
    
    func testClickOnRowAndThenClickOnNextCoffeeButtonAndIncCount(){
//        var exists = NSPredicate(format: "exists == 1")
//
//        expectation(for: exists, evaluatedWith: row, handler: nil)
//        waitForExpectations(timeout: 10, handler: nil)

        row.tap()
        // navigation to another screen
//        let exists = NSPredicate(format: "exists == 1")
//
//        expectation(for: exists, evaluatedWith: row, handler: nil)
//        waitForExpectations(timeout: 10, handler: nil)
//
        
        let label = app.staticTexts["label"]
        let labelBtn = app.buttons["labelButton"]
        print("Print \(labelBtn.description)")
        // z labelu nedostanu hodnotu, z btn ano
        print("Print 2: \(labelBtn.label)")
//        print("Print 3: \(label)")
        
        guard let beforeCount = Int(labelBtn.label) else { return }
        
        // clicked on button
        button.tap()
        // increments
        
        let afterCount = Int(labelBtn.label)
        
//        XCTAssertTrue(labelBtn.exists)
        XCTAssertEqual(beforeCount + 1, afterCount)
    }
    
//    func testEmail() {
//        let textField = app.textFields["signInTextField"]
//        let myEmail = "xxx.yyy@gmail.com"
//        textField.tap()
//        textField.typeText(myEmail)
//        let typedText = textField.value as? String ?? ""
//        XCTAssertEqual(typedText, myEmail)
//        XCTAssertEqual(button.isEnabled, true)
//    }
//
//    func testWrongEmail() {
//        let textField = app.textFields["signInTextField"]
//        let button = app.buttons["signInButton"]
//        let myEmail = "xxxRANDOM"
//        textField.tap()
//        textField.typeText(myEmail)
//        let typedText = textField.value as? String ?? ""
//        XCTAssertEqual(typedText, myEmail)
//        // check screenshot
//        // if you don't remember how, google will help you
//        XCTAssertEqual(button.isEnabled, true)
//    }
}
