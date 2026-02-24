import Foundation
import Combine

class SigninPresenter: ObservableObject {
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var user: UserInfo?
    @Published var navigateToDashboard: Bool = false
    @Published var isPasswordVisible: Bool = false
    var userInfo : UserInfo?
    var userDefaults = UserDefaults.standard
    
    private let interactor: SigninInteractorProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(interactor: SigninInteractorProtocol = SigninInteractor()) {
        self.interactor = interactor
    }
    
    func signIn() {
        if let error =  interactor.validation(with: email, with: password) {
            errorMessage = error
            navigateToDashboard = false
            return
        }
        errorMessage = nil
        
        let credential = LoginCredential(username: email, password: password)
        
        let userInfo = interactor.authenticateUser (with: credential)
        if userInfo == nil {
            errorMessage = "No user found"
            navigateToDashboard = false
            
        }
        if let user = userInfo  {
            self.userInfo = user
            print("sucess")
            
            navigateToDashboard = true
            userDefaults.set(true, forKey: "isSigned")
        }
    }
    
}
