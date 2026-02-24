////
////  CartView.swift
////  Food Delivery Project
////
////  Created by Joy Prasanna on 13/02/26.
////
//
//
//
import SwiftUI


struct CartView: View {
    @ObservedObject var presenter:  CartPresenter
    @State private var isShowingCardView = false
    
    init(presenter: CartPresenter) {
        self.presenter = presenter
    }
    
    var body: some View {
        VStack(spacing: 10) {
            
            // Header
            ZStack {
                Color.orange
                    .clipShape(RoundedCorners(tl: 0, tr: 0, bl: 20, br: 20))
                    .edgesIgnoringSafeArea(.top)
                VStack {
                    
                    Text("Cart")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding(.bottom,15)
            }
            .frame(maxWidth: .infinity,maxHeight: 70)
            
            // List
           // Spacer()
            
            if let items = presenter.cartDetails?.items, !items.isEmpty {
                List(presenter.cartDetails!.items, id: \.id) { food in
                    VStack(spacing: 0){
                        
                        // Image
                        HStack {
                            //                            RoundedRectangle(cornerRadius: 12)
                            //                                .fill(Color.yellow.opacity(0.3))
                            //                                .frame(width: 40, height: 10)
                            
                            AsyncImage(url: URL(string: food.img)) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .cornerRadius(10)
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 80, height: 80)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text(food.name)
                                    .font(.headline)
                                    .foregroundColor(.black)
                                HStack {
                                    Text("$\(String(format: "%.0f", food.price))")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundColor(.black)
                                    HStack(spacing: 8) {
                                        //                                        Button(action: {
                                        //                                            presenter.increaseValue(id: food.id)
                                        //
                                        //                                        }) {
                                        //                                            Text("+")
                                        //                                                .font(.headline)
                                        //                                            //.padding()
                                        //                                                .frame(width: 50, height: 30)
                                        //                                                .foregroundColor(.orange)
                                        //                                                .cornerRadius(25)
                                        //                                        }
                                        //.background(.blue)
                                        
                                        
                                        Button(action: {
                                            presenter.decreaseValue(id: food.id)
                                        }) {
                                            Text("-")
                                                .font(.headline)
                                            // .padding()
                                                .frame(width: 50, height: 30)
                                                .foregroundColor(.orange)
                                                .cornerRadius(25)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                        .contentShape(Rectangle())
                                        // .background(.red)
                                        Text(String(food.quantity ?? 1))
                                            .font(.headline)
                                            .frame(width: 40, height: 30)
                                            .foregroundColor(Color.orange)
                                            .background(Color.gray.opacity(0.2))
                                            .cornerRadius(8)
                                            .multilineTextAlignment(.center)
                                        
                                        Button(action: {
                                            presenter.increaseValue(id: food.id)
                                            
                                        }) {
                                            Text("+")
                                                .font(.headline)
                                            //.padding()
                                                .frame(width: 50, height: 30)
                                                .foregroundColor(.orange)
                                                .cornerRadius(25)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                        .contentShape(Rectangle())
                                        //.background(.blue)
                                    }
                                    .padding(5)
                                    .background(Color(.systemGray5))
                                    .cornerRadius(10)
                                }
                            }
                        }
                        
                        
                        
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.yellow.opacity(0.4), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                
            }
            // .padding()
            // }
                Section {
                    VStack(spacing:4){
                        HStack {
                            Text("Total").bold()
                                .foregroundColor(.black)
                            Spacer()
                            Text(presenter.interactor.changePrice(presenter.cartDetails?.totalPrice ?? 0))
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(.orange)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        Button(action: {
                            // Trigger navigation
                            isShowingCardView = true
                            
                        }) {
                            Text("Checkout")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: 200, minHeight: 50)
                                .background(Color.yellow)
                                .cornerRadius(12)
                                .padding(.horizontal)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        // Hidden NavigationLink triggered by state
                        NavigationLink(
                            destination: CardView(presenter: CardDetailsPresenter(interactor: CardDetailsInteractor())),
                            isActive: $isShowingCardView,
                            label: {
                                EmptyView()
                            }
                        )
                        .hidden() // Hide the link
                    }
                    
                }
        } else {
            VStack {
                Image("no-cart")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                
                Text("Your bag is Empty")
                    .font(.headline)
                    .foregroundColor(.black)
                    .padding(.top, 10)
                Spacer()
            } .padding(.top, 100)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        
    }
    
        .onAppear(perform: presenter.fetchProductsonCart)
    // Bottom
}
}



struct CartView_Previews: PreviewProvider {
    
    static var previews: some View {
        var interactor = CartInteractor()
        var router = CartRouter()
        var presenter = CartPresenter(interactor: interactor, router: router)
        CartView(presenter: presenter)
    }
}


