//
//  OTPPresenter.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import SwiftUI
import Combine

class VerificationPresenter: ObservableObject {
    private let defaultOTP = "1234"
    
    @Published var enteredOTP: [String] = Array(repeating: "", count: 4)
    @Published var isOTPValid: Bool = false
    @Published var isVerified: Bool = UserDefaults.standard.bool(forKey: "isVerified")
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        $enteredOTP
            .map { $0.joined() }
            .map { $0 == self.defaultOTP }
            .assign(to: \.isOTPValid, on: self)
            .store(in: &cancellables)
    }
    
    func verifyOTP() {
        let otp = enteredOTP.joined()
        if otp == defaultOTP {
            UserDefaults.standard.set(true, forKey: "isVerified")
            isVerified = true // update published property
        }
    }
}
