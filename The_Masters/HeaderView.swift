//
//  HeaderView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Image("surfBanner")
               .resizable()
               .scaledToFit()
            Text("The Masters Pizza")
                .font(.custom("Georgia", size: 30, relativeTo: .title))
                .foregroundStyle(.regularMaterial)
                .fontWeight(.semibold)
        }
    }
}

#Preview {
    HeaderView()
}
