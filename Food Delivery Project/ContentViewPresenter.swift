//
//  ContentViewPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//

import Foundation
import Combine

protocol ContentViewPresenterProtocol: ObservableObject {
    func signIn()
    
}
class ContentViewPresenter : ContentViewPresenterProtocol {
   // var objectWillChange: ObservableObjectPublisher
    
    
    
//    private let interactor: ContentViewInteractor
//    var router: ContentViewRouter
    
    
    let router: ContentViewRouterProtocol
    
    init(router: ContentViewRouterProtocol) {
        self.router = router
    }
    func signIn() {
        router.navigateToSignUpView()
    }
}

