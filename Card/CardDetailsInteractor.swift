//
//  CardDetailsInteractor.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//


import SwiftData
import Foundation

protocol CardDetailsInteractorProtocol: AnyObject {
    func validateCardNumber(_ number: String) -> Bool
    func saveCard(cardHolderName: String, cardNumber: String, expiryDate: Date, cvv: String, context: ModelContext, completion: @escaping (Bool, String?) -> Void)
    func validateExpiryDate(_ input: Date) -> Bool
    var expiryDate: Date? { get set }
}

class CardDetailsInteractor: CardDetailsInteractorProtocol {
    var expiryDate: Date?
    
    func validateCardNumber(_ number: String) -> Bool {
        // Ensure the number is exactly 16 digits
        let regex = try? NSRegularExpression(pattern: "^\\d{16}$")
        if let regex = regex, regex.firstMatch(in: number, options: [], range: NSRange(location: 0, length: number.count)) != nil {
            return true
        }
        return false
    }
    func validateExpiryDate(_ input: Date) -> Bool {
        let calendar = Calendar.current
        let currentDate = Date()
        
        // Extract month and year components
        let inputComponents = calendar.dateComponents([.year, .month], from: input)
        let currentComponents = calendar.dateComponents([.year, .month], from: currentDate)
        
        // Ensure the expiry date is in the future
        if let inputYear = inputComponents.year, let inputMonth = inputComponents.month,
           let currentYear = currentComponents.year, let currentMonth = currentComponents.month {
            
            // Check if the expiry date is in the past
            if inputYear < currentYear || (inputYear == currentYear && inputMonth < currentMonth) {
                return false // Expired
            }
            return true // Valid expiry date
        }
        return false // Invalid date
    }


     //MARK: Save Card
    func saveCard(cardHolderName: String, cardNumber: String, expiryDate: Date, cvv: String, context: ModelContext, completion: @escaping (Bool, String?) -> Void) {
        let newCard = CardEntity(cardHolderName: cardHolderName, cardNumber: cardNumber, expiryDate: expiryDate, cvv: cvv)
        guard validateExpiryDate(expiryDate) else {
               completion(false, "Invalid expiry date. Must be in the future.")
               return
           }
        do {
            context.insert(newCard)
            try context.save()
            completion(true, nil)
        } catch {
            completion(false, error.localizedDescription)
        }
    }
}

