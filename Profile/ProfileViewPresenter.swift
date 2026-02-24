//
//  ProfileViewPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation
import Combine

protocol ProfileViewPresenterProtocol: ObservableObject {
   // var user:  UserInfo {get  set}
   
}

class ProfileViewPresenter : ProfileViewPresenterProtocol {
    private let interactor:ProfileViewInterator
   // private let router: ProfileViewRouter
    @Published var navigateToLaunch : Bool = false
    
    init(interactor: ProfileViewInterator){
        self.interactor = interactor
    }
    
    func logout(){
        interactor.logout()
        navigateToLaunch = true
    }
    
//    func navigateLaunch() {
//       return router.navigateToLaunch()
//    
//    }
        
}
