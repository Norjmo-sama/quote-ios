//
//  Item.swift
//  QuoteGenerator
//
//  Created by Molly Norman on 1/27/26.
//

import Foundation
import SwiftData

final class Item: Codable {
    var author: String
    var title: String?
    var message: String
    
    
    init(author: String, title: String? = nil, message: String) {
        self.author = author
        self.title = title
        self.message = message
    }
}
