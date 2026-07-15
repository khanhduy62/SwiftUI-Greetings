//
//  BindingFlowExplanation.swift
//  Greetings
//
//  Created by DuyLe on 7/14/26.
//

import SwiftUI

/*
 📚 GIẢI THÍCH DATA FLOW VỚI @BINDING
 ======================================
 
 Khi đổi TextView từ @State sang @Binding, đây là những thay đổi cần thiết:
 
 1️⃣ DataItemModel (Model)
    ┌─────────────────────────┐
    │ struct DataItemModel    │
    │   let text              │
    │   var color ← mutable   │  ✅ Phải dùng 'var' để có thể thay đổi
    └─────────────────────────┘
 
 2️⃣ ContentView (Parent - Owner)
    ┌──────────────────────────────┐
    │ @State var messages: [...]   │  ✅ @State = Source of Truth
    │                              │
    │ MessagesView(                │
    │   messages: $messages  ←─┐   │  ✅ $ = Tạo Binding
    │ )                        │   │
    └──────────────────────────┼───┘
                               │
                               ↓ Pass Binding
 3️⃣ MessagesView (Child)       │
    ┌──────────────────────────┼───┐
    │ @Binding var messages    │   │  ✅ @Binding = Reference
    │                          │   │
    │ ForEach($messages) { $item   │  ✅ $ trên ForEach để lấy binding
    │   TextView(              │   │
    │     color: $item.color ←─┘   │  ✅ Pass binding xuống TextView
    │   )                          │
    │ }                            │
    └──────────────────────────────┘
                               ↓
 4️⃣ TextView (Grand Child)
    ┌──────────────────────────────┐
    │ @Binding var color           │  ✅ @Binding = có thể đọc & ghi
    │                              │
    │ .onTapGesture {              │
    │   color = .random()   ←──────┼─ Thay đổi ở đây...
    │ }                            │
    └──────────────────────────────┘
                               ↑
                               │
                               └─ ...cập nhật ở parent!
 
 
 📊 SO SÁNH TRƯỚC VÀ SAU:
 ========================
 
 ❌ TRƯỚC (với @State):
 ─────────────────────
 ContentView
   @State var messages = [...]
   ↓
 MessagesView
   let messages  ← Read-only
   ↓
 TextView
   @State var color  ← Mỗi TextView có state riêng
                       Color không sync với parent
 
 ✅ SAU (với @Binding):
 ──────────────────────
 ContentView
   @State var messages = [...]  ← Source of Truth
   ↓ $messages (binding)
 MessagesView
   @Binding var messages  ← Reference
   ↓ $item.color (binding)
 TextView
   @Binding var color  ← Reference
   Tap → thay đổi color → cập nhật lên parent!
 
 
 🎯 LỢI ÍCH CỦA @BINDING:
 ========================
 
 1. Parent có thể đọc giá trị hiện tại của color
 2. Parent có thể reset tất cả colors
 3. Color changes được sync across views
 4. Single source of truth (ContentView.messages)
 
 
 💡 KEY POINTS:
 ==============
 
 • $ operator tạo Binding từ @State
 • @Binding cho phép two-way communication
 • ForEach($array) để lấy binding cho từng element
 • Binding.constant() cho preview/read-only cases
 
*/

// MARK: - Demo thực tế với parent control

struct BindingFlowDemo: View {
    @State private var messages: [DataItemModel] = [
        DataItemModel(text: "Message 1", color: .red),
        DataItemModel(text: "Message 2", color: .green),
        DataItemModel(text: "Message 3", color: .blue),
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Parent View Controls")
                .font(.headline)
            
            // 🎨 Parent có thể xem tất cả colors
            HStack {
                Text("Current Colors:")
                ForEach(messages) { message in
                    Circle()
                        .fill(message.color)
                        .frame(width: 30, height: 30)
                }
            }
            
            Divider()
            
            // ✅ Pass binding xuống child
            ScrollView {
                MessagesView(messages: $messages)
            }
            
            Divider()
            
            // 🔄 Parent có thể reset tất cả colors
            HStack {
                Button("Reset Colors") {
                    withAnimation {
                        messages[0].color = .red
                        messages[1].color = .green
                        messages[2].color = .blue
                    }
                }
                .buttonStyle(.borderedProminent)
                
                Button("Random All") {
                    withAnimation {
                        for index in messages.indices {
                            messages[index].color = [.red, .green, .blue, .purple, .orange].randomElement()!
                        }
                    }
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
    }
}

#Preview("Binding Flow Demo") {
    BindingFlowDemo()
}
