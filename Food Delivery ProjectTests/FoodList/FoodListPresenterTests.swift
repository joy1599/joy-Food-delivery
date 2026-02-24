//
//  FoodListPresenterTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 20/02/26.
//

import XCTest
import Combine
@testable import Food_Delivery_Project

final class FoodListPresenterTests: XCTestCase {
    
    var presenter: FoodListPresenter!
    var mockInteractor: MockFoodListInteractor!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        
        mockInteractor = MockFoodListInteractor()
        cancellables = []
        
        let initialData = [
            FoodList(id: UUID().uuidString, img: "", name: "Burger", dsc: "", price: 5.99, rate: 4, country: "US", quantity: nil),
            FoodList(id: UUID().uuidString, img: "", name: "Pizza", dsc: "", price: 8.99, rate: 5, country: "US", quantity: nil),
            FoodList(id: UUID().uuidString, img: "", name: "Sandwich", dsc: "", price: 4.99, rate: 3, country: "US", quantity: nil)
        ]
        
        presenter = FoodListPresenter(
            interactor: mockInteractor,
            item: "FastFood",
            search: initialData
        )
    }
    
    override func tearDown() {
        presenter = nil
        mockInteractor = nil
        cancellables = nil
        super.tearDown()
    }
    
    // MARK: - Initial State
    
    func testInitialState_ShouldSetFilteredItemsEqualToFoodList() {
        XCTAssertEqual(presenter.filteredItems.count, 3)
        XCTAssertEqual(presenter.filteredItems.first?.name, "Burger")
    }
    
    
 
    // MARK: - Search Filtering
    
    func testSearchText_WhenMatching_ShouldFilterItems() {
        
        let expectation = XCTestExpectation(description: "Filtering works")
        
        presenter.$filteredItems
            .dropFirst()
            .sink { items in
                XCTAssertEqual(items.count, 1)
                XCTAssertEqual(items.first?.name, "Pizza")
                expectation.fulfill()
            }
            .store(in: &cancellables)
        
        presenter.searchText = "piz"
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    func testSearchText_WhenEmpty_ShouldReturnAllItems() {
        
        let expectation = XCTestExpectation(description: "Empty search returns all")
        
        presenter.$filteredItems
            .dropFirst()
            .sink { items in
                XCTAssertEqual(items.count, 3)
                expectation.fulfill()
            }
            .store(in: &cancellables)
        
        presenter.searchText = ""
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    func testSearchText_ShouldBeCaseInsensitive() {
        
        let expectation = XCTestExpectation(description: "Case insensitive search")
        
        presenter.$filteredItems
            .dropFirst()
            .sink { items in
                XCTAssertEqual(items.count, 1)
                XCTAssertEqual(items.first?.name, "Burger")
                expectation.fulfill()
            }
            .store(in: &cancellables)
        
        presenter.searchText = "BUR"
        
        wait(for: [expectation], timeout: 1.0)
    }
}

class MockFoodListInteractor: FoodListInteractorProtocol {
    
    var mockItems: [FoodList] = []
    var didFetch = false
    
    func fetchFoodList(item: String) -> [FoodList] {
        didFetch = true
        return mockItems
    }
}
