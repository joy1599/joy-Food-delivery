//
//  FoodDetailPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//



import Foundation
import Combine

protocol FoodDetailPresenterProtocol: ObservableObject {
    var selected: FoodList { get set }
    var value: Int { get set }
    func addCart(selectedProduct: inout FoodList)
    func decreaseValue(selectedProduct: FoodList)
    func increaseValue(food : inout FoodList)
    func fetchQty( food: FoodList )
}

class FoodDetailPresenter : FoodDetailPresenterProtocol {
    
    @Published var value: Int = 0
    @Published  var selected: FoodList
    @Published var cartBool: Bool = false
    var interactor : FoodDetailInteractor
    
    
    init(selectedProduct: FoodList, interactor: FoodDetailInteractor, value: Int) {
        self.selected = selectedProduct
        self.interactor = interactor
        self.value = value
    }
    
    func increaseValue(food : inout FoodList) {
        print(value)
        if let quantity = food.quantity, food.quantity != 0 {
            food.quantity! += 1
            interactor.increaseProductQuantity(food: food)
        } else {
            interactor.addOrUpdateCart(food: &food, cartBool: false)
        }
       // cartBool = true
        value = selected.quantity ?? 0
    }
    
    func addCart( selectedProduct: inout  FoodList) {
        cartBool = true
        interactor.addOrUpdateCart(food: &selectedProduct, cartBool: cartBool)
       
    }
    
    func decreaseValue(selectedProduct: FoodList) {
        print("cart value is \(value)")

        if value >= 0 {
            value -= 1
            interactor.decreaseProductQuantity(food: selectedProduct)
        }
    }
    
    func fetchQty( food : FoodList ) {
        interactor.fetchQty( food: food)
    }
}
