//
//  EditableCardView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//


import SwiftUI
struct EditableCardView: View {
    @State private var cardHolderName: String
    @State private var cardNumber: String
    @State private var expiryDate: Date
    @State private var cvv: String
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    let card: CardEntity
    let onSave: (CardEntity) -> Void
    let onCancel: () -> Void

    init(card: CardEntity, onSave: @escaping (CardEntity) -> Void, onCancel: @escaping () -> Void) {
        self.card = card
        self._cardHolderName = State(initialValue: card.cardHolderName)
        self._cardNumber = State(initialValue: card.cardNumber)
        self._expiryDate = State(initialValue: card.expiryDate)
        self._cvv = State(initialValue: card.cvv)
        self.onSave = onSave
        self.onCancel = onCancel
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            TextField("Cardholder Name", text: $cardHolderName)
                .textFieldStyle(.roundedBorder)
            TextField("Card Number", text: $cardNumber)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numberPad)
                .onChange(of: cardNumber, { oldValue, newValue in
                    let filtered = newValue.filter { $0.isNumber }
                     // Limit to 16 digits
                    if filtered.count <= 16 {
                        cardNumber = filtered
                    } else {
                         cardNumber = String(filtered.prefix(16))
                    }
                })
           
            .datePickerStyle(.compact)
            TextField("CVV", text: $cvv)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numberPad)
                .onChange(of: cvv) { oldValue, newValue in
                    let filtered = newValue.filter { $0.isNumber } // Allow only numbers
                            
                            if filtered.count <= 3 {
                                cvv = filtered // Allow only when it's exactly 3 digits
                            } else   {
                                cvv = String(filtered.prefix(3)) // Trim extra digits
                            }
                }
            
            HStack {
                Button("Save") {
                    if cardNumber.count < 16 {
                        alertMessage = "Card Number must be 16 digits."
                        showAlert = true
                    } else if cvv.count < 3 {
                        alertMessage = "CVV must be 3 digits."
                        showAlert = true
                    } else {
                        card.cardHolderName = cardHolderName
                        card.cardNumber = cardNumber
                        card.expiryDate = expiryDate
                        card.cvv = cvv
                        onSave(card)
                    }
                }
                .disabled(cardHolderName.isEmpty || cardNumber.isEmpty || cvv.isEmpty)
                .buttonStyle(.borderedProminent)
                
                Button("Cancel", role: .cancel) {
                    onCancel()
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(UIColor.systemGroupedBackground))
        )
        .padding(.vertical, 8)
        .alert(isPresented: $showAlert) {
                    Alert(title: Text("Invalid Input"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
                }
    }
}

