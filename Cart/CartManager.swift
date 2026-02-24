//
//  CartManager.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//



import Foundation

protocol CartManagerProtocol  {
     func setCart(_ cart: Cart)
     func getCart() -> Cart?
     func addOrUpdateCart(with userId: UUID, food: FoodList)
    
     func increaseProductQuantity(byId id: String)
     func decreaseProductQuantity(byId id: String)
}

final class CartManager: CartManagerProtocol {
    
    static let shared = CartManager()
    private init() {}
    
    
    func setCart(_ cart: Cart) {
        CartData.cart = cart
    }
    
    func getCart() -> Cart? {
        if let cart = CartData.cart {
            print("cart count: \(cart.items.count)")
            return cart
        }
        //  print(cart.items.count)
        return  Cart(userId: UUID(), items: [])
        
    }
    
    func addOrUpdateCart(with userId: UUID, food: FoodList) {
        
        if let existingCart = CartData.cart, existingCart.userId == userId {
            var updatedCart = existingCart
            updatedCart.addProduct(food)
            CartData.cart = updatedCart
            //print(cartData)
        } else {
            CartData.cart = Cart(userId: userId, items: [food])
            // print(cartData)
        }
    }
    
    // func increaseProductQuantity(byId id: String) {
    //           guard var cart = CartData.cart else { return  }
    //           if let index = cart.items.firstIndex(where: { $0.id == id }) {
    //               print(cart.items[index].quantity)
    //               if let quantity =  cart.items[index].quantity {
    //                   cart.items[index].quantity! += 1
    //                   print(cart.items[index].quantity)
    //               }
    //               cart.updateTotalPrice()
    //               CartData.cart = cart
    //               //return cart
    //            }
    func increaseProductQuantity(byId id: String) {
        
        guard var cart = CartData.cart,
              let index = cart.items.firstIndex(where: { $0.id == id })
        else { return }
        
        let currentQty = cart.items[index].quantity ?? 0
        cart.items[index].quantity = currentQty + 1
        
        cart.updateTotalPrice()
        CartData.cart = cart
    }
    
    // return cart
    //   }
    
    //       func decreaseProductQuantity(byId id: String) {
    //           guard var cart = CartData.cart else { return }
    //           if let index = cart.items.firstIndex(where: { $0.id == id }) {
    //               if let quantity  = cart.items[index].quantity {
    //                   if cart.items[index].quantity! > 1 {
    //                       cart.items[index].quantity! -= 1
    //                   } else {
    //                       cart.items.remove(at: index)
    //                   }
    //               }
    //               cart.updateTotalPrice()
    //               print(cart)
    //               CartData.cart = cart
    //           }
    //       }
    //   
    //    
    //}
    func decreaseProductQuantity(byId id: String) {
        
        guard var cart = CartData.cart,
              let index = cart.items.firstIndex(where: { $0.id == id })
        else { return }
        
        let currentQty = cart.items[index].quantity ?? 1
        
        if currentQty > 1 {
            cart.items[index].quantity = currentQty - 1
        } else {
            cart.items.remove(at: index)
        }
        
        cart.updateTotalPrice()
        CartData.cart = cart
    }
    
}
struct CartData {
    static var cart :Cart?
}

