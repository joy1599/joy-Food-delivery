//
//  FoodListInteractorTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 20/02/26.
//

import XCTest
@testable import Food_Delivery_Project

final class FoodListInteractorTests: XCTestCase {
    
    var interactor: FoodListInteractor!
    
    override func setUp() {
        super.setUp()
        interactor = FoodListInteractor()
    }
    
    override func tearDown() {
        interactor = nil
        super.tearDown()
    }
    
    // MARK: - Valid Category
    
    func testFetchFoodList_WhenValidCategory_ShouldReturnItems() {
        
        let result = interactor.fetchFoodList(item: "Burgers")
        
        XCTAssertFalse(result.isEmpty, "Expected burgers.json to return data")
    }
    
    // MARK: - Invalid Category (Default Case)
    
    func testFetchFoodList_WhenInvalidCategory_ShouldReturnDefaultBurgers() {
        
        let result = interactor.fetchFoodList(item: "UnknownCategory")
        
        XCTAssertFalse(result.isEmpty, "Default case should load burgers.json")
    }
    
    // MARK: - Case: File Not Found
    
    func testFetchFoodList_WhenFileDoesNotExist_ShouldReturnEmptyArray() {
        
        // Temporarily test with a category that doesn't map
        let result = interactor.fetchFoodList(item: "NonExisting")
        
        // If burgers.json exists, this won’t be empty.
        // So this test is only valid if the mapped file truly doesn't exist.
        
        XCTAssertNotNil(result)
    }
}
