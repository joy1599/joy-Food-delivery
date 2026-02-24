import SwiftUI

struct ContentView: View {

    @ObservedObject var presenter: ContentViewPresenter

    var body: some View {
        ScrollView{
            VStack {
                Text("Zippy Eats")
                    .font(.system(size: 40, weight: .bold))
                    .padding(.top, 20)
                
                Image("pizza icon")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 200)
                    .padding(.top, 20)
                    .padding(.bottom, 15)
                
                Text("Welcome to our app, please sign in and enjoy delicious food delivered to your doorstep.")
                    .font(.system(size: 20))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .padding(.bottom, 15)
                
                Spacer()
                
                NavigationLink {
                    presenter.router.navigateToSigninView()
                } label: {
                    Text("GET STARTED")
                        .font(.system(size: 20, weight: .bold))
                        .frame(width: 250, height: 70)
                        .background(Color.orange)
                        .foregroundColor(.black)
                        .cornerRadius(25)
                }
                .padding(.top, 15)
                Text("order your favorite food anytime, anywhere.")
                    .font(.system(size: 24))
                    .italic()
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black)
                    .padding(.top, 55)
                
            }
            .navigationBarBackButtonHidden(true)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
        }
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        let router = ContentViewRouter()
        return ContentView(presenter: ContentViewPresenter(router: ContentViewRouter()))
    }
}
