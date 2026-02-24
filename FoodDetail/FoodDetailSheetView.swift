//
//  FoodDetailSheetView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//
import SwiftUI

struct FoodDetailSheetView: View {
    @ObservedObject var presenter: FoodDetailPresenter
    @Environment(\.dismiss) private var dismiss
    @State private var isAdded: Bool = false
    init(presenter: FoodDetailPresenter) {
        self.presenter = presenter
    }
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Top Bar with Dismiss Button
            HStack {
                Spacer()
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            .padding(.horizontal)
            .padding(.top, 40)
            
            // Title
            Text(presenter.selected.name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.black)
            
            // Image
            AsyncImage(url: URL(string: presenter.selected.img)) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
            } placeholder: {
                ProgressView()
            }
            .frame(height: 180)
            
            // Description
            Text(presenter.selected.dsc)
                .font(.body)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
          //  Spacer()
            
            HStack {
                Text("₹\(presenter.selected.price, specifier: "%.2f")")
                    .font(.headline)
                    .foregroundColor(.orange)
                    .padding(40)
                
                Spacer()
                HStack (spacing: 5){
                    Button(action: {
                        presenter.decreaseValue(selectedProduct: presenter.selected)
                    }) {
                        Text("-")
                            .font(.largeTitle)
                            .padding()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.orange)
                            .cornerRadius(25)
                    }
                    Text(String(presenter.interactor.fetchQty(food: presenter.selected)))
                        .font(.headline)
                        .frame(width: 40, height: 40)
                        .foregroundColor(Color.orange)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .multilineTextAlignment(.center)
                    
                    Button(action: {
                        presenter.increaseValue(food: &presenter.selected)
                    }) {
                        Text("+")
                            .font(.largeTitle)
                            .padding()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.orange)
                            .cornerRadius(25)
                    }
                }
            }
        }
        Button {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            presenter.addCart(selectedProduct: &presenter.selected)
                            isAdded = true
                        }
                        // Optional: revert to original after a delay
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isAdded = false
                            }
                        }
                        
                    } label: {
                        HStack {
                            Spacer()
                            Text(isAdded ? "Added" : "Add to Cart")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                            Spacer()
                        }
                        .background(isAdded ? Color.yellow : Color.orange)
                        .cornerRadius(12)
                        .shadow(radius: 5)
                        .scaleEffect(isAdded ? 1.05 : 1.0) // small pop effect
                    }
        .padding(.top, 10)
        .padding(.horizontal ,40)
        .padding([.bottom,.horizontal] ,20)
    }
    // .background(Color.red)
    //    .padding()
    //    .presentationDetents([.medium, .large])
    //    .presentationDragIndicator(.visible)
}
