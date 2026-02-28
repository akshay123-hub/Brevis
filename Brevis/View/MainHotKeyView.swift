//
//  MainHotKeyView.swift
//  Brevis
//
//  Created by Akshay Kumar on 24/02/26.
//

import SwiftUI

struct MainHotKeyView: View {
    @State private var searchQuery = ""
    var vm = HotKeyCategoryViewModel()
    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.hotKeyCategoryModel) { category in
                    HotkeySectionView(hotkeyCategory: category.name, hotKeyModel: category.hotKeyModel, searchQuary: searchQuery )
                }
                
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Xcode Hotkeys")
            .searchable(text: $searchQuery, placement: .navigationBarDrawer, prompt: "Search here...")
            KeySymbolView()
                .background(Color.blue.opacity(0.1))
            
        }
    }
}

#Preview {
    MainHotKeyView()
}
