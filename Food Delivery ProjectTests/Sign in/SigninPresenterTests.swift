//
//  Food_Delivery_ProjectTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 06/02/26.
//

import XCTest
@testable import Food_Delivery_Project

final class SigninPresenterTests: XCTestCase {
    
    var presenter: SigninPresenter!
    var mockInteractor: MockSigninInteractor!
    
    override func setUp() {
        super.setUp()
        mockInteractor = MockSigninInteractor()
        presenter = SigninPresenter(interactor: mockInteractor)
        UserDefaults.standard.removeObject(forKey: "isSigned")
    }
    
    override func tearDown() {
        presenter = nil
        mockInteractor = nil
        super.tearDown()
    }
    
    // MARK: - Validation Failure
    
    func testSignIn_WhenValidationFails_ShouldSetErrorMessage() {
        
        mockInteractor.validationError = "Invalid Email"
        
        presenter.email = "wrong"
        presenter.password = "123"
        presenter.signIn()
        
        XCTAssertEqual(presenter.errorMessage, "Invalid Email")
        XCTAssertFalse(presenter.navigateToDashboard)
    }
    
    // MARK: - Authentication Failure
    
    func testSignIn_WhenUserNotFound_ShouldShowError() {
        
        mockInteractor.validationError = nil
        mockInteractor.authenticateResult = nil
        
        presenter.email = "test@mail.com"
        presenter.password = "123456"
        presenter.signIn()
        
        XCTAssertEqual(presenter.errorMessage, "No user found")
        XCTAssertFalse(presenter.navigateToDashboard)
    }
    
    // MARK: - Successful Login
    
    func testSignIn_WhenAuthenticationSucceeds_ShouldNavigate() {
        
        let mockUser = UserInfo(id: UUID(), email: "joy@mail.com", name: "Joy", password: "123456")
        
        mockInteractor.validationError = nil
        mockInteractor.authenticateResult = mockUser
        
        presenter.email = "joy@mail.com"
        presenter.password = "123456"
        presenter.signIn()
        
        XCTAssertNil(presenter.errorMessage)
        XCTAssertTrue(presenter.navigateToDashboard)
        XCTAssertEqual(presenter.userInfo?.email, "joy@mail.com")
        XCTAssertTrue(UserDefaults.standard.bool(forKey: "isSigned"))
    }
}

class MockSigninInteractor: SigninInteractorProtocol {
    
    var validationError: String?
    var authenticateResult: UserInfo?
    var didSaveLoginDetails = false
    var savedCredential: LoginCredential?
    
    func validation(with email: String?, with password: String?) -> String? {
        return validationError
    }
    
    func authenticateUser(with credential: LoginCredential) -> UserInfo? {
        return authenticateResult
    }
    
    func saveLoginDetails(with logindetails: LoginCredential) {
        didSaveLoginDetails = true
        savedCredential = logindetails
    }
}
