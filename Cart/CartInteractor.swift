//
//  CartInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//


import Foundation
import Combine

protocol CartInteractorProtocol {
    func fetchCarts()  -> Cart?
    func changePrice(_ price: Double) -> String
    func decreaseProductQuantity(byId id: String)  -> Cart?
    func increaseProductQuantity(byId id: String)  -> Cart?
}

struct CartInteractor : CartInteractorProtocol {
    
   // private var service: ProductServiceProtocol
    private var cartManager : CartManagerProtocol
    private var userService: SessionManagerProtocol
    
    var cancellables :Set<AnyCancellable> = []
//    
    init( userService: SessionManagerProtocol =  UserService.shared, cartManager:  CartManagerProtocol = CartManager.shared) {
        self.userService = userService
        self.cartManager = cartManager
    }
    
//    func getuserbyEmail() -> String {
//        var userInfo = userService.getUser(byEmail: "Keerthi@gmail.com")
//        return userInfo?.id.uuidString ?? ""
//    }
    func getuserbyEmail() -> String {
        var userInfo = userService.getUser(byEmail: "Joy@gmail.com")
        return userInfo?.id.uuidString ?? ""
    }
    
    func changePrice(_ price: Double) -> String {
        return String(format: "$%.2f", price)
    }
    
    func fetchCarts()  -> Cart? {
        print(cartManager.getCart())
        return  cartManager.getCart()
    }
    
    func increaseProductQuantity(byId id: String)  -> Cart?  {
        cartManager.increaseProductQuantity(byId: id)
            return  fetchCarts()
    }
    
    func decreaseProductQuantity(byId id: String)  -> Cart?  {
        cartManager.decreaseProductQuantity(byId: id)
        return fetchCarts()
    }
}


