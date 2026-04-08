//
//  LaunchScreenView.swift
//  FYP-SYY-06
//
//  Created by Kyle on 9/3/2026.
//


import SwiftUI

struct LaunchScreenView: View {
    @State private var drawLine = false
    @State private var showText = false
    @State private var pulseGlow = false
    
    // 🌟 控制載入畫面是否顯示
    @Binding var isShowing: Bool
    
    var body: some View {
        ZStack {
            // 深色科技感背景
            LinearGradient(
                gradient: Gradient(colors: [Color(white: 0.1), Color.black]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                ZStack {
                    // 1. 背景微光
                    Circle()
                        .fill(Color.blue.opacity(0.2))
                        .frame(width: 150, height: 150)
                        .scaleEffect(pulseGlow ? 1.2 : 1.0)
                        .blur(radius: 20)
                    
                    // 2. 畫出一段拋物線
                    Path { path in
                        path.move(to: CGPoint(x: -60, y: 60))
                        path.addQuadCurve(to: CGPoint(x: 60, y: 60), control: CGPoint(x: 0, y: -80))
                    }
                    .trim(from: 0.0, to: drawLine ? 1.0 : 0.0)
                    .stroke(
                        LinearGradient(gradient: Gradient(colors: [.red, .yellow]), startPoint: .leading, endPoint: .trailing),
                        style: StrokeStyle(lineWidth: 6, lineCap: .round)
                    )
                    .frame(width: 120, height: 120)
                    
                    // 3. 軌跡終點的擊球點
                    if drawLine {
                        Circle()
                            .fill(Color.yellow)
                            .frame(width: 12, height: 12)
                            .shadow(color: .yellow, radius: 5, x: 0, y: 0)
                            .offset(x: 60, y: 60)
                            .transition(.scale)
                    }
                    
                    // 中間的圖示
                    Image(systemName: "figure.badminton")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                        .foregroundColor(.white)
                        .offset(x: -10, y: 10)
                }
                
                // 🌟 App 名稱與標語 (你可以隨時在這裡改成你喜歡的字)
                VStack(spacing: 8) {
                    Text("Shuttle Track")
                        .font(.system(size: 32, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text("Smart Badminton Analysis")
                        .font(.headline)
                        .foregroundColor(.gray)
                        .tracking(2)
                }
                .opacity(showText ? 1.0 : 0.0)
                .offset(y: showText ? 0 : 20)
            }
        }
        .onAppear {
            // 設定動畫序列
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                pulseGlow.toggle()
            }
            
            withAnimation(.easeOut(duration: 1.5)) {
                drawLine = true
            }
            
            withAnimation(.easeOut(duration: 1.0).delay(0.8)) {
                showText = true
            }
            
            // 🌟 修正 Bug：3 秒後將 isShowing 設為 false，讓畫面消失並進入 App
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                withAnimation(.easeInOut(duration: 0.5)) {
                    isShowing = false
                }
            }
        }
    }
}
