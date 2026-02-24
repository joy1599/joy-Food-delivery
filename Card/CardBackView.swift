//
//  CardBackView.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 16/02/26.
//

import SwiftUI

struct CardBackView: View {
    @ObservedObject var presenter: CardDetailsPresenter
    var body: some View {
        VStack {
            Rectangle()
                .fill(.black)
                .frame(maxWidth: .infinity, maxHeight: 22)
                .padding([.top],20)
            Spacer()
            HStack {
                 Text("\(presenter.cvv)")
                    .monospaced()
                    .frame(width: 100,height: 33,alignment: .leading)
                    .background(Color.white)
                    .foregroundStyle(Color.black)
                    .multilineTextAlignment(.center)
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                    .padding([.leading, .trailing,.bottom], 20)
                Spacer()
            }
        }.foregroundStyle(Color.white)
            .frame(height: 200)
            .background {
                LinearGradient(colors: [.orange, .gray], startPoint: .topLeading, endPoint: .bottomTrailing)
            }
            .clipShape(RoundedRectangle(cornerRadius: 25.0,style: .continuous))
     }
}
