
//
//  FoodDetailInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//


import Foundation
import Combine

protocol FoodDetailInteractorProtocol {
    func addOrUpdateCart( food: inout FoodList,cartBool: Bool)
    func decreaseProductQuantity(food: FoodList)
    func increaseProductQuantity(food: FoodList)
    func changePrice(_ price: Double) -> String
}

class FoodDetailInteractor : FoodDetailInteractorProtocol {
    
    private var userService: SessionManagerProtocol
    private var cartManager : (any CartManagerProtocol)?
    private let userDefaults = UserDefaults.standard
    var cancellables :Set<AnyCancellable> = []
    
    init( userService: SessionManagerProtocol =  UserService.shared, cartManager:  CartManagerProtocol = CartManager.shared) {
        self.userService = userService
        self.cartManager = cartManager
    }
    
    
    func getuserbyEmail() -> UUID {
        var userInfo = userService.getUser(byEmail: "Joy@gmail.com")
       
        return userInfo!.id
    }
    
    func addOrUpdateCart( food: inout FoodList, cartBool: Bool ) {
        if cartBool{
            if let quantity = food.quantity {
                if !(quantity >= 1)  {
                    food.quantity = 1
                    cartManager?.addOrUpdateCart(with: getuserbyEmail(), food: food)
                }
            }
        } else {
            if let quantity = food.quantity {
                food.quantity!  += 1
            } else  {
                food.quantity  = 1
            }
            cartManager?.addOrUpdateCart(with: getuserbyEmail(), food: food)
        }
        
       // cartManager?.addOrUpdateCart(with: getuserbyEmail(), food: food)
    }
    
    func fetchQty(food: FoodList )  -> String{
        print("food is \(food)")
        var items = fetchCarts()
        if let itemsData = items {
            
            if let index  = itemsData.firstIndex(where:  {$0.id == food.id} ){
                
                return String(itemsData[index].quantity!)
            }
        }
        
        return  "0"
        
    }
    
    
    func increaseProductQuantity(food: FoodList) {
        cartManager?.increaseProductQuantity(byId : food.id)
    }
    
    func decreaseProductQuantity(food: FoodList) {
        cartManager?.decreaseProductQuantity(byId: food.id)
    }
    
    func changePrice(_ price: Double) -> String {
        return String(format: "$%.2f", price)
    }
    
    func fetchCarts()  -> [FoodList]? {
        var cart = cartManager?.getCart()
        print(cart?.items.count)
        return cart?.items
        
    }
    
}

