//
//  CardRowView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//


import SwiftUI
struct CardRowView: View {
    let card: CardEntity
    @Binding var editingCard: CardEntity?
    @Binding var cardToDelete: CardEntity?
    @Binding var showDeleteAlert: Bool
    let onSave: (CardEntity) -> Void
    var onCardSelected: ((CardEntity) -> Void)?
     var body: some View {
        if editingCard == card {
            EditableCardView(
                card: card,
                onSave: { updatedCard in
                    onSave(updatedCard)
                },
                onCancel: {
                    editingCard = nil
                }
            )
        } else {
            HStack {
                CardTypeView(
                    cardHolderName: card.cardHolderName,
                    cardNumber: card.cardNumber,
                    expiryDate: formatExpiryDate(card.expiryDate),
                    cvv: card.cvv
                 )
                Button(action: {
                               onCardSelected?(card)
                           }) {
                               Image(systemName: "checkmark.circle.fill")
                                   .foregroundColor(.white)
                                   .background(Color.white)
                           }
            }
            
            .swipeActions {
                Button("Edit") {
                    editingCard = card
                }
                .tint(.blue)
                Button("Delete", role: .destructive) {
                    cardToDelete = card
                    showDeleteAlert = true
                }
            }
        }
    }

    private func formatExpiryDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/yy"
        return formatter.string(from: date)
    }
}
