//
//  CardView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//


import SwiftUI
import SwiftData
struct CardView: View {
    @Environment(\.modelContext) private var modelContext
    @ObservedObject var presenter: CardDetailsPresenter
    @State private var isShowingSavedCards = false
    @State var datePickerId: Int = 0
    @FocusState private var isCVVFocused: Bool
    @State private var isFlipped = false
    var body: some View {
            ZStack {
                Color.white.edgesIgnoringSafeArea(.all)
                VStack(spacing: 20) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                                                        Color.orange.opacity(0.85),
                                                                        Color.orange
                                                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .shadow(color: Color.orange.opacity(0.4), radius: 8, x: 0, y: 4)
                            .frame(height: 200)
                            .overlay(
                                    CardShineOverlay(cornerRadius: 20)
                                )
                        
                        if isFlipped {
                            CardBackView(presenter: presenter)
                        } else {
                            VStack(alignment: .leading, spacing: 15) {
//                                HStack {
//                                    Spacer()
//                                    if let logo = presenter.cardLogo {
//                                        logo
//                                            .resizable()
//                                            .scaledToFit()
//                                            .frame(width: 50, height: 30)
//                                    }
//                                }
                                HStack {
                                                                Spacer()
                                                                Text("CARD")
                                                                    .font(.caption.bold())
                                                                    .foregroundColor(.white)
                                                                    .padding(8)
                                                                    .background(Color.white.opacity(0.25))
                                                                    .cornerRadius(8)
                                                            }

                                Spacer()
                                Text(presenter.cardNumber.maskedCardNumber())
                                    .font(.title3)
                                    .foregroundColor(.white)
                                    .monospaced()
                                
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("Card Holder")
                                            .font(.caption)
                                            .foregroundColor(.white.opacity(0.8))
                                        Text(presenter.cardHolderName.isEmpty ? " ---" : presenter.cardHolderName)
                                            .font(.body)
                                            .foregroundColor(.white)
                                            .bold()
                                    }
                                    Spacer()
                                    VStack(alignment: .leading) {
                                        Text("Expiry Date")
                                            .font(.caption)
                                            .foregroundColor(.white.opacity(0.8))
                                        Text( presenter.formattedExpiryDate.wrappedValue.isEmpty ? "---" : "\( presenter.formattedExpiryDate.wrappedValue)")
                                            .foregroundStyle(Color.white)
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                    .frame(height: 200)
                    .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
                    .animation(.easeInOut(duration: 0.5), value: isFlipped)
                    // Input Fields
                    VStack(spacing: 20) {
                        TextField("Cardholder Name", text: $presenter.cardHolderName)
                            .padding(12)
                            .background(Color.white)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(
                                        LinearGradient(
                                            gradient: Gradient(colors: [.orange]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        ),
                                        lineWidth: 2)
                            )
                            .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 3)
                        
                        TextField("Card Number", text: $presenter.cardNumber)
                            .padding(12)
                            .background(Color.white)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(
                                        LinearGradient(
                                            gradient: Gradient(colors: [.orange]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        ),
                                        lineWidth: 2
                                    )
                            )
                            .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 3)
                            .keyboardType(.numberPad)
                            .onChange(of: presenter.cardNumber, { oldValue, newValue in
                                presenter.cardNumberLengthValid(newValue: newValue)
                            })
                        HStack {
                            TextField("MM/YY", text:  presenter.formattedExpiryDate)
                                .padding(12)
                                .background(Color.white)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(
                                            LinearGradient(
                                                gradient: Gradient(colors: [.orange]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            ),
                                            lineWidth: 2
                                        )
                                )
                                .keyboardType(.numberPad) // Restrict to numeric input
                                .onChange(of:  presenter.formattedExpiryDate.wrappedValue) { _, newValue in
                                   presenter.acceptMonthYearFormat(newValue)
                                }
                                .frame(width: 100)
                             Spacer()
                            TextField("CVV", text: $presenter.cvv)
                                .padding(12)
                                .background(Color.white)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(
                                            LinearGradient(
                                                gradient: Gradient(colors: [.orange]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            ),
                                            lineWidth: 2
                                        )
                                )
                                .textContentType(.oneTimeCode)
                                .focused($isCVVFocused)
                                .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 3)
                                .frame(width: 100)
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.center)
                                .onChange(of: presenter.cvv) { _, newValue in
                                     presenter.cvvLengthValid(newValue: newValue)
                                    }
                        }
                        .onChange(of: isCVVFocused) { _, newValue in
                            withAnimation {
                                   isFlipped = newValue
                               }
                        }
                    }
                     Button(action: {
                        isFlipped = false
                        presenter.saveCard(context: modelContext)
                        
                    }) {
                        Text("Save Card")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [.orange]),
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                }
                            )
                            .cornerRadius(12)
                    }
                    if let errorMessage = presenter.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(errorMessage == "Card saved successfully!" ? .orange : .red)
                            .padding(.top, 10)
                            .onAppear {
                                if errorMessage == "Card saved successfully!" {
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                        if presenter.errorMessage == "Card saved successfully!" {
                                            presenter.errorMessage = nil
                                        }
                                    }
                                }
                            }
                    }
                    Button(action: {
                        isShowingSavedCards = true
                    }) {
                        Text("View Saved Cards")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [.orange]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                            )
                            .cornerRadius(12)
                    }
                    .background(
                        NavigationLink(
                            destination: SavedCardView(),
                            isActive: $isShowingSavedCards,
                            label: { EmptyView() }
                        )
                    )
                    
                }
                .padding(.horizontal, 20)
            }
            .padding()
        
    }
}
#Preview {
    let interactor = CardDetailsInteractor()
    let presenter = CardDetailsPresenter(interactor: interactor)
    NavigationStack {
        CardView(presenter: presenter)
    }
}
 
 
