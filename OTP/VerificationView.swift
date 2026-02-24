import SwiftUI

struct VerificationView: View {
    private var router: OTPRouter
    @StateObject private var presenter = VerificationPresenter()
    @State private var enterValue: [String] = Array(repeating: "", count: 4)
    
    init(router: OTPRouter) {
        self.router = .init()
    }
    
    private var isButtonDisabled: Bool {
        presenter.enteredOTP.contains { $0.isEmpty } || !presenter.isOTPValid
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Top Header
            ZStack {
                Color.orange
                    .clipShape(RoundedCorners(tl: 0, tr: 0, bl: 20, br: 20))
                    .edgesIgnoringSafeArea(.top)
                Text("Verification")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.bottom,60)
            }
            .frame(maxWidth: .infinity, maxHeight: 200)
            
            VStack(spacing: 25){
                OTPTextField(numberOfFields: 4, enterValue: $presenter.enteredOTP)
                
                NavigationLink(
                    destination: router.navigateToDashboardView(),
                    isActive: $presenter.isVerified,
                    label: {
                        Text("Sign Up")
                            .frame(width: 250, height: 50)
                            .background(isButtonDisabled ? Color.gray : Color.orange)
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                            .cornerRadius(8)
                            .opacity(isButtonDisabled ? 0.5 : 1)
                    }
                )
                .disabled(isButtonDisabled)
                .simultaneousGesture(
                    TapGesture().onEnded {
                        presenter.verifyOTP()   // 👈 CALLING HERE
                    }
                )
            }
            .padding(.vertical, 20)
            .frame(maxWidth: .infinity)
            .background(Color.white)
            
            Spacer()
            
            // Numeric keypad pinned at bottom with zero horizontal padding
            NumericKeypad(enterValue: $presenter.enteredOTP)
                .frame(maxHeight: 300) // adjust height for full keypad
                .edgesIgnoringSafeArea(.bottom)
        }
        .edgesIgnoringSafeArea(.bottom) // So keypad touches bottom edge
    }
}
#Preview {
    VerificationView(router: .init())
}
