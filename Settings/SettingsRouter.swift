//
//  SettingsRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation

struct SettingsRouter {
    
    func navigateToLaunch() ->  ContentView {
        let router = ContentViewRouter()
        let presenter = ContentViewPresenter(router: router)
        return ContentView(presenter: presenter)
    }
    
}
