//
//  CartPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//



import Foundation
import Combine

protocol CartPresenterProtocol: ObservableObject {
    var error: String? { get set }
    var isErrorPresented: Bool { get set }
    var value: Int { get set }
    var cartDetails: Cart? { get  }
    func decreaseValue(id :  String)
    func increaseValue(id :  String)
}

class CartPresenter : CartPresenterProtocol {
    
    
    @Published var error: String?
    
    @Published var value: Int = 0

    
    @Published var cartDetails : Cart?
    @Published var isErrorPresented: Bool = false
    @Published  var selected: FoodList?
    let interactor: CartInteractor
    
    private var router: CartRouter
    
    init(interactor: CartInteractor, router: CartRouter) {
        self.interactor = interactor
        self.router = router
        self.selected = selected
    }
    
    func fetchProductsonCart() {
        cartDetails =  interactor.fetchCarts()
        print("function runnning")
        print(cartDetails?.items.count ?? 0)
    }
    
    func increaseValue(id :  String) {
        print("increase clicked ")
        //cartDetails =  interactor.increaseProductQuantity(product: product)
        cartDetails = interactor.increaseProductQuantity(byId: id)
    }
    
    func decreaseValue(id :  String) {
        print("decrease clicked ")
           // cartDetails = interactor.decreaseProductQuantity(product: selectedProduct)
        cartDetails = interactor.decreaseProductQuantity(byId: id)
    }
    
}

