//
//  SignUpRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//

import Foundation
import SwiftUI
 
protocol SignupRouterProtocol {
    func navigateToVerificationView() -> VerificationView
    func navigateToDashboardView() -> TabBarView
}
struct SignUpRouter: SignupRouterProtocol  {
    func navigateToVerificationView() -> VerificationView {
        return VerificationView(router: OTPRouter())
    }
    func navigateToDashboardView() -> TabBarView {
        var router = TabBarRouter()
        var dbPresenter = TabBarPresenter(router: router)
        return TabBarView(selectedTab: .home, dbPresenter: dbPresenter)
        
    }
    func navigateToSigninView() -> SigninView {
        let interactor = SigninInteractor()
        let router = SigninRouter()
        let presenter = SigninPresenter(interactor: interactor)
        return SigninView(router: router, presenter: presenter)
    }
    
}
