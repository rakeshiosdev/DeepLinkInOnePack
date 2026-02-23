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
        
        VStack {
            Text("Setting View")
            
            Button("Go Profile") {
                router.navigate(to: .profile)
            }
            
            Button("Go Userdetail") {
                router.navigate(to: .userDetail)
            }
        }
        .navigationTitle("Setting")
    }
}

#Preview {
    SettingView()
}
