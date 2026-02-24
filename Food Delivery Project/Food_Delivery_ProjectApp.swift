//
//  Food_Delivery_ProjectApp.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//

import SwiftUI
import SwiftData

@main
struct Food_Delivery_ProjectApp: App {
    
    @AppStorage("LoginCredential") private var loginData: Data?
    var userDefaults = UserDefaults.standard
    @State private var modelContainer: ModelContainer
    
    init() {
        do {
            modelContainer = try ModelContainer(
                for: CardEntity.self,
                configurations: ModelConfiguration()
            )
        } catch {
            fatalError("Failed to load ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            var router = TabBarRouter()
            var dbPresenter = TabBarPresenter(router: router)
            let contentRouter = ContentViewRouter()
            NavigationStack () {
                  if   userDefaults.bool(forKey: "isVerified") || userDefaults.data(forKey: "LoginCredential")  != nil || userDefaults.bool(forKey: "isSigned")  {
                TabBarView(selectedTab: .home, dbPresenter: dbPresenter)
                  } else {
                ContentView(presenter: ContentViewPresenter(router: contentRouter))
                 }
                
            }
            .modelContainer(modelContainer)
        }
    }
    
    
}
