//
//  TabBarRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//
import Foundation
import Combine

protocol TabBarRouterProtocol {
    func navigateToHomeTab()  ->  DashboardView
    func navigateToSearchTab()  ->  FoodListView
   func navigateToSettingsTab() ->  SettingsView
    func navigateToProfileTab() ->  ProfileView
   func navigateToCartTab() ->  CartView
}

class TabBarRouter : TabBarRouterProtocol{
    
    func navigateToHomeTab() ->  DashboardView {
        let router = DashboardviewRouter()
        return DashboardView(router: router)
    }
    
    func navigateToSearchTab() ->  FoodListView {
        let interactor = FoodListInteractor()
        let presenter = FoodListPresenter(interactor: interactor, item: "Burgers", search: .init())
        return FoodListView(presenter: presenter)
    }
    
    func navigateToSettingsTab() ->  SettingsView {
        return SettingsView(presenter: SettingsPresenter(interactor: SettingsInteracter()))
    }
    
    func navigateToProfileTab() ->  ProfileView {
        let interactor = ProfileViewInterator()
        let router  = ProfileViewRouter()
        let presenter = ProfileViewPresenter(interactor: interactor)
        return ProfileView(router:router, presenter:presenter)
    }
    
    func navigateToCartTab() ->  CartView {
        let router = CartRouter()
        let interactor =  CartInteractor()
        let presenter = CartPresenter(interactor: interactor, router: router)
        return CartView(presenter: presenter)

    }
}
