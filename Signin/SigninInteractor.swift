import Foundation
import Combine

protocol SigninInteractorProtocol {
    func validation(with email: String?, with password: String?) -> String?
    func authenticateUser(with loginCredential:LoginCredential)  -> UserInfo?
    func saveLoginDetails(with logindetails: LoginCredential)
    
}

struct SigninInteractor: SigninInteractorProtocol {
    private let loginValidation: Validation
    private var userService: SessionManagerProtocol
    
    
    init(validation: Validation = .init(),userService: SessionManagerProtocol =  UserService.shared) {
        self.loginValidation = validation
        
        self.userService = userService
    }
    
    func validation(with email: String?, with password: String?) -> String? {
        if let email = email, !loginValidation.validateEmail(with: email) {
            let error: LoginError = .invalidEmail
            return error.rawValue
        }
        
        if let password = password, !loginValidation.isPasswordValid(password) {
            let error: LoginError = .invalidPassword
            return error.rawValue
        }
        return nil
        
    }
    
    func authenticateUser(with loginCredential:LoginCredential)  -> UserInfo? {
        
        var users = userService.getAllusers()
        
        print(users)
        
        if let user = users.first(where: { $0.email == loginCredential.username && $0.password == loginCredential.password }) {
            saveLoginDetails(with : loginCredential)
            return user // Return the matching user
        }
        return nil
    }
    
    
    func saveLoginDetails(with logindetails: LoginCredential) {
        userService.saveLoginDetails(loginDetails: logindetails)
    }
    
    
}


