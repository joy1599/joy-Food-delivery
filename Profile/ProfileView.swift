


import SwiftUI

struct ProfileView: View {
    
    @State private var toLocation: String = ""
    @State private var showSetAddressView = false
    @State private var deliveryAddress: String = ""
    
    @ObservedObject var presenter:ProfileViewPresenter
    private var router: ProfileViewRouter
    init(router: ProfileViewRouter, presenter: ProfileViewPresenter) {
        self.router = router
        self.presenter = presenter
    }
    
    
    var body: some View {
        NavigationStack {
            List {
                
                // MARK: - Profile Header
                Section {
                    HStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 70, height: 70)
                            .foregroundStyle(.orange)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Joy")
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            Text("joy@gmail.com")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
               // .padding(.top,5)
    
                // Address Button
                Section("Delivery Address")  {
                    
                    HStack(alignment: .top, spacing: 8) {
                        
                        
                        // Address Button
                        NavigationLink(destination: TapMapView(selectedAddressData: $deliveryAddress)) {
                            Image(systemName: "location.fill")
                                .foregroundColor(.orange)
                            Text(deliveryAddress.isEmpty ? "Set your address" : deliveryAddress)
                                .foregroundColor(deliveryAddress.isEmpty ? .orange : .black)
                                .multilineTextAlignment(.leading)
                                .lineLimit(nil)
                                .fixedSize(horizontal: false, vertical: true)
                            Spacer()
                        }
                        .padding(.vertical, 4)
                        .buttonStyle(.plain)
                    }
                    
                    
                }
                
                
                
                // MARK: - Settings Section
                //  List{
                Section("Settings") {
                    let interactor = SettingsInteracter()
                    let presenter = SettingsPresenter(interactor: interactor)
                    
                    NavigationLink(destination: SettingsView(presenter:presenter) ){
                        Label("Account Settings", systemImage: "gearshape")
                            .foregroundColor(Color(.orange))
                    }
                    
                }
                
                // MARK: - App Info
                Section("About") {
                    NavigationLink(destination: AboutView()) {
                        Label("About This App", systemImage: "info.circle")
                            .foregroundColor(Color(.orange))
                    }
                }
                
                // MARK: - Sign Out
                Section {
                    Button() {
                        presenter.logout()
                        print("Sign Out tapped")
                    } label: {
                        HStack {
                            Image(systemName: "arrow.backward.circle")
                            Text("Sign Out")
                            
                        }
                        .foregroundColor(Color(.orange))
                    }
                    .navigationDestination(isPresented: $presenter.navigateToLaunch) {
                        router.navigateToLaunch()
                    }
                }
            }
           // .padding(.bottom,20)
            //.navigationLinkRowStyle(.plain)
            
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Profile")
                        .font(.title)       // set your font
                        .foregroundColor(.primary)
                        .fontWeight(.bold)
                        .padding(.top,40)
                }
                
            }
        }
    }
}
