//
//  UserModule.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation

struct LoginCredential: Codable {
    let username, password: String
}

struct UserInfo: Codable {
    let id: UUID
    let email:String
    let name:String?
    let password:String
}

struct UserData{
    static var userArr = [UserInfo]()
}
