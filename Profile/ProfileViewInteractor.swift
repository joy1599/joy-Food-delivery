//
//  ProfileViewInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation

struct ProfileViewInterator {

    private var userService: SessionManagerProtocol
    init(userService: SessionManagerProtocol =  UserService.shared)  {
        self.userService = userService
    }
    func getUser()  {
     //   var user = UserModule.shared.getUser(byEmail: "Keerthi@gmail.com")
      //  print(user)
    }
    func logout() {
        userService.removeLoginDetails()
    }
    
//    func navigateToLaunch() -> ContentView {
//        userService.removeLoginDetails()
//        let router = ContentViewRouter()
//        return ContentView(presenter: ContentViewPresenter(router: ContentViewRouter()))
//        
//    }
    
}
