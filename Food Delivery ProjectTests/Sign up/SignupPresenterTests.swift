import XCTest
@testable import Food_Delivery_Project

final class SignUpPresenterTests: XCTestCase {
    
    var presenter: SignUpPresenter!
    var mockInteractor: MockSignupInteractor!
    var mockRouter: MockSignupRouter!
    var validation: Validation!
    
    override func setUp() {
        super.setUp()
        
        mockInteractor = MockSignupInteractor()
        mockRouter = MockSignupRouter()
        validation = Validation()
        
        presenter = SignUpPresenter(
            signupValidation: validation,
            interactor: mockInteractor,
            router: mockRouter,
            name: "Joy",
            password: "123456",
            email: "joytest"
        )
    }
    
    override func tearDown() {
        presenter = nil
        mockInteractor = nil
        mockRouter = nil
        super.tearDown()
    }
    
    func testSignUp_WhenValidationFails_ShouldSetError() {
        
        mockInteractor.validationError = "Invalid Email"
        
        presenter.signUp()
        
        XCTAssertEqual(presenter.errorMessage, "Invalid Email")
        XCTAssertTrue(presenter.isErrorPresented)
        XCTAssertFalse(presenter.navigateToDashboard)
    }

    func testSignUp_WhenValidationSucceeds_ShouldNavigate() {
        
        mockInteractor.validationError = nil
        
        presenter.signUp()
        
        XCTAssertNil(presenter.errorMessage)
        XCTAssertTrue(mockInteractor.didRegisterUser)
        XCTAssertTrue(presenter.navigateToDashboard)
        XCTAssertTrue(UserDefaults.standard.bool(forKey: "isSigned"))
    }
    
    func testValidateToggle_WhenOn_ShouldSetUserDefaultsTrue() {
        
        presenter.validateToggle(isOn: true)
        
        XCTAssertTrue(UserDefaults.standard.bool(forKey: "isToggleOn"))
    }

    func testValidateToggle_WhenOff_ShouldSetUserDefaultsFalse() {
        
        presenter.validateToggle(isOn: false)
        
        XCTAssertFalse(UserDefaults.standard.bool(forKey: "isToggleOn"))
    }

    func testNavigateToHome_ShouldSetSignupFlag() {
        
        presenter.navigateToHome()
        
        XCTAssertTrue(presenter.isSignup)
    }

}
