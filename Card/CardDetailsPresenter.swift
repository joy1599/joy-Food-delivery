//
//  CardDetailsPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//

import Foundation
import SwiftUI
import Combine
import SwiftData
protocol CardDetailsPresenterProtocol  {
     func saveCard(context: ModelContext)
}
class CardDetailsPresenter: CardDetailsPresenterProtocol, ObservableObject {
    @Published var cardHolderName: String = ""
    @Published var cardNumber: String = ""
    @Published var expiryDate: Date?
    @Published var cvv: String = ""
    @Published var errorMessage: String? = nil
    @Published var cardLogo: Image? = nil
     private let interactor: CardDetailsInteractorProtocol
  
    var formattedExpiryDate: Binding<String> {
        Binding(
            get: {
                let formatter = DateFormatter()
                formatter.dateFormat = "MM/yy"
                
                // Show the date only if it's not the default value
                if let expiryDate =  self.expiryDate {
                    return formatter.string(from: expiryDate)
                } else {
                    return "" // Return empty when no value is set
                }
            },
            set: { newValue in
                let formatter = DateFormatter()
                formatter.dateFormat = "MM/yy"
                
                // Update expiryDate only if the input can be formatted
                if let date = formatter.date(from: newValue) {
                    self.expiryDate = date
                }
            }
        )
    }
    
    init(interactor: CardDetailsInteractorProtocol) {
        self.interactor = interactor
    }

    func saveCard(context: ModelContext) {
        guard !cardHolderName.isEmpty else {
                errorMessage = "Cardholder name cannot be empty."
                return
            }
            guard interactor.validateCardNumber(cardNumber) else {
                errorMessage = "Invalid card number. Must be 16 digits."
                return
            }
            guard cvv.count == 3 else {
                errorMessage = "Invalid CVV. Must be 3 digits."
                return
            }
       
            guard let expiryDate = expiryDate else {
                errorMessage = "Please Enter Valid Expiry date"
                return
            }
        
             interactor.saveCard(cardHolderName: cardHolderName,
                                cardNumber: cardNumber,
                                expiryDate: expiryDate,
                                cvv: cvv,
                                context: context) { [weak self] success, error in
                DispatchQueue.main.async {
                    if success {
                        self?.errorMessage = "Card saved successfully!"
                    } else {
                        self?.errorMessage = "Failed to save card. Please try again."
                    }
                    self?.clearTextfields()
                }
            }
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/yy"
        return formatter.string(from: date)
    }

    func clearTextfields() {
        cardHolderName = ""
        cardNumber = ""
        cvv = ""
        expiryDate = nil
    }

    /// Determines the card type and updates the card logo
    func updateCardLogo() {
        if cardNumber.starts(with: "4") {
            cardLogo = Image("visa")
        } else if cardNumber.starts(with: "5") {
            cardLogo = Image("mastercard")
        } else if cardNumber.starts(with: "3") {
            cardLogo = Image("american_express")
        } else {
            cardLogo = nil
        }
    }
    
    func cardNumberLengthValid(newValue: String) {
        let filtered = newValue.filter { $0.isNumber }
         // Limit to 16 digits
        if filtered.count > 16 {
             cardNumber = String(filtered.prefix(16))
        } else {
           cardNumber = filtered
        }
         updateCardLogo()
    }
    
    func cvvLengthValid(newValue: String) {
        let filtered = newValue.filter { $0.isNumber }
        if filtered.count > 3 {
            cvv = String(filtered.prefix(3))
        } else {
           cvv = filtered
        }
    }
    func validateExpiryDate(_ input: Date) {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/yy"
        let formattedDate = formatter.string(from: input)

        let pattern = "^(0[1-9]|1[0-2])/[0-9]{2}$"
        let regex = try! NSRegularExpression(pattern: pattern)
        let range = NSRange(location: 0, length: formattedDate.utf16.count)
        
        if regex.firstMatch(in: formattedDate, options: [], range: range) != nil {
            expiryDate = input
        }
    }
    func acceptMonthYearFormat(_ input: String) {
        // Allow only numbers and '/' characters
        let filteredValue = input.filter { "0123456789/".contains($0) }
        
        // Ensure we don't have more than 2 digits before '/' and 2 digits after it
        let parts = filteredValue.split(separator: "/")
        
        if parts.count == 1 {
            // If the user is typing the month part
            if parts[0].count > 2 {
                formattedExpiryDate.wrappedValue = String(parts[0].prefix(2)) // Limit to 2 digits for month
            } else {
                formattedExpiryDate.wrappedValue = String(parts[0])
            }
        } else if parts.count == 2 {
            // If there's a slash (after the month), limit to 2 digits for the year
            if parts[1].count > 2 {
                formattedExpiryDate.wrappedValue = "\(parts[0])/\(parts[1].prefix(2))"
            } else {
                formattedExpiryDate.wrappedValue = "\(parts[0])/\(parts[1])"
            }
        }
        
        // Automatically insert '/' after 2 digits in the month
        if formattedExpiryDate.wrappedValue.count == 2 {
            formattedExpiryDate.wrappedValue.append("/")
        }
        
        // Update the presenter with the valid date format
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/yy"
        if let newDate = formatter.date(from: formattedExpiryDate.wrappedValue) {
          expiryDate = newDate
          validateExpiryDate(newDate)
        }
    }
 }
extension String {
    /// Masks the card number to show only the last 4 digits.
    func maskedCardNumber() -> String {
        guard self.count >= 16 else { return self }
        let lastFour = suffix(4)
        return "**** **** **** \(lastFour)"
    }
    
}

