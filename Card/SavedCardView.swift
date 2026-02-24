//
//  SavedCardView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//



import SwiftUI
import SwiftData
struct SavedCardView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query private var savedCards: [CardEntity]
    @State private var editingCard: CardEntity?
    @State private var cardToDelete: CardEntity?
    @State private var showDeleteAlert: Bool = false
    @State private var showSavedCardView: Bool = false
    var onCardSelected: ((CardEntity) -> Void)?

    var body: some View {
        Group {
            if savedCards.isEmpty {
                EmptyStateView()
            } else {
                List {
                    ForEach(savedCards) { card in
                        CardRowView(
                            card: card,
                            editingCard: $editingCard,
                            cardToDelete: $cardToDelete,
                            showDeleteAlert: $showDeleteAlert,
                            onSave: saveCardChanges,
                            onCardSelected: onCardSelected
                        )
                     }
                }
                .listStyle(PlainListStyle())
            }
        }
        .alert("Confirm Delete", isPresented: $showDeleteAlert, presenting: cardToDelete) { card in
            Button("Delete", role: .destructive) {
                deleteCard(card)
            }
            Button("Cancel", role: .cancel) { }
        } message: { card in
            Text("Are you sure you want to delete the card for \(card.cardHolderName)?")
        }
    }
    
    func deleteCard(_ card: CardEntity) {
        modelContext.delete(card)
        try? modelContext.save()
        cardToDelete = nil
    }
    
    func saveCardChanges(_ card: CardEntity) {
        try? modelContext.save()
        editingCard = nil
    }
}
struct EmptyStateView: View {
    var body: some View {
        VStack {
            Text("No Cards Available")
                .font(.title)
                .foregroundColor(.gray)
                .padding()
            Image(systemName: "creditcard.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.gray.opacity(0.5))
        }
    }
}
#Preview {
    SavedCardView()
}
