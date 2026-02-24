
import SwiftUI

struct FoodListView: View {
    @ObservedObject var presenter: FoodListPresenter
    @Environment(\.colorScheme) var colorScheme
    @State private var selectedFood: FoodList? = nil
    @State private var showDetailSheet: Bool = false
    
    var body: some View {
        ZStack {
            Color.orange
                .clipShape(RoundedCorners(tl: 0, tr: 0, bl: 40, br: 40))
                .edgesIgnoringSafeArea(.top)
            VStack {
                
                Text(presenter.item)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                SearchBar(text: $presenter.searchText, scheme: colorScheme)
                    .padding([.top, .bottom, .horizontal], 5)
                    .cornerRadius(50)
            }
            .padding(.bottom,60)
        }
        .frame(maxWidth: .infinity,maxHeight: 100)
        List(presenter.filteredItems) { foodItem in
            HStack(spacing: 15) {
                AsyncImage(url: URL(string: foodItem.img)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(10)
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 80, height: 80)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text(foodItem.name)
                        .font(.headline)
                        .foregroundColor(.black)
                    Text(foodItem.dsc)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text("₹\(foodItem.price, specifier: "%.2f") • \(foodItem.country)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                }
            }
            .padding(.vertical, 5)
            .contentShape(Rectangle())

            .onTapGesture {
               // selectedFood = foodItem
                // showDetailSheet = true
                print("Tapped on: \(foodItem.name)")
                presenter.selectedFood = foodItem
                print(presenter.selectedFood)
            }
        }
        
        .onAppear {
            presenter.loadList(item: presenter.item)
        }
        .onDisappear {
            // Clear the text when navigating back
            presenter.searchText = ""
        }
//        .sheet(isPresented: $showDetailSheet) {
//            if let selectedFood = selectedFood {
//                FoodDetailSheetView(food: selectedFood)
//            }
        .sheet(item: $presenter.selectedFood ){ foodItem in
            FoodDetailSheetView(presenter:FoodDetailPresenter (selectedProduct: foodItem,interactor: FoodDetailInteractor(), value: presenter.value ?? 0))
            .presentationDetents([.fraction(0.7)])
        }.foregroundColor(.clear)
            .background(.clear)
           // .navigationBarBackButtonHidden(true)

        }
    }

//#Preview {
//    let interactor = FoodListInteractor()
//    let presenter = FoodListPresenter(interactor: interactor, item: "")
//    
//    FoodListView(presenter: presenter)
//}
    
