//
//  CardEntity.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//

import Foundation
import SwiftData
@Model
final class CardEntity: Identifiable {
    var id = UUID()
    @Attribute var cardHolderName: String
    @Attribute(.unique) var cardNumber: String
    @Attribute var expiryDate: Date
    @Attribute var cvv: String
    
     
    init(cardHolderName: String, cardNumber: String, expiryDate: Date, cvv: String) {
        self.cardHolderName = cardHolderName
        self.cardNumber = cardNumber
        self.expiryDate = expiryDate
        self.cvv = cvv
     
    }
}
