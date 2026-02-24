//
//  CardTypeView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//



import SwiftUI
struct CardTypeView: View {
    let cardHolderName: String
    let cardNumber: String
    let expiryDate: String
    let cvv: String
 
    @State private var showCVV: Bool = false

    // Computed property to determine card logo and background color
    private var cardType: (logo: Image?, colors: [Color]) {
        if cardNumber.starts(with: "4") {
            return (Image("visa"), [Color.blue, Color.white])
        } else if cardNumber.starts(with: "5") {
            return (Image("mastercard"), [Color.black, Color.white])
        } else if cardNumber.starts(with: "3") {
            return (Image("american_express"), [Color.gray, Color.white.opacity(0.5)])
        } else {
            return (nil, [Color.orange])
        }
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: cardType.colors), // Dynamic Background Colors
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                        CardShineOverlay(cornerRadius: 20)
                    )
                .shadow(radius: 5)
                .frame(height: 200)

            VStack(alignment: .leading, spacing: 15) {
                // Logo at the top-right corner
                HStack {
                    Spacer()
                    if let logo = cardType.logo {
                        logo
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 25)
                            .padding(.trailing, 10)
                    }
                }

                Spacer()

                Text(cardNumber.maskedCardNumber())
                    .font(.title3)
                    .foregroundColor(.white)
                    .monospaced()

                HStack {
                    VStack(alignment: .leading) {
                        Text("Card Holder")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text(cardHolderName)
                            .font(.body)
                            .foregroundColor(.white)
                            .bold()
                    }
                    Spacer()

                    VStack(alignment: .leading) {
                        Text("Expiry Date")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                        Text(expiryDate)
                            .font(.body)
                            .foregroundColor(.white)
                            .bold()
                    }
                    Spacer()

                    VStack(alignment: .leading) {
                        Text("CVV")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))

                        HStack {
                            Text(showCVV ? cvv : "***")
                                .font(.body)
                                .foregroundColor(.white)
                                .bold()

                            Button(action: {
                                showCVV.toggle()
                            }) {
                                Image(systemName: showCVV ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(.white.opacity(0.8))
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .frame(height: 200)
    }
}

