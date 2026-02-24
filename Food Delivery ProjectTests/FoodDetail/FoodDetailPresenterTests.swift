//
//  FoodDetailPresenterTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 20/02/26.
//


import XCTest
@testable import Food_Delivery_Project

final class FoodDetailPresenterTests: XCTestCase {
    
    var presenter: FoodDetailPresenter!
    var mockInteractor: MockFoodDetailInteractor!
    var food: FoodList!
    
    override func setUp() {
        super.setUp()
        
        mockInteractor = MockFoodDetailInteractor()
        food = FoodList(
            id: UUID().uuidString,
            img: "", name: "Burger",
            dsc: "",
            price: 10.0,
            rate: 4,
            country: "US",
            quantity: 2
        )
        
        presenter = FoodDetailPresenter(
            selectedProduct: food,
            interactor: mockInteractor,
            value: food.quantity ?? 0
        )
    }
    
    override func tearDown() {
        presenter = nil
        mockInteractor = nil
        food = nil
        super.tearDown()
    }
    
    // MARK: - increaseValue
    
    func testIncreaseValue_WhenQuantityExists_ShouldIncreaseQuantity() {
        var mutableFood = food!
        
        presenter.increaseValue(food: &mutableFood)
        
        XCTAssertEqual(mutableFood.quantity, 3)
        XCTAssertTrue(mockInteractor.didIncrease)
        XCTAssertEqual(presenter.value, mutableFood.quantity)
    }
    
    func testIncreaseValue_WhenQuantityNil_ShouldCallAddOrUpdate() {
        var mutableFood = FoodList(
            id: UUID().uuidString,
            img: "", name: "Pizza",
            dsc: "",
            price: 8.0,
            rate: 5,
            country: "US",
            quantity: nil
        )
        
        presenter.increaseValue(food: &mutableFood)
        
        XCTAssertEqual(mutableFood.quantity, 1)
        XCTAssertTrue(mockInteractor.didAddOrUpdate)
    }
    
    // MARK: - addCart
    
    func testAddCart_ShouldCallAddOrUpdate() {
        var mutableFood = food!
        presenter.addCart(selectedProduct: &mutableFood)
        
        XCTAssertTrue(presenter.cartBool)
        XCTAssertTrue(mockInteractor.didAddOrUpdate)
    }
    
    // MARK: - decreaseValue
    
    func testDecreaseValue_ShouldDecreaseAndCallInteractor() {
        let initialValue = presenter.value
        presenter.decreaseValue(selectedProduct: food)
        
        XCTAssertEqual(presenter.value, initialValue - 1)
        XCTAssertTrue(mockInteractor.didDecrease)
    }
    
    // MARK: - fetchQty
    
    func testFetchQty_ShouldCallInteractor() {
        presenter.fetchQty(food: food)
        
        XCTAssertTrue(mockInteractor.didFetchQty)
    }
}

class MockFoodDetailInteractor: FoodDetailInteractor {
    
    var didAddOrUpdate = false
    var didIncrease = false
    var didDecrease = false
    var didFetchQty = false
    
    override func addOrUpdateCart(food: inout FoodList, cartBool: Bool) {
        didAddOrUpdate = true
        if food.quantity == nil {
            food.quantity = 1
        }
    }
    
    override func increaseProductQuantity(food: FoodList) {
        didIncrease = true
    }
    
    override func decreaseProductQuantity(food: FoodList) {
        didDecrease = true
    }
    
    override func changePrice(_ price: Double) -> String {
        return "$\(price)"
    }
    
    func fetchQty(food: FoodList) {
        didFetchQty = true
    }
}
