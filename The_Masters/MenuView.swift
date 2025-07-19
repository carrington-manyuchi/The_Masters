//
//  MenuView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
        ScrollView {
            ForEach(1...25, id: \.self) { item in
                MenuRowView(item: item)
            }
        }
    }
}

#Preview {
    MenuView()
}
