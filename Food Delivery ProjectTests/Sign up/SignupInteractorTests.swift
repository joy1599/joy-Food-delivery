//
//  SignupInteractorTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 19/02/26.
//

import XCTest
@testable import Food_Delivery_Project

final class SignupInteractorTests: XCTestCase {
    
    var interactor: SignupInteractor!
    var mockSessionManager: MockSessionManager!
    var validation: Validation!
    
    // Shared test data
    var validUser: UserInfo!
    var invalidEmailUser: UserInfo!
    var validPassword: String!
    var invalidPassword: String!
    
    override func setUp() {
        super.setUp()
        
        // Initialize mock session manager and validation
        mockSessionManager = MockSessionManager()
        validation = Validation()
        
        // Initialize interactor
        interactor = SignupInteractor(
            loginValidation: validation,
            userService: mockSessionManager
        )
        
        // Common test data
        validUser = UserInfo(
            id: UUID(),
            email: "test@mail.com",
            name: "Joy",
            password: "Password@123"
        )
        
        invalidEmailUser = UserInfo(
            id: UUID(),
            email: "wrongemail@gmail.com",  // invalid
            name: "Joy",
            password: "Password@123"
        )
        
        validPassword = "Password@123"
        invalidPassword = "12334242"  // too short
    }
    
    override func tearDown() {
        interactor = nil
        mockSessionManager = nil
        validation = nil
        validUser = nil
        invalidEmailUser = nil
        super.tearDown()
    }
    
    // MARK: - Email Validation Tests
    func testValidation_WhenEmailIsInvalid_ShouldReturnInvalidEmailError() {
        let error = interactor.validation(with: invalidEmailUser.email, with: validPassword)
        XCTAssertEqual(error, LoginError.invalidEmail.rawValue)
    }
    
    func testValidation_WhenPasswordIsInvalid_ShouldReturnInvalidPasswordError() {
        let error = interactor.validation(with: validUser.email, with: invalidPassword)
        XCTAssertEqual(error, LoginError.invalidPassword.rawValue)
    }
    
    func testValidation_WhenEmailAndPasswordAreValid_ShouldReturnNil() {
        let error = interactor.validation(with: validUser.email, with: validPassword)
        XCTAssertNil(error)
    }
    
    // MARK: - User Registration Tests
    func testRegisterUser_ShouldStoreUserAndReturnUser() {
        let returnedUser = interactor.registerUser(with: validUser)
        
        XCTAssertNotNil(returnedUser)
        XCTAssertTrue(mockSessionManager.didRegisterUser)
        XCTAssertEqual(mockSessionManager.storedUsers.first?.email, validUser.email)
    }
   
}

// MARK: - Mock Session Manager
class MockSessionManager: SessionManagerProtocol {
    var mockUser: UserInfo?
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




