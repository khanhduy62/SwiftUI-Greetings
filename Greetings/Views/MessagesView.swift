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
    
    @State private var bgColor =
            Color(.sRGB, red: 0.98, green: 0.9, blue: 0.2)
    
    var body: some View {
        ZStack {
            bgColor.ignoresSafeArea()
            VStack (spacing: 12) {
                if #available(iOS 16.0, *) {
                    List() {
                        ForEach($messages) { $item in
                            TextView(text: item.text, color: $item.color) {  // ← Pass callback
                                print("Color: \(item.color)")
                                onTap?()
                            }
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                    }
                    .listStyle(.plain)
                    .scrollIndicators(.hidden)
                    .background(Color.clear)
                } else {
                    // Fallback on earlier versions
                }
                
                ColorPicker("Color Picker", selection: $bgColor)
            }.padding()
        }

    }
}

#Preview {
    MessagesView(messages: .constant([
        DataItemModel(text: "Preview 1", color: .blue),
        DataItemModel(text: "Preview 2", color: .green)
    ]))
}
