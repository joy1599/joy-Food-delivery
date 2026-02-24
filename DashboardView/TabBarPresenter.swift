//
//  Untitled.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//
import Foundation
import Combine

class TabBarPresenter: ObservableObject{
    
    let router: TabBarRouterProtocol
    
    init(router: TabBarRouter) {
        self.router = router
    }
}
