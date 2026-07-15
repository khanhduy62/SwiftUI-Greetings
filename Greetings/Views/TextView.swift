//
//  TextView.swift
//  Greetings
//
//  Created by DuyLe on 7/11/26.
//

import SwiftUI

struct TextView: View {
    @State var text: LocalizedStringKey
    @Binding var color: Color
    @State private var isClicked: Bool = false
    var onTap: (() -> Void)?
    
    let colors: [Color] = [
        .red,
        .green,
        .blue,
        .yellow,
        .purple,
        Color(red: 0.5, green: 0, blue: 0.5),
        Color(red: 0, green: 0.5, blue: 0.5),
        Color(red: 0.5, green: 0.5, blue: 0),
    ]
    var body: some View {
        Text(text)
            .font(.largeTitle)
            .fontWeight(.heavy)
            .foregroundStyle(.white)
            .padding()
            .background(color.opacity(0.7))
            .cornerRadius(20)
            .shadow(
                color: .green,
                radius: 5,
                x: 5,
                y: 5
            )
            .onTapGesture {
                // Randomly change color
                withAnimation(.easeInOut) {
                    color = colors.randomElement() ?? .red
                }
                
                isClicked = !isClicked
                
                onTap?()
            }
            .rotationEffect(.degrees(isClicked ? 90 : 0))
    }
}

#Preview {
    VStack(spacing: 12) {
        TextView(text: "Duy Le", color: .constant(.blue))
    }
}
