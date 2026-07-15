//
//  DataItemModal.swift
//  Greetings
//
//  Created by DuyLe on 7/11/26.
//

import Foundation
import SwiftUI

struct DataItemModel: Identifiable {
    var id = UUID()
    
    let text: LocalizedStringKey
    var color: Color
}
