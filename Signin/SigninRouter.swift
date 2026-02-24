//
//  SigninRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 17/02/26.
//

import Foundation
protocol SigninRouterProtocol {
    
    func navigateToDashboardView() -> TabBarView
    func navigateToSignUpView() ->  SignUpView
    
}
struct SigninRouter : SigninRouterProtocol {
    
    
    
    func navigateToDashboardView() -> TabBarView {
        var router = TabBarRouter()
        var dbPresenter = TabBarPresenter(router: router)
        return TabBarView(selectedTab: .home, dbPresenter: dbPresenter)
    }
    
    func navigateToSignUpView() ->  SignUpView {
        let interactor =  SignupInteractor()
        let router = SignUpRouter()
        //        let presenter = SignUpPresenter(signupValidation: Validation(),interactor: SignupInteractorProtocol(), router: SignupRouterProtocol(),name: String?, password:String ,email: String))
        let presenter = SignUpPresenter(signupValidation: Validation(),interactor: interactor,router:router , name: "", password: "", email: "")
        return SignUpView(router: router,presenter: presenter)
    }
}

