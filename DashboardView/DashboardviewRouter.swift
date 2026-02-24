//
//  DashboardviewRouter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 11/02/26.
//

import Foundation

struct DashboardviewRouter  {
    
    func navigatetoFoodListView(item: String, foodList: [FoodList]) ->  FoodListView {
        let interactor = FoodListInteractor()
        let presenter = FoodListPresenter(interactor: interactor, item: item,search: foodList)
        
        return FoodListView(presenter: presenter)
    }
    
}
