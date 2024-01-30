//
//  FormatterUnitTests.swift
//  pok2AppUnitTests
//
//  Created by Pavel Haluza on 29.01.2024.
//

import XCTest
@testable import pok2

final class FormatterUnitTests: XCTestCase {
    var formatter: MyFormatter!
    
    override func setUpWithError() throws {
        formatter = MyFormatter()
    }
    
    override func tearDownWithError() throws {
        formatter = nil
    }
    
    func testFormatterItem(){
        let today = Date.now
        let stringToday = "30.01.2024"
        
        XCTAssertEqual(stringToday, formatter.itemFormatter.string(from: today))
    }
    
    func testFormatterISIC(){
        let today = Date.now
        let stringToday = "30/01/2024"
        
        XCTAssertEqual(stringToday, formatter.isicFormatter.string(from: today))
    }
    
    func testFormatterPayCard(){
        let today = Date.now
        let stringToday = "01/24"
        
        XCTAssertEqual(stringToday, formatter.payCardFormatter.string(from: today))
    }
}
