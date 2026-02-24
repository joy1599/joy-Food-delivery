//
//  CustomViews.swift
//  Food Delivery Project
//
//  Created by Joy Prasanna on 13/02/26.
//
import SwiftUI

struct CustomButtonView: View {
    var buttonText: String
    var height: CGFloat
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 5)
                .foregroundColor(.orange)
            Text(buttonText ?? "ok").bold()
                .font(.custom("Helvetica Neue", size: 22))
                .font(.headline)
                .foregroundColor(.white)
                .padding([.vertical], 15)
        }.frame(width: 200, height: 35)
    }
}

struct AddtoCartView: View {
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 5)
                .foregroundColor(.orange)
            Text("Add to Cart").bold()
                .font(.custom("Helvetica Neue", size: 17))
                .font(.headline)
                .foregroundColor(.white)
                .padding([.vertical], 10)
                .padding([.horizontal], 10)
        } .frame(height: 25)
    }
}


struct BackButtonView: View {
    var color: Color
    @Environment(\.dismiss)
    var dismiss
    var body: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "chevron.backward")
                .frame(width: 20, height: 20)
                .foregroundColor(color)
        }.frame(width: 40, height: 40)
            .foregroundColor(color)
    }
}


struct CardShineOverlay: View {
    var cornerRadius: CGFloat = 20
    
    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(
                LinearGradient(
                    gradient: Gradient(stops: [
                        .init(color: Color.white.opacity(0.4), location: 0.0),
                        .init(color: Color.white.opacity(0.1), location: 0.3),
                        .init(color: Color.white.opacity(0.02), location: 0.4),
                        .init(color: Color.clear, location: 0.6),
                        .init(color: Color.white.opacity(0.15), location: 0.9),
                        .init(color: Color.white.opacity(0.4), location: 1.0)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .rotationEffect(.degrees(-20))
            .blur(radius: 10)
            .mask(
                RoundedRectangle(cornerRadius: cornerRadius)
            )
    }
}
struct RoundedCorners: Shape {
    var tl: CGFloat = 0
    var tr: CGFloat = 0
    var bl: CGFloat = 0
    var br: CGFloat = 0
    
    func path(in rect: CGRect) -> Path {
        var path = Path()

        let w = rect.size.width
        let h = rect.size.height

        let tr = min(min(self.tr, h/2), w/2)
        let tl = min(min(self.tl, h/2), w/2)
        let bl = min(min(self.bl, h/2), w/2)
        let br = min(min(self.br, h/2), w/2)

        path.move(to: CGPoint(x: w / 2.0, y: 0))
        path.addLine(to: CGPoint(x: w - tr, y: 0))
        path.addArc(center: CGPoint(x: w - tr, y: tr), radius: tr,
                    startAngle: Angle(degrees: -90), endAngle: Angle(degrees: 0), clockwise: false)

        path.addLine(to: CGPoint(x: w, y: h - br))
        path.addArc(center: CGPoint(x: w - br, y: h - br), radius: br,
                    startAngle: Angle(degrees: 0), endAngle: Angle(degrees: 90), clockwise: false)

        path.addLine(to: CGPoint(x: bl, y: h))
        path.addArc(center: CGPoint(x: bl, y: h - bl), radius: bl,
                    startAngle: Angle(degrees: 90), endAngle: Angle(degrees: 180), clockwise: false)

        path.addLine(to: CGPoint(x: 0, y: tl))
        path.addArc(center: CGPoint(x: tl, y: tl), radius: tl,
                    startAngle: Angle(degrees: 180), endAngle: Angle(degrees: 270), clockwise: false)

        path.closeSubpath()

        return path
    }
}

struct BottomCurvedRectangle: Shape {
    func path(in rect: CGRect) -> Path {
        
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0)) // Start at the top-left corner
        path.addLine(to: CGPoint(x: rect.width, y: 0))// Top edge
        path.addLine(to: CGPoint(x: rect.width, y: rect.height - 20)) // Adjust the curvedepth
        path.addQuadCurve(
            to: CGPoint(x: rect.width - 20, y: rect.height),
            control: CGPoint(x: rect.width, y: rect.height)
        )
        path.addLine(to: CGPoint(x: 20, y: rect.height)) // Bottom edge
        path.addQuadCurve(
            to: CGPoint(x: 0, y: rect.height - 20),
            control: CGPoint(x: 0, y: rect.height)
        )
        path.addLine(to: CGPoint(x: 0, y: 0))
        path.closeSubpath()
        
        return path
    }
}

//struct ThemeBackgroundView<Content: View>: View {
//    let content: Content
//    
//    init(@ViewBuilder content: () -> Content) {
//        self.content = content()
//    }
//    
//    var body: some View {
//        ZStack {
//            gradientBackground()
//            content
//        }
//    }
//}
//
//struct ThemeBackground<Content: View>: View {
//    let content: Content
//    
//    init(@ViewBuilder content: () -> Content) {
//        self.content = content()
//    }
//    
//    var body: some View {
//        ZStack {
//            LinearGradient(
//                gradient: Gradient(colors: [
//                    Color(red: 166/255, green: 74/255, blue: 189/255),
//                    Color(red: 95/255, green: 68/255, blue: 146/255),
//                    Color(red: 43/255, green: 31/255, blue: 76/255)]),
//                startPoint: .topLeading,
//                endPoint: .bottomTrailing
//            )
//            .edgesIgnoringSafeArea(.all)
//            content
//        }
//    }
//}
//extension View {
//    func gradientBackground() -> some View {
//        self.modifier(GradientBackgroundView())
//    }
//}
