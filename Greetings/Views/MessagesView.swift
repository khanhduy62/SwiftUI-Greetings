//
//  MessagesView.swift
//  Greetings
//
//  Created by DuyLe on 7/11/26.
//

import SwiftUI

struct MessagesView: View {
    @Binding var messages: [DataItemModel]
    var onTap: (() -> Void)?
    
    var body: some View {
        ForEach($messages) { $item in
            TextView(text: item.text, color: $item.color) {  // ← Pass callback
                print("Color: \(item.color)")
                onTap?()
            }
        }

    }
}

#Preview {
    MessagesView(messages: .constant([
        DataItemModel(text: "Preview 1", color: .blue),
        DataItemModel(text: "Preview 2", color: .green)
    ]))
}
