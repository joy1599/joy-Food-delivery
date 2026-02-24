//
//  UserDetails.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//


import Foundation

protocol LoginManagerProtocol {
    func saveLoginDetails(loginDetails: LoginCredential)
    func removeLoginDetails()
}

protocol UserServiceProtocol {
    func registerUser(userInfo: [UserInfo])
    func getUser(byEmail email: String) -> UserInfo?
    func getAllusers()-> [UserInfo]
}


final class UserService :  UserServiceProtocol {
    
    static let shared = UserService()
    private init() {}

    var userDefaults = UserDefaults.standard
    
    func registerUser(userInfo: [UserInfo]) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(userInfo) {
            print(data)
            userDefaults.set(data, forKey: "UserDetailsList")
        }
    }
    
    func getRegisteredUsers() -> [UserInfo]? {
        if let savedData = userDefaults.data(forKey: "UserDetailsList") {
            let decoder = JSONDecoder()
            if let decodedUsers = try? decoder.decode([UserInfo].self, from: savedData) {
                return decodedUsers
            }
        }
        return nil
    }
    
    func getUser(byEmail email: String) -> UserInfo? {
        let allUsers = getAllusers()
        return allUsers.first { $0.email == email }
    }
    
    func getAllusers()-> [UserInfo] {
        UserData.userArr.removeAll()
        if var data = userDefaults.data(forKey: "UserDetailsList") {
            print(data)
            let decoder = JSONDecoder()
            do {
                if let userdata = try? decoder.decode([UserInfo].self, from: data) {
                    UserData.userArr = userdata
                }
            }
            catch {
                print("decoding error arised")
            }
        }
        return  UserData.userArr
    }
    
}


extension UserService {
    
    func saveLoginDetails(loginDetails: LoginCredential) {
        print(loginDetails)
        let encoder = JSONEncoder()
        if let Details = try? encoder.encode(loginDetails) {
            userDefaults.set(Details, forKey: "LoginCredential")
        } else {
            print("Failed to encode LoginCredential")
        }
    }
    
    func removeLoginDetails() {
        userDefaults.removeObject(forKey: "LoginCredential")
        userDefaults.set(false, forKey: "isSigned")
    }

}

extension UserService : SessionManagerProtocol {}

protocol SessionManagerProtocol : LoginManagerProtocol, UserServiceProtocol {}
