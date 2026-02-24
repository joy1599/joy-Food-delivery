//
//  SignUpInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//


import Foundation

protocol SignupInteractorProtocol {
    func validation(with email: String?, with password: String?) -> String?
    func registerUser(with user : UserInfo) -> UserInfo?
    func getuserCount() -> Int
   //func logout()
}

struct SignupInteractor : SignupInteractorProtocol {
    
    private var loginValidation =  Validation()
   
    private var userService: SessionManagerProtocol
    
    init(loginValidation: Validation  = .init() , userService: SessionManagerProtocol =  UserService.shared)  {
        self.userService = userService
        self.loginValidation = loginValidation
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
    
//    func logout() {
//        userService.removeLoginDetails()
//    }

    func getuserCount() -> Int{
        var allusers = userService.getAllusers()
        return allusers.count
    }
    
    func registerUser (with user : UserInfo) -> UserInfo? {
        UserData.userArr.append(user)
        userService.registerUser(userInfo: UserData.userArr)
        print(UserData.userArr)
        return user
    }
}

