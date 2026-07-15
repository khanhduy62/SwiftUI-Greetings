//
//  ContentView.swift
//  Greetings
//
//  Created by DuyLe on 7/9/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - Properties
    @State var messages: [DataItemModel] = [  // ✅ Đổi thành @State var
        DataItemModel(text: "Greetings", color: .myPurple),
        DataItemModel(text: "Duy Le", color: Color("myOrange")),
        DataItemModel(text: "Hello there", color: .myGray)
    ]
    
    // MARK: - Body
    var body: some View {
        ZStack {
            BackgroundView()
            contentStack
                .padding()
        }
    }
    
    // MARK: - View Components
    private var contentStack: some View {
        VStack(spacing: 12) {
            TitleView()
            
            Spacer()
            
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
                .accessibilityLabel("Globe icon")
            
            MessagesView(messages: $messages) {
                print("ContentView - color: \(messages[0].color) | \(messages[0].text)")
            }
        }
    }
}

// MARK: - Preview
#Preview("Default") {
    ContentView()
}

#Preview("Dark Mode") {
    ContentView()
        .preferredColorScheme(.dark)
}

#Preview("Light Mode") {
    ContentView()
        .preferredColorScheme(.light)
}
