//
//  ProfileViewRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 18/02/26.
//

import Foundation

import SwiftUI

 class ProfileViewRouter {
     
     private var userService: SessionManagerProtocol
     init(userService: SessionManagerProtocol =  UserService.shared)  {
         self.userService = userService
     }
     func navigateToLaunch() -> ContentView {
         userService.removeLoginDetails()
         let router = ContentViewRouter()
         return ContentView(presenter: ContentViewPresenter(router: ContentViewRouter()))
         
     }

}
