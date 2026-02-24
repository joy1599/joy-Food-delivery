import SwiftUI
import WebKit

struct AboutView: View {
    @State private var showTerms = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("About This App")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(Color(.orange))
                
                Text("""
                     This app is designed to provide the best user experience for our customers. Our goal is to make your interactions simple, fast, and enjoyable.
                     
                     Key features include:
                     - Easy navigation
                     - Secure data handling
                     - Offline functionality
                     - Regular updates
                     """)
                
                Text("Contact Us")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(Color(.orange))
                
                Text("""
If you have questions or feedback, reach out at:
support@example.com
""")
    
                
                Divider()
                
                // Terms & Conditions Button
                Button(action: {
                    showTerms.toggle()
                }) {
                    HStack {
                        Image(systemName: "doc.text")
                            .foregroundStyle(Color.orange)
                        Text("Terms & Conditions")
                            .bold()
                            .foregroundColor(Color(.orange))
                        Spacer()
                    }
                    .padding()
                    .background(Color.orange.opacity(0.2))
                    .cornerRadius(8)
                }
                .sheet(isPresented: $showTerms) {
                    TermsWebView()
                }
            }
            .padding()
        }
        //.navigationTitle("About")
    }
}

struct TermsWebView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            WebView(url: URL(string: "https://www.termsfeed.com/live/8ff09ab4-b9b0-417d-a30f-c2fc71e25e16")!)
                .navigationTitle("Terms & Conditions")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            dismiss()
                        }
                        .background(Color.orange)
                        
                    }
                }
        }
    }
}
