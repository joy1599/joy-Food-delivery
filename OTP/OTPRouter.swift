//
//  Untitled.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//

protocol OTPRouterProtocol {
    func navigateToDashboardView() -> DashboardView
}

class  OTPRouter: OTPRouterProtocol {
    func navigateToDashboardView() -> DashboardView {
        return DashboardView()
    }
}

