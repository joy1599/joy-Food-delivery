//
//  SignUpView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 06/02/26.
//


import SwiftUI
struct SignUpView: View {
    
    @ObservedObject var presenter: SignUpPresenter
    private var router: SignUpRouter
    init(router: SignUpRouter, presenter: SignUpPresenter) {
        self.router = router
        self.presenter = presenter
    }
    
    var body: some View {
        VStack(spacing: 30) {
            ZStack {
                Color.orange
                    .clipShape(RoundedCorners(tl: 0, tr: 0, bl: 20, br: 20))
                    .edgesIgnoringSafeArea(.top)
                VStack {
                    Text("Delivery Food")
                        .foregroundColor(.white)
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.top,30)
                    Text("Sign Up")
                        .foregroundColor(.white)
                        .font(.title)
                        .fontWeight(.bold)
                }
                
                .padding(.bottom,15)
            }
           // .padding(.top,50)
            .frame(maxWidth: .infinity, maxHeight: 150)
            ScrollView {
                VStack(spacing: 25) {
                    VStack(alignment: .leading, spacing: 5) {
                        
                        Text(StringConstant.name)
                            .padding(.horizontal)
                            .padding(8)
                            .padding(.top,10)
                        TextField(StringConstant.enterName, text: $presenter.name)
                            .padding(8)
                        
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.orange, lineWidth: 1))
                        
                            .padding(.horizontal)
                        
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
                    
                    .padding(.horizontal)
                    
                    // Toggle and Validation Message
                    // remembering password and show/hide
                    HStack {
                        Toggle("", isOn: $presenter.isToggleOn)
                            .tint(Color.orange)
                            .onChange(of: presenter.isToggleOn) { _, newValue in
                                presenter.validateToggle(isOn: newValue)
                            }
                            .labelsHidden()
                        Text("Remember Password")
                            .font(.body)
                    }
                    .padding(.horizontal)
                    Text(presenter.errorMessage ?? "")
                        .foregroundColor(.red)
                        .font(.footnote)
                    
                    // Sign-Up Button
                    Button(action: {
                        presenter.signUp()
//                        presenter.signUp(name:presenter.name, emailAddress: presenter.email,/*phoneNumber: presenter.phoneNumber,*/ password: presenter.password)
                    }) {
                        Text(StringConstant.signUp)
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
                    NavigationLink(
                        destination: { router.navigateToVerificationView() },
                        label: {
                            Text(StringConstant.loginInsteadOTP)
                                .foregroundColor(.black)
                                .fontWeight(.semibold)
                        }
                    )
                }
                HStack {
                    Text(StringConstant.haveAccount)
                        .foregroundColor(.black)
                        .font(.headline)
                    NavigationLink(
                        destination: { router.navigateToSigninView() },
                        label: {
                            Text(StringConstant.signIn)
                                .foregroundColor(.orange)
                                .fontWeight(.semibold)
                        }
                        )
                }.padding(.top, 40)
                
                }

                Spacer()
            }
           .navigationBarBackButtonHidden()
            .edgesIgnoringSafeArea(.top)
            
        }
    }

//#Preview {
//    SignUpView(router: .init(), presenter: SignUpPresenter(signupValidation: SignupValidation()))
//}




//#Preview {
//    SignUpView()
//}
