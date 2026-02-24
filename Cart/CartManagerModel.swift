//
//  CartManagerModel.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//



import Foundation

//struct Product: Codable , Hashable{
//    let id: Int
//    let title: String
//    let price: Double
//    let description: String?
//    let category: String?
//    let images: [String]
//    var quantity = 0
//}

struct Cart: Hashable, Codable {
    var userId: UUID
    var items: [FoodList]
    var totalPrice: Double
    var createdAt: Date

    init(userId: UUID, items: [FoodList] = []) {
        self.userId = userId
        self.items = items
        self.totalPrice = items.reduce(0) { $0 + $1.price * Double($1.quantity ?? 0) }
        self.createdAt = Date()
    }

    mutating func addProduct (_ food: FoodList) {
           if let index = items.firstIndex(where: { $0.id == food.id }) {
               if let quantity = items[index].quantity {
                   items[index].quantity! += 1
               }
           } else {
               items.append(food)
           }
        print(items)
           updateTotalPrice()
       }
    
//    mutating func addProduct(_ food: FoodList) {
//        
//        if let index = items.firstIndex(where: { $0.id == food.id }) {
//            
//            let currentQty = items[index].quantity ?? 0
//            items[index].quantity = currentQty + 1
//            
//        } else {
//            
//            var newFood = food
//            newFood.quantity = 1   // 🔥 IMPORTANT
//            items.append(newFood)
//        }
//        
//        updateTotalPrice()
//    }

       
       mutating func updateTotalPrice() {
           self.totalPrice = items.reduce(0) { $0 + $1.price * Double($1.quantity ?? 0) }
           print("Total price:\(self.totalPrice)")
       }
//    mutating func updateTotalPrice() {
//        self.totalPrice = items.reduce(0) {
//            $0 + $1.price * Double($1.quantity ?? 1)
//        }
//    }

   }

