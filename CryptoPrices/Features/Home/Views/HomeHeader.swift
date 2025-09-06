//
//  HomeHeader.swift
//  CryptoPrices
//
//  Created by Nanda Win Kyu on 2025-09-06.
//

import SwiftUI

struct HomeHeader: View {
    let title: LocalizedStringKey
    let actionTitle: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        HStack {
            Text(title)

            Spacer()

            Button(action: action) {
                HStack {
                    Text(actionTitle)
                    Image(systemName: "arrow.forward")
                }
            }
            .buttonStyle(.borderless)
            .tint(.appPrimary)
        }
        .fontWeight(.medium)
        .padding()
    }
}
