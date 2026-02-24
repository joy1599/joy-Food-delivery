//
//  ContentViewRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//

import Foundation

//struct ContentViewRouter  {
//    
//    func navigateToSignUp() ->  SignUpView {
//        let signupRouter = SignUpRouter()
//        let interactor = SignUpInteractor()
//        let presenter = SignUpPresenter()
//        return SignUpView()
//    }
//    
//}
protocol ContentViewRouterProtocol {
    func navigateToSignUpView() ->  SignUpView
    func navigateToSigninView() -> SigninView
}

struct ContentViewRouter : ContentViewRouterProtocol{
    
    
    private let signUpRouter: SignUpRouter
    
    init(signUpRouter: SignUpRouter = SignUpRouter()) {
        self.signUpRouter = signUpRouter
    }
    
    func navigateToSignUpView() ->  SignUpView {
        let interactor =  SignupInteractor()
        let router = SignUpRouter()
//        let presenter = SignUpPresenter(signupValidation: Validation(),interactor: SignupInteractorProtocol(), router: SignupRouterProtocol(),name: String?, password:String ,email: String))
        let presenter = SignUpPresenter(signupValidation: Validation(),interactor: interactor,router:router , name: "", password: "", email: "")
        return SignUpView(router: router,presenter: presenter)
    }
    func navigateToSigninView() -> SigninView {
        let interactor = SigninInteractor()
        let router = SigninRouter()
        let presenter = SigninPresenter(interactor: interactor)
        return SigninView(router: router, presenter: presenter)
    }
    
}
