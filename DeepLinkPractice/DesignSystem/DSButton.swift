//
//  DSButton.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 24/02/26.
//

import SwiftUI

struct DSButton<Label: View>: View {
    private let action: () -> Void
    private let label: () -> Label
    
    init(action: @escaping () -> Void, @ViewBuilder label: @escaping () -> Label) {
        self.action = action
        self.label = label
    }
    
    var body: some View {
        Button {
            action()
        } label: {
            label()
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.quaternary, lineWidth: 1)
                )
        }
        .tint(.black)
    }
}

#Preview {
    DSButton {
        
    } label: {
        Text("DS BUTTON")
    }

}
