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
    
    func testFormatter(){
        let today = Date.now
        let stringToday = "29.01.2024"
        
        XCTAssertEqual(stringToday, formatter.itemFormatter.string(from: today))
        
    }
}
