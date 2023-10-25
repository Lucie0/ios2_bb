//
//  SignInStoreTests.swift
//  SignMeAppTests
//
//  Created by Lucie Pacáková on 24.10.2023.
//

import XCTest
@testable import SignMeApp

final class SignInStoreTests: XCTestCase {
    var container: DIContainer!
    var signInStore: SignInStore!
    
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        container = DIContainer()
        signInStore = container.signInStore
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        container = nil
        signInStore = nil
    }

    func testInit() {
        XCTAssertEqual(signInStore.emailText, "")
        XCTAssertEqual(signInStore.passwordText, "")
        XCTAssertEqual(signInStore.buttonDisabled, true)
    }
    
    func testDisabledButton(){
        signInStore.emailText = "a"
        XCTAssertEqual(signInStore.buttonDisabled, true)
    }
    
    func testEnabledButton(){
        signInStore.emailText = "ag@gm.cz"
        XCTAssertEqual(signInStore.buttonDisabled, false)
    }
    
    func testCorrectEmail() {
        let email = "ag@gm.cz"
        signInStore.emailText = email
        XCTAssertEqual(signInStore.emailText, email)
        XCTAssertEqual(signInStore.buttonDisabled, false)
    }
    
    
    

}
