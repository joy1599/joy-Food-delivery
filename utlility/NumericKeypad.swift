import SwiftUI

struct NumericKeypad: View {
    @Binding var enterValue: [String]
    
    // Key definitions (number + letters)
    private let keys: [(number: String, letters: String?)] = [
        ("1", nil), ("2", "ABC"), ("3", "DEF"),
        ("4", "GHI"), ("5", "JKL"), ("6", "MNO"),
        ("7", "PQRS"), ("8", "TUV"), ("9", "WXYZ"),
        (".", nil), ("0", nil), ("⌫", nil)
    ]
    
    private var rows: [[(number: String, letters: String?)]] {
        stride(from: 0, to: keys.count, by: 3).map { start in
            Array(keys[start..<min(start+3, keys.count)])
        }
    }
    
    var body: some View {
        VStack(spacing: 10) { // vertical spacing between rows
            ForEach(rows.indices, id: \.self) { rowIndex in
                let row = rows[rowIndex]
                HStack(spacing: 10) { // small horizontal spacing between keys
                    ForEach(row.indices, id: \.self) { colIndex in
                        let key = row[colIndex]
                        Button(action: {
                            handleKeyPress(key.number)
                        }) {
                            VStack(spacing: 2) {
                                if key.number == "⌫" {
                                    Image(systemName: "delete.left.fill")
                                        .font(.system(size: 28))
                                        .foregroundColor(.black)
                                } else {
                                    Text(key.number)
                                        .font(.system(size: 28, weight: .medium))
                                        .foregroundColor(.black)
                                    
                                    if let letters = key.letters {
                                        Text(letters)
                                            .font(.caption2)
                                            .foregroundColor(.black)
                                            .tracking(1)
                                    } else {
                                        Text(" ")
                                            .font(.caption2)
                                    }
                                }
                            }
                            .frame(maxWidth: .infinity, minHeight: 70)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(12)
                        }
                    }
                }
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 5) // optional: small padding from edges
        .background(Color.white)
    }
    
    private func handleKeyPress(_ key: String) {
        switch key {
        case "⌫":
            if let lastFilledIndex = enterValue.lastIndex(where: { !$0.isEmpty }) {
                enterValue[lastFilledIndex] = ""
            }
        case ".":
            break
        default:
            if let firstEmptyIndex = enterValue.firstIndex(where: { $0.isEmpty }) {
                enterValue[firstEmptyIndex] = key
            }
        }
    }
}
