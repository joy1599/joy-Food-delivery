//
//  BurgerListPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 11/02/26.
//
import SwiftUI
import Combine


class FoodListPresenter: ObservableObject {
    @Published var searchText: String = ""
    @Published private(set) var filteredItems: [FoodList] = []
    @Published var item: String
    @Published  var foodList: [FoodList] = []
    @Published var foodName: String?
    @Published var selectedFood: FoodList?
    @Published var value: Int?
    private let interactor: FoodListInteractorProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(interactor: FoodListInteractorProtocol, item: String, search: [FoodList]) {
        self.interactor = interactor
        self.item = item

        self.foodList = search
        self.filteredItems = foodList
        
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .map { [weak self] query in
                self?.filterItems(query: query) ?? []
            }
            .assign(to: \.filteredItems, on: self)
            .store(in: &cancellables)
    }

    private func filterItems(query: String) -> [FoodList] {
            guard !query.isEmpty else { return foodList }
            return foodList.filter { $0.name.lowercased().contains(query.lowercased()) }
        }


    func loadList(item: String) {
        foodList = interactor.fetchFoodList(item: item)
    }
}
