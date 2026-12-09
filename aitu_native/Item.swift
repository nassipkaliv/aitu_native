//
//  Item.swift
//  aitu_native
//
//  Created by Yernur Nassipkali on 09.12.2026.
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
