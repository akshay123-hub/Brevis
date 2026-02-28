//
//  HotKeyCategoryModel.swift
//  Brevis
//
//  Created by Akshay Kumar on 17/02/26.
//

import Foundation


struct HotKeyCategoryModel: Identifiable {
    let id = UUID()
    
    let name: String
    let hotKeyModel: [HotKeyModel]
}
