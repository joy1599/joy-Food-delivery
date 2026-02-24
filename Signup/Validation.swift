

import Foundation
import SwiftUI


struct Validation {
    
    func checkEmail(with email: String? = nil) -> String? {
        guard let email = email, !email.isEmpty else {
            return "Email cannot be empty"
        }
        
        let isValid = validateEmail(with: email)
        return isValid ? nil : "Please enter a valid email ID"
    }
    
    func validateEmail(with email: String?) -> Bool {
        guard let email = email else { return false }
        
        let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    func isPasswordValid(_ password: String?) -> Bool {
        guard let password = password else { return false }
        return password.count >= 8
        
    }
    
    
    
    
    struct ValidationView: View {
        @State private var showAlert = false
        @State private var alertMessage = "Something went wrong!"
        
        var body: some View {
            VStack {
                Button("Show Alert") {
                    showAlert = true
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Error"),
                    message: Text(alertMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
    
    struct TextModifier: ViewModifier {
        func body(content: Content) -> some View {
            content
                .font(.custom("Helvetica Neue", size: 20))
                .font(.title)
                .fontWeight(.semibold)
                .foregroundColor(.black)
                .padding(.leading, 15)
                .padding(.top, 15)
        }
    }
    
    
    struct ButtonModifier: ViewModifier {
        func body(content: Content) -> some View {
            content
                .tint(.black)
                .frame(width: 30, height: 28)
                .padding(.trailing, 5)
        }
    }
    
    
    struct CategoriesHeaderView: View {
        @Binding var show: Bool
        
        var body: some View {
            HStack {
                Text("Categories")
                    .modifier(TextModifier())
                
                Spacer()
                
                Button(action: {
                    show.toggle()
                }) {
                    Image("filter")
                    // .imageModifier()
                        .modifier(ButtonModifier())
                    
                }
            }
        }
    }
    
    struct LoadingView: View {
        var body: some View {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle())
                .scaleEffect(2)
            //            .padding(.top, screenHeight / 3)
            //            .padding(.leading, screenWidth / 2)
                .foregroundColor(.white)
        }
    }
}
