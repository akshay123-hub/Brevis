//
//  HotKeyModel.swift
//  Brevis
//
//  Created by Akshay Kumar on 17/02/26.
//

import Foundation



struct HotKeyModel: Identifiable {
    let id = UUID()
    let modifier: [Modifier]
    let text: String
    let character: String
    var description: String {
        var result = ""
        for modefy in modifier {
            result += modefy.rawValue
        }
        result += " \(text.capitalized)"
        return result
    }
    
}
