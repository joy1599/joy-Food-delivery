//
//  Untitled.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 19/02/26.
//
import Foundation
import Combine

class MockSignupRouter: SignupRouterProtocol {
    
    var didNavigateToVerification = false
    var didNavigateToDashboard = false
    
    func navigateToVerificationView() -> VerificationView {
        didNavigateToVerification = true
        return VerificationView(router: OTPRouter())
    }
    
    func navigateToDashboardView() -> TabBarView {
        didNavigateToDashboard = true
        let router = TabBarRouter()
        let presenter = TabBarPresenter(router: router)
        return TabBarView(selectedTab: .home, dbPresenter: presenter)
    }
}

