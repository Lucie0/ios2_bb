//
//  SignOutStoreTests.swift
//  SignMeAppTests
//
//  Created by Lucie Pacáková on 24.10.2023.
//

import XCTest
@testable import SignMeApp
import Combine

final class SignOutStoreTests: XCTestCase {
    var container: DIContainer!
    var signOutStore: SignOutStore!
    var cancellable: Set<AnyCancellable>!
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        container = DIContainer()
        signOutStore = container.signOutStore
        cancellable = Set<AnyCancellable>()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        container = nil
        signOutStore = nil
        cancellable = nil
    }
    
    func testInit() {
        XCTAssertNil(signOutStore.user)
    }
    
    func testDownloadingUser() {
        // pro testovani asycn fci
        let expectation = expectation(description: "userPublisher")
        var result: User?
        
        signOutStore.userPublisher().sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                XCTFail(error.localizedDescription)
            }
            expectation.fulfill()
        } receiveValue: { user in
            result = user
        }.store(in: &cancellable)
        // cekani na data max 10 s
        waitForExpectations(timeout: 10)
        XCTAssertNotNil(result)
    }


}
