//
//  TitleView.swift
//  Greetings
//
//  Created by DuyLe on 7/11/26.
//

import SwiftUI

struct TitleView: View {
    let lineWidth = 15.0
    let diameter = 70.0
    var expandWidth: Bool = true  // Control whether to expand full width
    
    @State private var isRotated = false
    
    private var angle: Double {
        isRotated ? 180.0 : 0
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("Greetings").fontWeight(.bold).font(.largeTitle)
                Text("Explore iOS Swift")
            }
            .frame(maxWidth: expandWidth ? .infinity : nil, alignment: .leading)
            
            Circle()
                .strokeBorder(AngularGradient(colors: [.red, .green, .blue], center: .center, angle: .degrees(-90)), lineWidth: lineWidth)
                .frame(width: diameter, height: diameter)
                .onTapGesture {
                    withAnimation {
                        isRotated.toggle()
                    }
                }
                .rotationEffect(Angle(degrees: angle))
                
        }
    }
}

#Preview {
    VStack {
        TitleView()
        
        Spacer()
    }.padding()
    
}
