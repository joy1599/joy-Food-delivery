//
//  SigninInteractorTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 20/02/26.
//

import XCTest
@testable import Food_Delivery_Project

final class SigninInteractorTests: XCTestCase {
    
    var interactor: SigninInteractor!
    var mockSession: MockSessionManagerP!
    var validation: Validation!
    
    override func setUp() {
        super.setUp()
        mockSession = MockSessionManagerP()
        validation = Validation()
        interactor = SigninInteractor(validation: validation,
                                       userService: mockSession)
    }
    
    override func tearDown() {
        interactor = nil
        mockSession = nil
        super.tearDown()
    }
    
    // MARK: - Validation Tests
    
    func testValidation_WithInvalidEmail_ShouldReturnError() {
        let result = interactor.validation(with: "wrongemail",
                                           with: "123456")
        XCTAssertEqual(result, LoginError.invalidEmail.rawValue)
    }
    
    func testValidation_WithInvalidPassword_ShouldReturnError() {
        let result = interactor.validation(with: "test@mail.com",
                                           with: "12334201")
        XCTAssertEqual(result, LoginError.invalidPassword.rawValue)
    }
    
    func testValidation_WithValidInputs_ShouldReturnNil() {
        let result = interactor.validation(with: "test@mail.com",
                                           with: "123456")
        XCTAssertNil(result)
    }
    

}

class MockSessionManagerP: SessionManagerProtocol {
    
    var storedUsers: [UserInfo] = []
    var storedLoginCredential: LoginCredential?
    var didRegisterUser = false
    var didRemoveLoginDetails = false
    var didSaveLoginDetails = false
    
    // MARK: - UserServiceProtocol
    func registerUser(userInfo: [UserInfo]) {
        didRegisterUser = true
        storedUsers = userInfo
    }
    
    func getUser(byEmail email: String) -> UserInfo? {
        return storedUsers.first { $0.email == email }
    }
    
    func getAllusers() -> [UserInfo] {
        return storedUsers
    }
    
    // MARK: - LoginManagerProtocol
    func saveLoginDetails(loginDetails: LoginCredential) {
        didSaveLoginDetails = true
        storedLoginCredential = loginDetails
    }
    
    func removeLoginDetails() {
        didRemoveLoginDetails = true
        storedLoginCredential = nil
    }
}
