//
//  CardDetailsInteractorTests.swift
//  Assignment1Tests
//
//  Created by Kiran Sonne on 15/02/25.
//

import XCTest
@testable import Food_Delivery_Project

final class CardDetailsInteractorTests: XCTestCase {

    var interactor: CardDetailsInteractor!

    override func setUp() {
        super.setUp()
        interactor = CardDetailsInteractor()
    }

    override func tearDown() {
        interactor = nil
        super.tearDown()
    }

    func testValidateCardNumber() {
        XCTAssertTrue(interactor.validateCardNumber("1234567812345678"), "Valid card number should return true")
        XCTAssertFalse(interactor.validateCardNumber("12345678"), "Short card number should return false")
        XCTAssertFalse(interactor.validateCardNumber("12345678901234567"), "Long card number should return false")
        XCTAssertFalse(interactor.validateCardNumber("abcd567812345678"), "Non-numeric card number should return false")
    }

    func testValidateExpiryDate() {
        let pastDate = Calendar.current.date(byAdding: .year, value: -1, to: Date())!
        let futureDate = Calendar.current.date(byAdding: .year, value: 1, to: Date())!
        
        XCTAssertFalse(interactor.validateExpiryDate(pastDate), "Expired date should return false")
        XCTAssertTrue(interactor.validateExpiryDate(futureDate), "Future expiry date should return true")
    }
}

