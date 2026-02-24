//
//  OTPPresenterTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 20/02/26.
//

import XCTest
import Combine
@testable import Food_Delivery_Project

final class VerificationPresenterTests: XCTestCase {
    
    var presenter: VerificationPresenter!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        UserDefaults.standard.removeObject(forKey: "isVerified")
        presenter = VerificationPresenter()
        cancellables = []
    }
    
    override func tearDown() {
        presenter = nil
        cancellables = nil
        super.tearDown()
    }
    
    // MARK: - Initial State
    
    func testInitialState_ShouldBeInvalidAndNotVerified() {
        XCTAssertFalse(presenter.isOTPValid)
        XCTAssertFalse(presenter.isVerified)
        XCTAssertEqual(presenter.enteredOTP, ["", "", "", ""])
    }
    
    // MARK: - Invalid OTP
    
    func testEnteredOTP_WhenIncorrect_ShouldSetIsOTPValidFalse() {
        
        let expectation = XCTestExpectation(description: "OTP validation updates")
        
        presenter.$isOTPValid
            .dropFirst()
            .sink { value in
                XCTAssertFalse(value)
                expectation.fulfill()
            }
            .store(in: &cancellables)
        
        presenter.enteredOTP = ["1", "2", "3", "5"] // Wrong OTP
        
        wait(for: [expectation], timeout: 1)
    }
    
    // MARK: - Valid OTP (Combine validation)
    
    func testEnteredOTP_WhenCorrect_ShouldSetIsOTPValidTrue() {
        
        let expectation = XCTestExpectation(description: "OTP validation updates")
        
        presenter.$isOTPValid
            .dropFirst()
            .sink { value in
                XCTAssertTrue(value)
                expectation.fulfill()
            }
            .store(in: &cancellables)
        
        presenter.enteredOTP = ["1", "2", "3", "4"] // Correct OTP
        
        wait(for: [expectation], timeout: 1)
    }
    
    // MARK: - verifyOTP() Success
    
    func testVerifyOTP_WhenCorrect_ShouldSetVerifiedTrue() {
        
        presenter.enteredOTP = ["1", "2", "3", "4"]
        presenter.verifyOTP()
        
        XCTAssertTrue(presenter.isVerified)
        XCTAssertTrue(UserDefaults.standard.bool(forKey: "isVerified"))
    }
    
    // MARK: - verifyOTP() Failure
    
    func testVerifyOTP_WhenIncorrect_ShouldNotVerify() {
        
        presenter.enteredOTP = ["1", "1", "1", "1"]
        presenter.verifyOTP()
        
        XCTAssertFalse(presenter.isVerified)
        XCTAssertFalse(UserDefaults.standard.bool(forKey: "isVerified"))
    }
}

