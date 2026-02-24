import SwiftUI

struct DashboardView: View {
    
    var router = DashboardviewRouter()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {
                
                // Top orange header
                ZStack {
                    Color.orange
                        .clipShape(RoundedCorners(tl: 0, tr: 0, bl: 20, br: 20))
                        .edgesIgnoringSafeArea(.top)
                    VStack {
                        Text("Delicious Food")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("Deliveried to you")
                            .font(.subheadline)
                            .italic()
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                    }
                    .padding(.bottom,15)
                }
                .frame(maxWidth: .infinity,maxHeight: 70)
                
                // Scrollable list of cards
                ScrollView {
                    VStack(spacing: 20) {
                        ForEach(items) { item in
                            NavigationLink(destination: router.navigatetoFoodListView(item: item.title, foodList: FoodListInteractor().fetchFoodList(item: item.title))) {
                                HStack(spacing: 20) {
                                    Image(systemName: item.icon)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 30, height: 30)
                                        .foregroundColor(.white)
                                        .padding(10)
                                        .background(Color.orange)
                                        .cornerRadius(8)
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(item.title)
                                            .font(.headline)
                                            .foregroundColor(.black)
                                        Text(item.subtitle)
                                            .font(.subheadline)
                                            .foregroundColor(.black.opacity(0.7))
                                    }
                                    Spacer()
                                    
                                    Image(systemName: "chevron.right")
                                        .resizable()
                                        .frame(width: 10, height: 20)
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .frame(height: 90)
                                .background(Color.yellow.opacity(0.7))
                                .cornerRadius(15)
                                .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.vertical)
                }
                
            }
            .edgesIgnoringSafeArea(.bottom)
            .navigationBarBackButtonHidden()
        }
    }
}

// Custom rounded corners

#Preview {
    DashboardView()
}
