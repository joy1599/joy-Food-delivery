//
//  Untitled.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 19/02/26.
//

import Foundation
import Combine
class MockSignupInteractor: SignupInteractorProtocol {
    
    var didRegisterUser = false
    var validationError: String? = nil
    
    func validation(with email: String?, with password: String?) -> String? {
        return validationError
    }
    
    func registerUser(with user: UserInfo) -> UserInfo? {
        didRegisterUser = true
        return user
    }
    
    func getuserCount() -> Int { return 0 }
}

