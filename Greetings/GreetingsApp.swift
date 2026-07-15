//
//  GreetingsApp.swift
//  Greetings
//
//  Created by DuyLe on 7/9/26.
//

import SwiftUI

@main
struct GreetingsApp: App {
//    @State private var language: String = "en"
//    @State var layoutDirection: String = LEFT_TO_RIGHT
    
    /// App Storage
    @AppStorage("language") private var language: String = "en"
    @AppStorage("layoutDirection") private var layoutDirection: String = LEFT_TO_RIGHT
    
    var body: some Scene {
        WindowGroup {
            MainView(language: $language, layoutDirection: $layoutDirection)
                .environment(\.locale, Locale(identifier: language))
            Button("click here", action: {
                print(language)
            })
        }
    }
}
