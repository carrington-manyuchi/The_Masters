//
//  HeaderView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        ZStack {
            Image("surfBanner")
                .resizable()
                .scaledToFit()
            Text("The Masters Pizza")
                .background()
        }
    }
}

#Preview {
    HeaderView()
}
