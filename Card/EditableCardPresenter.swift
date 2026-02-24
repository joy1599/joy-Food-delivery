//
//  EditableCardPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//



import SwiftUI
@Observable
class EditableCardPresenter  {
    var cardHolderName: String
    var cardNumber: String
    var expiryDate: Date
    var cvv: String
    var showAlert: Bool = false
    var alertMessage: String = ""
    let card: CardEntity
    let onSave: (CardEntity) -> Void
    let onCancel: () -> Void
    init(cardHolderName: String, cardNumber: String, expiryDate: Date, cvv: String, showAlert: Bool, alertMessage: String, card: CardEntity, onSave: @escaping (CardEntity) -> Void, onCancel: @escaping () -> Void) {
        self.cardHolderName = cardHolderName
        self.cardNumber = cardNumber
        self.expiryDate = expiryDate
        self.cvv = cvv
        self.showAlert = showAlert
        self.alertMessage = alertMessage
        self.card = card
        self.onSave = onSave
        self.onCancel = onCancel
    }
    func cardNumberLimitValidation(newValue: String)  {
        let filtered = newValue.filter { $0.isNumber }
         // Limit to 16 digits
        if filtered.count <= 16 {
            cardNumber = filtered
        } else {
             cardNumber = String(filtered.prefix(16))
        }
    }
    func cvvLimitValidation(newValue: String)  {
        let filtered = newValue.filter { $0.isNumber } // Allow only numbers
        
        if filtered.count <= 3 {
            cvv = filtered // Allow only when it's exactly 3 digits
        } else   {
            cvv = String(filtered.prefix(3)) // Trim extra digits
        }
    }
}
