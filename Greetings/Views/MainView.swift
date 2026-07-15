//
//  MainView.swift
//  Greetings
//
//  Created by DuyLe on 7/14/26.
//

import SwiftUI

// Portrait = Compact width, regular height
// iPad = Regular width, regular height
struct MainView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    @Binding var language: String
    @Binding var layoutDirection: String
    
    var isPortraitPhone: Bool {
        horizontalSizeClass == .compact && verticalSizeClass == .regular
    }
    
    var isIPad: Bool {
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    var body: some View {
        LanguageOptionsView(language: $language, layoutDirection: $layoutDirection)
        if isPortraitPhone {
            ContentView()
        } else if isIPad {
            LandScapeContentView()
        } else {
            LandScapeContentView()
        }
    }
}

#Preview {
    MainView(language: .constant("en"), layoutDirection: .constant(LEFT_TO_RIGHT))
}
