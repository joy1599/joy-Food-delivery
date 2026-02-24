//
//  SignUpPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//

//import Foundation
//import Combine
//protocol SignUpPresenterProtocol: ObservableObject {
//    
//}
//class SignUpPresenter : SignUpPresenterProtocol {
//    
//}

import Foundation
import Combine
import SwiftUI
import Security

//@Observable
class SignUpPresenter: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var phoneNumber: String = ""
    @Published var password: String = ""
    @Published var isToggleOn: Bool = false
    @Published var numberLimit = 10
    private let userDefaults = UserDefaults.standard
    private let passwordKey = "rememberedPassword"
    private let toggleKey = "isToggleOn"
    private let serviceName = "Self-Learning.Assignment1"
    private let accountName = "userPassword"
     @Published var errorMessage: String? = ""
    @Published var isPasswordVisible: Bool = false
    @Published var navigateToDashboard: Bool = false
    private let signupValidation: Validation
    private var cancellables = Set<AnyCancellable>()
    
    private let interactor: SignupInteractorProtocol
    let router: SignupRouterProtocol
  
    @Published var isErrorPresented: Bool = false
    @Published var isSignup : Bool = false
    @Published var isNavigateToSignin:Bool = false
    
      private let validationResultSubject = PassthroughSubject<(isValid: Bool, message: String?), Never>()
 
//    }
    init(signupValidation: Validation,interactor: SignupInteractorProtocol, router: SignupRouterProtocol,name: String?, password:String ,email: String) {
        self.signupValidation = signupValidation
        self.interactor = interactor
        self.router = router
        self.name = name!
        self.email = email
        self.password = password
        self.isToggleOn = UserDefaults.standard.bool(forKey: toggleKey)
    }
    
    func validateToggle(isOn: Bool) {
        if isOn {
                   savePasswordToKeychain(password)
               } else {
                   clearPasswordFromKeychain()
               }
        UserDefaults.standard.set(isOn, forKey: toggleKey)

        }

    private func savePasswordToKeychain(_ password: String) {
            guard !password.isEmpty else { return }
            let passwordData = Data(password.utf8)
            let query: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: serviceName,
                kSecAttrAccount as String: accountName,
                kSecValueData as String: passwordData
            ]
            SecItemDelete(query as CFDictionary) // Remove existing entry
            SecItemAdd(query as CFDictionary, nil)
        }
    
    private func clearPasswordFromKeychain() {
            let query: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: serviceName,
                kSecAttrAccount as String: accountName
            ]
            SecItemDelete(query as CFDictionary)
        }
   
    private func retrievePasswordFromKeychain() -> String? {
            let query: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: serviceName,
                kSecAttrAccount as String: accountName,
                kSecReturnData as String: true
            ]
            var item: CFTypeRef?
            if SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
               let data = item as? Data {
                return String(data: data, encoding: .utf8)
            }
            return nil
        }
    

    func signUp()  {
        print(password)
        
        if let error =  interactor.validation(with: email, with: password) {
            errorMessage = error
            isErrorPresented = true
            return
        }
        errorMessage = nil
        
        let userInfo = UserInfo(id: UUID(), email: email ?? "" ,name: name , password: password ?? "")
        print(userInfo)
        var user =  interactor.registerUser(with: userInfo)
        userDefaults.set(email, forKey: "loggedInEmail")
        userDefaults.set(true, forKey: "isSigned")
        navigateToDashboard = true
        
    }
    
    func navigateToHome() {
        isSignup = true
    }
}
