import SwiftUI

struct OTPTextField: View {
    let numberOfFields: Int
    @Binding var enterValue: [String]
    @FocusState private var fieldFocus: Int?
    
    init(numberOfFields: Int, enterValue: Binding<[String]>) {
        self.numberOfFields = numberOfFields
        self._enterValue = enterValue
    }
    
    var body: some View {
        HStack(spacing: 10) {
            ForEach(0..<numberOfFields, id: \.self) { index in
                ZStack {
                    // Background color: yellow if filled, clear otherwise
                    RoundedRectangle(cornerRadius: 10)
                        .fill(enterValue[index].isEmpty ? Color.clear : Color.yellow)
                        .frame(width: 70, height: 70)
                    
                    // Border
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 1)
                        .frame(width: 70, height: 70)
                    
                    // Text or underscore
                    Text(enterValue[index].isEmpty ? "_" : enterValue[index])
                        .font(.system(size: enterValue[index].isEmpty ? 36 : 22)) 
                        .foregroundColor(enterValue[index].isEmpty ? Color.orange : Color.black)
                }
                .overlay(
                    // Hidden TextField to receive input
                    TextField("", text: $enterValue[index])
                        .keyboardType(.numberPad)
                        //.keyboardType(.phonePad)
                        //.keyboardType(.default)
                        .textContentType(.oneTimeCode)
                        .foregroundColor(.clear) // hide actual text
                        .accentColor(.clear)     // hide cursor
                        .focused($fieldFocus, equals: index)
                        .onChange(of: enterValue[index]) { newValue in
                            if newValue.count > 1 {
                                // Keep only the last character
                                enterValue[index] = String(newValue.suffix(1))
                            }
                            
                            // Move focus automatically
                            if !newValue.isEmpty {
                                if index < numberOfFields - 1 {
                                    fieldFocus = index + 1
                                } else {
                                    fieldFocus = nil
                                }
                            } else {
                                if index > 0 {
                                    fieldFocus = index - 1
                                }
                            }
                        }
                        .frame(width: 70, height: 70)
                        .opacity(0) // invisible but still interactive
                )
            }
        }
       // .navigationBarBackButtonHidden()
    }
}
