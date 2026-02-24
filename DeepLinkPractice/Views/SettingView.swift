//
//  SettingView.swift
//  DeepLinkPractice
//
//  Created by Rakesh's MacBook on 15/02/26.
//

import SwiftUI

struct SettingView: View {
    @EnvironmentObject var router: AppNavigator
    var body: some View {
        
        VStack(spacing: 20) {
            Text("Setting Screen")
                .font(.largeTitle)
            
            DSButton {
                router.navigate(to: .profile)
            } label: {
                Text("Go To Profile Screen")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
            
            DSButton {
                router.navigate(to: .userDetail)
            } label: {
                Text("Go To Userdetail Screen")
                    .font(.system(size: 16, weight: .semibold, design: .monospaced))
            }
        }
        .padding()
        .navigationTitle("Setting")
    }
}

#Preview {
    SettingView()
}
