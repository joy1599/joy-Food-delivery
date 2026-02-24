//
//  SettingsPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation
import Combine

protocol SettingsPresenterProtocol: ObservableObject {
    func removeUser()
}

class SettingsPresenter : SettingsPresenterProtocol {
    
    @Published private var interactor: SettingsInteracter
    
    init(interactor: SettingsInteracter) {
        self.interactor = interactor
    }
    
    func removeUser() {
        interactor.removeLoginDetails()
    }
    
}
