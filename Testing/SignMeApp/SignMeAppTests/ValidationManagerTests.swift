//
//  ValidationManagerTests.swift
//  SignMeAppTests
//
//  Created by Lucie Pacáková on 24.10.2023.
//

import XCTest
// potreba importovat app
@testable import SignMeApp

final class ValidationManagerTests: XCTestCase {
    // pri DI
    var container: DIContainer!
    var validationManager: ValidationManaging!
    
    
    
    override func setUpWithError() throws {
     // Put setup code here. This method is called BEFORE the invocation of each test method in the class.
        // vytvoreni promennych pred kazdym testem
        container = DIContainer()
        validationManager = container.validationManager
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called AFTER the invocation of each test method in the class.
        // zahozeni promennych po testu
        container = nil
        validationManager = nil
    }
    
    func testCorrectEmail() {
        let email = "x5@m.cz"
        let result = validationManager.validateEmail(input: email)
        
        XCTAssertEqual(result, true)
    }
    
    func testWrongEmail() {
        let email = "string"
        let result = validationManager.validateEmail(input: email)
        
        XCTAssertEqual(result, false)
    }
    
    func testWrongEmail2() {
        let email = "@m.cz"
        let result = validationManager.validateEmail(input: email)
        
        XCTAssertEqual(result, false)
    }
    func testWrongEmail3() {
        let email = "_@g.co"
        let result = validationManager.validateEmail(input: email)
        
        XCTAssertEqual(result, false)
    }
    
    func testCorrectRange() throws {
        let minimum = 1
        let maximum = 20
        let number = try validationManager.randomNumberInRange(from: minimum, to: maximum)
        
        let range = minimum...maximum
        XCTAssertEqual(range.contains(number), true)
    }
    
    func testCorrectRangeMinusMin() throws {
        let minimum = -2
        let maximum = 20
        let number = try validationManager.randomNumberInRange(from: minimum, to: maximum)
        
        let range = minimum...maximum
        XCTAssertEqual(range.contains(number), true)
    }
    
    func testWrongRangeMinMoreThanMax() throws {
        let minimum = 20
        let maximum = 1
        
        do {
            let number = try validationManager.randomNumberInRange(from: minimum, to: maximum)
            let range = minimum...maximum
            XCTAssertEqual(range.contains(number), true)
        } catch let error {
            if let validationError = error as? ValidationError {
                // uspesne pretypovani
                // testovani, jestli to vyhodilo spravnou chybu
                XCTAssertEqual(validationError, ValidationError.wrongRange)
            } else {
                XCTFail()
            }
        }
    }
    
    

}
