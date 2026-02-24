//
//  SettingsInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation

protocol SettingsInteracterProtocol {
    
    
}

struct SettingsInteracter : SettingsInteracterProtocol {
    
    private let userSession : SessionManagerProtocol
    
    init(userSession: SessionManagerProtocol = UserService.shared) {
        self.userSession = userSession
    }
    
    func removeLoginDetails() {
        userSession.removeLoginDetails()
    }
    
}
