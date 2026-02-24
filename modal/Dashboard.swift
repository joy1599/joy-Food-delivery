//
//  Dashboard.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation
import CoreLocation

struct Item: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let subtitle: String
    
}

let items: [Item] = [
    .init(icon: "cup.and.saucer.fill", title: "Drinks", subtitle: "Sip, Smile, Repeat"),
    .init(icon: "fork.knife", title: "Pizzas", subtitle: "A Slice of Joy in Every Bite"),
    .init(icon: "takeoutbag.and.cup.and.straw.fill", title: "Burgers", subtitle: "Bite Into Happiness"),
    .init(icon: "bag.fill", title: "Sandwiches", subtitle: "Stacked with Flavor and Love" ),
    .init(icon: "birthday.cake.fill", title: "Desserts", subtitle: "Sweeten Your Day"),
    .init(icon: "snowflake", title: "Ice Cream", subtitle: "Sweeten Your Day")
]

struct FoodList: Codable, Identifiable ,Hashable {
    let id: String
    let img: String
    let name: String
    let dsc: String
    let price: Double
    let rate: Int
    let country: String
    var quantity: Int?
    //var quantity: Int = 1

}


struct DraggablePin: Identifiable {
    let id = UUID()
    var coordinate: CLLocationCoordinate2D
}
