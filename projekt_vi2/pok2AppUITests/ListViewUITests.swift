//
//  ListViewUITests.swift
//  pok2AppUITests
//
//  Created by Pavel Haluza on 29.01.2024.
//

import XCTest

final class ListViewUITests: XCTestCase {
    var app: XCUIApplication!

    var buttonNewCard: XCUIElement {
        app.buttons["ListView_BTN_new_card"]
    }
    var list: XCUIElement {
        app.collectionViews["ListView_LIST"]
    }
    
    var form: XCUIElement {
        app.collectionViews["DetailView_FORM"]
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
        let screenshot = XCUIScreen.main.screenshot()
        let attachment = XCTAttachment(image: screenshot.image)
        attachment.lifetime = .deleteOnSuccess
        add(attachment)
    }
    
    func testInitExistenceOfNonEmptyList() {
        print(app.debugDescription)
        XCTAssertTrue(list.waitForExistence(timeout: 10))
        print(app.debugDescription)
    }
    
    func testButtonNewCardExists(){
        print(app.debugDescription)
        XCTAssertTrue(buttonNewCard.waitForExistence(timeout: 10))
    }
    
    func testClickOnBtnAndNavigationToNewCardView(){
        buttonNewCard.waitForExistence(timeout: 10)
        buttonNewCard.tap()
        // navigation to another screen
        print(app.debugDescription)
        XCTAssertTrue(form.waitForExistence(timeout: 20))
    }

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
