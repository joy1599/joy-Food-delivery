//
//  CardDetailsPresenterTests.swift
//  Assignment1Tests
//
//  Created by Kiran Sonne on 15/02/25.
//

import XCTest
import SwiftUI
import SwiftData
@testable import Food_Delivery_Project

final class CardDetailsPresenterTests: XCTestCase {

    var presenter: CardDetailsPresenter!
    var mockInteractor: MockCardDetailsInteractor!
    @Environment(\.modelContext) var modelContext
    override func setUp() {
        super.setUp()
        mockInteractor = MockCardDetailsInteractor()
        presenter = CardDetailsPresenter(interactor: mockInteractor)
    }

    override func tearDown() {
        presenter = nil
        mockInteractor = nil
        super.tearDown()
    }

    func testCardNumberValidation() {
        presenter.cardNumberLengthValid(newValue: "1234567812345678")
        XCTAssertEqual(presenter.cardNumber, "1234567812345678", "Valid 16-digit number should be accepted")

        presenter.cardNumberLengthValid(newValue: "1234")
        XCTAssertEqual(presenter.cardNumber, "1234", "Short card number should be accepted as-is")

        presenter.cardNumberLengthValid(newValue: "12345678901234567890")
        XCTAssertEqual(presenter.cardNumber, "1234567890123456", "Card number should be limited to 16 digits")
    }

    func testCvvValidation() {
        presenter.cvvLengthValid(newValue: "13")
        XCTAssertEqual(presenter.cvv, "123", "Valid 3-digit CVV should be accepted")

        presenter.cvvLengthValid(newValue: "12")
        XCTAssertEqual(presenter.cvv, "12", "CVV less than 3 digits should be accepted as-is")

        presenter.cvvLengthValid(newValue: "1234")
        XCTAssertEqual(presenter.cvv, "123", "CVV should be limited to 3 digits")
    }

    func testUpdateCardLogo() {
        presenter.cardNumber = "4111111111111111"
        presenter.updateCardLogo()
        XCTAssertNotNil(presenter.cardLogo, "Visa card should set cardLogo")

        presenter.cardNumber = "5111111111111111"
        presenter.updateCardLogo()
        XCTAssertNotNil(presenter.cardLogo, "Mastercard should set cardLogo")

        presenter.cardNumber = "3111111111111111"
        presenter.updateCardLogo()
        XCTAssertNotNil(presenter.cardLogo, "American Express should set cardLogo")

        presenter.cardNumber = "6111111111111111"
        presenter.updateCardLogo()
        XCTAssertNil(presenter.cardLogo, "Unknown card number should not set a card logo")
    }

    func testExpiryDateValidation() {
        let pastDate = Calendar.current.date(byAdding: .year, value: -1, to: Date())!
        let futureDate = Calendar.current.date(byAdding: .year, value: 1, to: Date())!

        presenter.validateExpiryDate(futureDate)
        XCTAssertEqual(presenter.expiryDate, futureDate, "Valid future expiry date should be accepted")

        presenter.validateExpiryDate(pastDate)
        XCTAssertNotEqual(presenter.expiryDate, pastDate, "Expired date should not be accepted")
    }

     }

// MARK: - Mocks

class MockCardDetailsInteractor: CardDetailsInteractorProtocol {
    var expiryDate: Date?

    func validateCardNumber(_ number: String) -> Bool {
        return number.count == 16 && number.allSatisfy { $0.isNumber }
    }

    func validateExpiryDate(_ input: Date) -> Bool {
        return input > Date()
    }

    func saveCard(cardHolderName: String, cardNumber: String, expiryDate: Date, cvv: String, context: ModelContext, completion: @escaping (Bool, String?) -> Void) {
        if cardHolderName.isEmpty || cardNumber.count != 16 || cvv.count != 3 {
            completion(false, "Invalid data")
        } else {
            completion(true, nil)
        }
    }
}
 
