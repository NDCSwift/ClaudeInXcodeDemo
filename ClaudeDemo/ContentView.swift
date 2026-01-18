//
        //
    //  Project: ClaudeDemo
    //  File: ContentView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    

import SwiftUI

struct ContentView: View {
    // MARK: - State Properties
    
    /// Controls navigation to the profile page
    @State private var showProfilePage = false
    
    // MARK: - Body
    
    var body: some View {
        NavigationStack {
            ZStack {
                // MARK: - Background Gradient
                
                /// Modern purple to blue gradient background
                LinearGradient(
                    colors: [
                        Color.purple.opacity(0.8),
                        Color.blue.opacity(0.6)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // MARK: - Main Content
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    // MARK: - App Logo Section
                    
                    /// App logo with visual hierarchy and accessibility
                    VStack(spacing: 20) {
                        Image(systemName: "star.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 120, height: 120)
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                            .accessibilityLabel("App logo")
                        
                        Text("ClaudeDemo")
                            .font(.system(size: 36, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                            .accessibilityAddTraits(.isHeader)
                    }
                    
                    // MARK: - Welcome Headline
                    
                    /// Welcome message with clear typography
                    VStack(spacing: 12) {
                        Text("Welcome!")
                            .font(.system(size: 48, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)
                            .accessibilityAddTraits(.isHeader)
                        
                        Text("Dream Big. Code Bigger")
                            .font(.system(size: 20, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    
                    Spacer()
                    
                    // MARK: - Navigation Button
                    
                    /// Primary action button to navigate to profile
                    Button {
                        showProfilePage = true
                    } label: {
                        HStack(spacing: 12) {
                            Text("Get Started")
                                .font(.system(size: 20, weight: .semibold, design: .rounded))
                            
                            Image(systemName: "arrow.right.circle.fill")
                                .font(.system(size: 20))
                        }
                        .foregroundStyle(.purple)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 32)
                    .accessibilityHint("Navigate to your profile page")
                    
                    Spacer()
                        .frame(height: 60)
                }
            }
            .navigationDestination(isPresented: $showProfilePage) {
                ProfileView()
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
