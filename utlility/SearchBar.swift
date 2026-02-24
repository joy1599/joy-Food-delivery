//
//  SearchBar.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 12/02/26.
//

import Foundation
import SwiftUI
struct SearchBar: View {
    @Binding  var text: String
    var scheme: ColorScheme
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.yellow)
                .padding(.leading, 8)
            ZStack(alignment: .leading) {
                if text.isEmpty {
                    Text("Search")
                        .foregroundColor(scheme == .dark ? .white : .black)
                        .padding(.leading, 8)
                }
                TextField("", text: $text)
                    .foregroundColor(scheme == .dark ? .black : .white)
                    .padding(10)
                    .background(Color.clear)
                    .cornerRadius(8)
                    .tint(.white)
            }
            .padding(3)
            .background(Color.clear)
            .cornerRadius(8)
            .tint(.white)
            
            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(scheme == .dark ? Color.black : Color.white)
                }
                .padding(.trailing, 8)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 8)
                .stroke(scheme == .dark ? Color.black : Color.yellow, lineWidth: 1.2)
        )
        .padding(.horizontal, 8)
        .padding(.vertical, 2)
    }
    
}
