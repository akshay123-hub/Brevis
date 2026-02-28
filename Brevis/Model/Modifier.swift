//
//  Modifier.swift
//  Brevis
//
//  Created by Akshay Kumar on 17/02/26.
//

import Foundation

enum Modifier: String, CaseIterable {
    case control = "^"
    case option = "⌥"
    case command = "⌘"
    case shift = "⇧"
    case enter = "⏎"
    case escape = "⎋"
    case globe = "🌐"
    
    var description: String {
        switch(self) {
            
        case .control:
            "ctrl"
        case .option:
            "alt/option"
        case .command:
            "command"
        case .shift:
            "shift"
        case .enter:
            "enter"
        case .escape:
            "escape"
        case .globe:
            "globe/fn"
        }
    }
}
