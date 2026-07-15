//
//  LandScapeContentView.swift
//  Greetings
//
//  Created by DuyLe on 7/14/26.
//

import SwiftUI

struct LandScapeContentView: View {
    // MARK: - Properties
    @State var messages: [DataItemModel] = [  // ✅ Đổi thành @State var
        DataItemModel(text: "Greetings", color: .myPurple),
        DataItemModel(text: "Duy Le", color: Color("myOrange")),
        DataItemModel(text: "Horizontal", color: .myGray)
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
        HStack(spacing: 12) {
            // TitleView sẽ wrap content (không expand)
            TitleView(expandWidth: false)
            
            Spacer()
            
            // MessagesView sẽ chiếm phần width còn lại
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                    .accessibilityLabel("Globe icon")
                
                MessagesView(messages: $messages)  // ✅ Pass binding với $
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    LandScapeContentView()
}
