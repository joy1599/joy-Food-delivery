//
//  SigninView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 17/02/26.
//

import SwiftUI

struct SigninView: View {
    
    @ObservedObject var presenter: SigninPresenter
    private var router: SigninRouter
    init(router: SigninRouter, presenter: SigninPresenter) {
        self.router = router
        self.presenter = presenter
    }
    
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                ZStack {
                    Color.orange
                        .clipShape(RoundedCorners(tl: 0, tr: 0, bl: 20, br: 20))
                        .edgesIgnoringSafeArea(.top)
                    VStack {
                        Text("Welcome Back")
                            .foregroundColor(.white)
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Sign In")
                            .foregroundColor(.white)
                            .font(.title)
                            .fontWeight(.bold)
                    }
                    
                    .padding(.bottom,15)
                }
                .frame(maxWidth: .infinity, maxHeight: 70)
                
                // MARK: - Email & Password Fields
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 5){
                        Text(StringConstant.emailAddress)
                            .padding(.horizontal)
                            .padding(8)
                        TextField(StringConstant.enterEmailAddress, text: $presenter.email)
                        //.keyboardType(.phonePad)
                            .padding(8)
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.orange, lineWidth: 1))
                        
                            .padding(.horizontal)
                        
                        // Password Field
                        
                        Text(StringConstant.password)
                            .padding(.horizontal)
                            .padding(8)
                        HStack() {
                            if presenter.isPasswordVisible {
                                TextField("Enter Password", text: $presenter.password)
                                    .padding(8)
                            } else {
                                SecureField("Enter Password", text: $presenter.password)
                                    .padding(8)
                            }
                            Button(action: {
                                presenter.isPasswordVisible.toggle()
                            }) {
                                Image(systemName: presenter.isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.orange, lineWidth: 1))
                        .padding(.horizontal)
                        
                    }
                }
                
                
                
                
                .padding(.top,50)
                .padding(.horizontal, 20)
                
                // MARK: - Error Message
                if let error = presenter.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                }
                
                // MARK: - Sign In Button
                Button(action: {
                    presenter.signIn()
                }) {
                    Text(StringConstant.signIn)
                        .frame(width: 250, height: 50)
                        .background(Color.orange)
                        .foregroundStyle(Color.white)
                        .fontWeight(.bold)
                        .cornerRadius(15)
                }
                .padding(.horizontal)
                .navigationDestination(isPresented: $presenter.navigateToDashboard) {
                    router.navigateToDashboardView()
                }
                
                Spacer()
                HStack {
                    Text(StringConstant.dontHaveAccount)
                        .foregroundColor(.black)
                        .font(.headline)
                    NavigationLink(
                        destination: { router.navigateToSignUpView() },
                        label: {
                            Text(StringConstant.signUp)
                                .foregroundColor(.orange)
                                .fontWeight(.semibold)
                        }
                    )
                }
                .padding(.bottom, 50)
                
            }
            
            
        }
    }
}

