//
//  BackgroundView.swift
//  Greetings
//
//  Created by DuyLe on 7/11/26.
//

import SwiftUI

/// This is a background view which contains Linear Gradient
struct BackgroundView: View {
    var body: some View {
        LinearGradient(
            colors: [.myCyan, .myGreen, .myOrange],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

#Preview {
    BackgroundView()
}
