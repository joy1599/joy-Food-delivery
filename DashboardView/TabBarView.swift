////
////  TabBarContainer.swift
////  Food Delivery Project
////
////  Created by Joy Prasanna on 11/02/26.
////
//
import SwiftUI


struct TabBarView: View {
    
    @State private var selectedTab: TabBarData = .home
    
    @ObservedObject
    var dbPresenter: TabBarPresenter
    
    init( selectedTab: TabBarData, dbPresenter: TabBarPresenter){
        self.selectedTab = selectedTab
        self.dbPresenter = dbPresenter
    }
    
    var body: some View {
        
        VStack(spacing: 0) {
            switch selectedTab {
            case .home:
                dbPresenter.router.navigateToHomeTab()
            case .search:
                dbPresenter.router.navigateToSearchTab()
            case .profile:
                dbPresenter.router.navigateToProfileTab()
            case .settings:
                dbPresenter.router.navigateToSettingsTab()
            case .cart:
                dbPresenter.router.navigateToCartTab()
            }
            
            BottomNavigationBarView(selectedTab: $selectedTab)
               // .frame(maxWidth: 250)
                .padding(.bottom, 5)
                .frame(maxWidth: .infinity)

        }
       // .ignoresSafeArea(.keyboard)
        
    }
}


struct BottomBarButton: View {
    let iconName: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 5) {
            Image(systemName: iconName)
                .font(.system(size: 26))
                .foregroundColor(isSelected ? .yellow.opacity(0.9) : .gray)
        }
        .padding(.vertical,8)
        .onTapGesture(perform: action)
    }
}

struct TabBarView_Previews: PreviewProvider {
    static var previews: some View {
        let router = TabBarRouter()
        let presenter = TabBarPresenter(router: router)
        return TabBarView( selectedTab: .home, dbPresenter: presenter)
    }
}

struct BottomNavigationBarView: View {
    
    @Binding var selectedTab: TabBarData
    var body: some View {
        HStack {
            ForEach(TabBarData.allCases, id: \.self) { tab in
                BottomBarButton(iconName: tab.icon,
                                isSelected: selectedTab == tab,
                                action: { selectedTab = tab })
                .frame(maxWidth: .infinity)
            }
           
        }
        .padding(.bottom,5)
        .background(Color.white.shadow(radius: 2))
        
    }
}


enum TabBarData: CaseIterable {
    case home, search, profile, settings, cart
    var title: String {
        switch self {
        case .home: return "home"
        case .search : return "search"
        case .profile: return "Profile"
        case .settings: return "Settings"
        case .cart: return "Cart"
        }
    }
    
    var icon: String {
        switch self {
        case .home: return "house"
        case .search : return "magnifyingglass"
        case .profile: return "person.crop.circle"
        case .settings: return "gearshape"
        case .cart: return "cart"
        }
    }
}
