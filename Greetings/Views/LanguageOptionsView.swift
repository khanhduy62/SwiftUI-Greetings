//
//  LanguageOptionsView.swift
//  Greetings
//
//  Created by DuyLe on 7/14/26.
//

import SwiftUI

struct LanguageOptionsTapView: View {
    @Binding var language: String
    @Binding var layoutDirection: String
    
    
    var body: some View {
        Menu {
            Button("English", action: {
                language = "en"
                layoutDirection = LEFT_TO_RIGHT
            })
            
            Button("Vietnamese", action: {
                language = "vi"
                layoutDirection = LEFT_TO_RIGHT
            })
        } label: {
            Image(systemName: "gearshape.fill")
        }
    }
}

struct LanguageOptionsView: View {
    @Binding var language: String
    @Binding var layoutDirection: String
    
    
    var body: some View {
        Image(systemName: "gearshape.fill")
            .contextMenu(menuItems: {
                Button("English", action: {
                    language = "en"
                    layoutDirection = LEFT_TO_RIGHT
                })
                
                Button("Vietnamese", action: {
                    language = "vi"
                    layoutDirection = LEFT_TO_RIGHT
                })
            })
    }
}

#Preview {
    LanguageOptionsView(language: .constant("en"), layoutDirection: .constant(LEFT_TO_RIGHT))
}
