//
//  HotkeySectionView.swift
//  Brevis
//
//  Created by Akshay Kumar on 24/02/26.
//

import SwiftUI

struct HotkeySectionView: View {
    let hotkeyCategory: String
    let textColor: Color = .red
    let hotKeyModel: [HotKeyModel]
    let fontWeight: Font.Weight = .semibold
    let searchQuary: String
    
//    MARK: - TODO filter Accordingly 'searchQuery'
    var filterHotkeyModel: [HotKeyModel] {
        if searchQuary.isEmpty || searchQuary.count < 1 {
            return hotKeyModel
        } else {
            return hotKeyModel.filter({$0.character.lowercased().contains(searchQuary.lowercased())})
        }
    }
    var body: some View {
        if !filterHotkeyModel.isEmpty {
            Section {
    //            MARK: - HotKey Row
                ForEach(filterHotkeyModel) { rowModel in
                    HotkeyRowView(hotkeyModel: rowModel, searchQuery: searchQuary)
                }
            } header: {
    //            MARK: - Hotkey header
                Text(hotkeyCategory)
                    .fontWeight(fontWeight)
                    .foregroundStyle(textColor)
                 
            }
        }

        
    }
}

#Preview {
//    HotkeySectionView(hotkeyCategory: "Build")
}
