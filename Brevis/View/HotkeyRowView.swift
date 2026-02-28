//
//  HotkeyRowView.swift
//  Brevis
//
//  Created by Akshay Kumar on 24/02/26.
//

import SwiftUI

struct HotkeyRowView: View {
    let hotkeyModel: HotKeyModel
    let searchQuery: String
    
    let font: Font = .body
    let fontSecondry: Font = .headline
    let fontWeight: Font.Weight = .regular
    
    var charFound: Bool {
        searchQuery.count == 1 &&
        hotkeyModel.text.lowercased() == searchQuery.lowercased()
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                if charFound {
                    Text("🔵")
                        .font(font)
                }
                Text(hotkeyModel.description)
                    .font(font)
                    .fontWeight(fontWeight)
            }
            Text(hotkeyModel.character.capitalized)
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(charFound ? .blue : .black)
        
    }
}

#Preview {
    Form {
        HotkeyRowView(hotkeyModel: HotKeyModel(modifier: [.command], text: "build", character: "B"), searchQuery: "B")
        HotkeyRowView(hotkeyModel: HotKeyModel(modifier: [.command], text: "Run", character: "R"), searchQuery: "")
    }
}
