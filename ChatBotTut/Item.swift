//
//  Item.swift
//  ChatBotTut
//
//  Created by Terrance Griffith on 6/14/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
