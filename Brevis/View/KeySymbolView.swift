//
//  KeySymbolView.swift
//  Brevis
//
//  Created by Akshay Kumar on 24/02/26.
//

import SwiftUI

struct KeySymbolView: View {
    let midIndex = Modifier.allCases.count / 2 + 1
    var body: some View {
        HStack(alignment: .top) {
            KeySymbolViewColumn(lowerIndex: 0, highIndex: midIndex)
            KeySymbolViewColumn(lowerIndex: midIndex, highIndex: Modifier.allCases.count)
        }

    }
}

struct KeySymbolViewColumn: View {
    let lowerIndex: Int
    let highIndex: Int
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(lowerIndex..<highIndex, id: \.self) { i in
                KeySymbolViewRow(modifier: Modifier.allCases[i])
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct KeySymbolViewRow: View {
    let modifier: Modifier
    var body: some View {
        VStack {
            Text("\(modifier.rawValue) = \(modifier.description)")
        }
    }
}
#Preview {
    KeySymbolView()
}
