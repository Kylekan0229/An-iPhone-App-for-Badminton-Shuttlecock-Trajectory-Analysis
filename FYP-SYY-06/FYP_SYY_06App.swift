//
//  FYP_SYY_06App.swift
//  FYP-SYY-06
//
//  Created by Kyle on 3/10/2025.
//

import SwiftUI

@main
struct FYP_SYY_06App: App {
    // 追蹤載入畫面是否正在顯示
    @State private var showLaunchScreen = true
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                // 主畫面
                ContentView()
                
                // 載入畫面疊在上層
                if showLaunchScreen {
                    LaunchScreenView(isShowing: $showLaunchScreen)
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
        }
    }
}
