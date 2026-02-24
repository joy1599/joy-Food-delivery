//
//  BurgerListInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 11/02/26.
//


import Foundation

protocol FoodListInteractorProtocol {
    func fetchFoodList(item: String) -> [FoodList]
}

class FoodListInteractor: FoodListInteractorProtocol {
    
    func fetchFoodList(item: String) -> [FoodList] {
        var foodSelected = ""
        switch item {
        case "Burgers":
            foodSelected = "burgers"
        case "Desserts":
            foodSelected = "desserts"
        case "Ice Cream":
            foodSelected = "icecream"
        case "Pizzas":
            foodSelected = "pizzas"
        case "Sandwiches":
            foodSelected = "sandwiches"
        case "Drinks":
            foodSelected = "drinks"
            
        default:
            foodSelected = "burgers"
        }
        guard let url = Bundle.main.url(forResource: foodSelected, withExtension: "json") else {
            print("\(foodSelected) not found in bundle")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let foodList = try JSONDecoder().decode([FoodList].self, from: data)
            return foodList
        } catch {
            print("Failed to load or decode \(foodSelected).json: \(error)")
            return []
        }
    }
}

