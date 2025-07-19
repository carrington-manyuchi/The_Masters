//
//  MenuRowView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct MenuRowView: View {
    
    var item: Int
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            if let image = UIImage(named: "\(item)_sm") {
                Image(uiImage: image )
                    .clipShape(Circle())
                    .padding(.trailing, -22)
                    .padding(.leading, 15)
            } else {
                Image("surfboard_sm")
            }
            VStack(alignment: .leading) {
                Text("Margherrita")
                RatingsView(rating: 4)
            }
            Spacer()
        }
    }
}

#Preview {
    MenuRowView(item: 2)
}
