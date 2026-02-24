//
//  FoodDetailInteractorTests.swift
//  Food Delivery ProjectTests
//
//  Created by Joy Prasanna on 20/02/26.
//

import XCTest
@testable import Food_Delivery_Project

final class FoodDetailInteractorTests: XCTestCase {
    
    var interactor: FoodDetailInteractor!
    var mockSession: MockSessionManager!
    var mockCart: MockCartManager!
    
    override func setUp() {
        super.setUp()
        
        mockSession = MockSessionManager()
        mockCart = MockCartManager()
        
        let user = UserInfo(id:UUID(),
                            email: "Joy@gmail.com", name: "Joy",
                            password: "123456")
        
        mockSession.mockUser = user
        
        interactor = FoodDetailInteractor(
            userService: mockSession,
            cartManager: mockCart
        )
    }
    
    override func tearDown() {
        interactor = nil
        mockSession = nil
        mockCart = nil
        super.tearDown()
    }
    
    // MARK: - addOrUpdateCart
    
    func testAddOrUpdateCart_WhenCartBoolFalse_ShouldAddFood() {
        
        var food = FoodList(
            id: UUID().uuidString,
            img: "", name: "Burger",
            dsc: "",
            price: 10.0,
            rate: 4,
            country: "US",
            quantity: nil
        )
        
        interactor.addOrUpdateCart(food: &food, cartBool: false)
        
        XCTAssertTrue(mockCart.didAddOrUpdate)
        XCTAssertEqual(food.quantity, 1)
    }
    
    func testAddOrUpdateCart_WhenCartBoolTrueAndQuantityZero_ShouldSetToOne() {
        
        var food = FoodList(
            id: UUID().uuidString,                      // String
            img: "burger.png", name: "Burger",
            dsc: "Delicious beef burger",
            price: 9.99,
            rate: 4,
            country: "US",
            quantity: 1
        )
        
        interactor.addOrUpdateCart(food: &food, cartBool: true)
        
        XCTAssertEqual(food.quantity, 1)
        XCTAssertTrue(mockCart.didAddOrUpdate)
    }
    
    // MARK: - increase / decrease
    
    func testIncreaseProductQuantity_ShouldCallCartManager() {
        
        let food = FoodList(
            id: UUID().uuidString,                      // String
            img: "burger.png", name: "Burger",
            dsc: "Delicious beef burger",
            price: 9.99,
            rate: 4,
            country: "US",
            quantity: 1
        )
        
        interactor.increaseProductQuantity(food: food)
        
        XCTAssertTrue(mockCart.didIncrease)
    }
    
    func testDecreaseProductQuantity_ShouldCallCartManager() {
        
        let food = FoodList(
            id: UUID().uuidString,
            img: "burger.png", name: "Burger",
            dsc: "Delicious beef burger",
            price: 9.99,
            rate: 4,
            country: "US",
            quantity: 1
        )
        
        interactor.decreaseProductQuantity(food: food)
        
        XCTAssertTrue(mockCart.didDecrease)
    }
    
    // MARK: - changePrice
    
    func testChangePrice_ShouldFormatCorrectly() {
        let result = interactor.changePrice(9.5)
        XCTAssertEqual(result, "$9.50")
    }
    
    // MARK: - fetchQty
    
    func testFetchQty_WhenFoodExists_ShouldReturnCorrectQuantity() {
        
        let id = UUID()
        let food = FoodList(
            id: UUID().uuidString,                      
            img: "burger.png", name: "Burger",
            dsc: "Delicious beef burger",
            price: 9.99,
            rate: 4,
            country: "US",
            quantity: 0
        )
        mockCart.cartItems = [food]
        
        let result = interactor.fetchQty(food: food)
        
        XCTAssertEqual(result, "3")
    }
    
    func testFetchQty_WhenFoodDoesNotExist_ShouldReturnZero() {
        
        let food = FoodList(
            id: UUID().uuidString,
            img: "https://goldbelly.imgix.net/uploads/showcase_media_asset/image/134862/shake-shack-shackburger-8-pack.973a5e26836ea86d7e86a327becea2b0.png?ixlib=react-9.0.2&auto=format&ar=1%3A1", name: "Shake Shack",
            dsc: "Delicious beef burger",
            price: 9.99,
            rate: 4,
            country: "US",
            quantity: 1
        )
        
        let result = interactor.fetchQty(food: food)
        
        XCTAssertEqual(result, "0")
    }
}

class MockCartManager: CartManagerProtocol {
    
    var didAddOrUpdate = false
    var didIncrease = false
    var didDecrease = false
    
    var lastUserId: UUID?
    var lastFood: FoodList?
    var cartItems: [FoodList] = []
    
    func addOrUpdateCart(with userId: UUID, food: FoodList) {
        didAddOrUpdate = true
        lastUserId = userId
        lastFood = food
        
        if let index = cartItems.firstIndex(where: { $0.id == food.id }) {
            cartItems[index] = food
        } else {
            cartItems.append(food)
        }
    }
    
    func increaseProductQuantity(byId id: String) {
        didIncrease = true
    }
    
    func decreaseProductQuantity(byId id: String) {
        didDecrease = true
    }
    
    func getCart() -> Cart? {
        return Cart(userId: UUID(), items: cartItems)
    }
    
    func setCart(_ cart: Cart) {}
}
