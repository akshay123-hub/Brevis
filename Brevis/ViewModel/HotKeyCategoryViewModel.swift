//
//  HotKeyCategoryViewModel.swift
//  Brevis
//
//  Created by Akshay Kumar on 23/02/26.
//

import Foundation

@Observable
class HotKeyCategoryViewModel {
    var hotKeyCategoryModel: [HotKeyCategoryModel] = []
    
    init() {
        let productCategory: HotKeyCategoryModel = .init(
            name: "Product",
            hotKeyModel: [
                .init(
                modifier: [.command],
                text: "B",
                character: "Build"
                ),
                .init(
                modifier: [.command],
                text: "r",
                character: "Run"
                ),
                .init(
                modifier: [.command],
                text: ".",
                character: "stop"
                ),
                .init(
                    modifier: [.command, .shift],
                text: "K",
                character: "Clean Build Folder"
                )
            ]
        )
        
        let schemeCategory: HotKeyCategoryModel = .init(
            name: "Scheme",
            hotKeyModel: [
                .init(
                modifier: [.command],
                text: "0",
                character: "Choose scheme"
                ),
                .init(
                modifier: [.command],
                text: "<",
                character: "Edit scheme"
                )
            ]
        )
        
        let hideOrShowPanelsCategory: HotKeyCategoryModel = .init(name: "Hide or Show Panels", hotKeyModel: [
            .init(
                modifier: [.command],
                text: "0",
                character: "Show/Hide Navigator (Left panel)"
            ),
            .init(
                modifier: [.option, .shift],
                text: "0",
                character: "Show/Hide Utilities (Right panel)"
            ),
            .init(
                modifier: [.shift],
                text: "Y",
                character: "Show/Hide the Debug area"
            ),
            .init(
                modifier: [
                    .command,
                    .option
                ],
                text: "⏎",
                character: "Show/Hide Canvas"
            ),
        ])
        
        let navigationCategory: HotKeyCategoryModel = .init(
            name: "Navigation",
            hotKeyModel: [
                .init(
                    modifier: [.command],
                    text: "1",
                    character: "Project"
                ),
                .init(
                    modifier: [.command],
                    text: "2",
                    character: "Source control"
                ),
                .init(
                    modifier: [.command],
                    text: "3",
                    character: "bookmarks"
                ),
                .init(
                    modifier: [.command],
                    text: "4",
                    character: "find"
                ),
                .init(
                    modifier: [.command],
                    text: "5",
                    character: "Issues"
                ),
                .init(
                    modifier: [.command],
                    text: "6",
                    character: "Tests"
                ),
                .init(
                    modifier: [.command],
                    text: "7",
                    character: "Debug"
                ),
                .init(
                    modifier: [.command],
                    text: "8",
                    character: "Breakpoints"
                ),
                .init(
                    modifier: [.command],
                    text: "9",
                    character: "Reports"
                ),
            ]
        )
        let inspectorCategory: HotKeyCategoryModel = .init(name: "Inspector", hotKeyModel: [
            .init(modifier: [.option, .command], text: "1", character: "File"),
            .init(modifier: [.option, .command], text: "2", character: "History"),
            .init(modifier: [.option, .command], text: "3", character: "Quick Help"),
            .init(modifier: [.option, .command], text: "4", character: "Show Inspector"),
        ])
        let structureCategory: HotKeyCategoryModel = .init(name: "Structure", hotKeyModel: [
            .init(modifier: [.command], text: "/", character: "Toggle comment/uncomment"),
            .init(modifier: [.control], text: "I", character: "Re-indent selected code"),
            .init(modifier: [.control], text: "M", character: "Format multiple lines"),
            .init(modifier: [.command, .shift], text: "[", character: "Shift Left"),
            .init(modifier: [.command, .shift], text: "]", character: "Shift Right"),
        ])
        let editingCategory: HotKeyCategoryModel = .init(name: "Editing", hotKeyModel: [
            .init(modifier: [.command], text: "C", character: "Copy"),
            .init(modifier: [.command], text: "V", character: "Paste"),
            .init(modifier: [.command, .shift, .option], text: "V", character: "Paste and Preserve Formatting"),            .init(modifier: [.command], text: "D", character: "Duplicate"),
        ])
        let miscCategory: HotKeyCategoryModel = .init(name: "Miscellaneous", hotKeyModel: [
            .init(modifier: [.command, .shift], text: "A", character: "Quick actions"),
            .init(modifier: [.shift, .control], text: "🖱️", character: "Create a new cursor on every click"),
            .init(modifier: [.shift, .control, .command], text: "M", character: "Minimap"),
            .init(modifier: [.globe], text: "E", character: "Emojis"),
        ])
        let debuggingCategory: HotKeyCategoryModel = .init(name: "Debugging", hotKeyModel: [
            .init(modifier: [.command], text: "\\", character: "Comment out"),
            .init(modifier: [.control, .option, .command], text: "F", character: "Fix all in scope"),
        ])
        let fileMenuCommandsCategory: HotKeyCategoryModel = .init(name: "File menu commands", hotKeyModel: [
            .init(modifier: [.command], text: "N", character: "New File"),
            .init(modifier: [.command, .option], text: "N", character: "New Group"),
        ])
        let sourceControlCategory: HotKeyCategoryModel = .init(name: "Source Control", hotKeyModel: [
            .init(modifier: [.command], text: "9", character: "Open the Source Control Navigator"),
            .init(modifier: [.command, .option], text: "C", character: "Commit changes"),
        ])
        
        hotKeyCategoryModel = [
            productCategory,
            schemeCategory,
            hideOrShowPanelsCategory,
            navigationCategory,
            inspectorCategory,
            structureCategory,
            editingCategory,
            miscCategory,
            debuggingCategory,
            fileMenuCommandsCategory,
            sourceControlCategory
        ]
    }
}
