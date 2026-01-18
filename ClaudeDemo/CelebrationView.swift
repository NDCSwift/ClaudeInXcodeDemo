//
//  Project: ClaudeDemo
//  File: CelebrationView.swift
//  Created by Noah Carpenter
//
//  📺 YouTube: Noah Does Coding
//  https://www.youtube.com/@NoahDoesCoding97
//  Like and Subscribe for coding tutorials and fun! 💻✨
//  Dream Big. Code Bigger 🚀
//

import SwiftUI

// MARK: - Confetti Particle Model

struct ConfettiParticle: Identifiable {
    let id = UUID()
    let color: Color
    let shape: ConfettiShape
    var x: CGFloat
    var y: CGFloat
    let rotation: Double
    let scale: CGFloat
    let speed: CGFloat
}

enum ConfettiShape {
    case circle
    case square
    case triangle
}

// MARK: - Celebration View

struct CelebrationView: View {
    // MARK: - Properties
    
    @State private var confettiParticles: [ConfettiParticle] = []
    @State private var showMainContent = false
    @State private var showSubtitle = false
    @State private var pulseAnimation = false
    @State private var rotateAnimation = false
    
    private let confettiColors: [Color] = [
        .purple, .blue, .cyan, .green, .yellow, .orange, .pink, .red
    ]
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            // MARK: - Background Gradient
            
            LinearGradient(
                colors: [
                    Color.purple.opacity(0.6),
                    Color.blue.opacity(0.5),
                    Color.cyan.opacity(0.3),
                    Color(.systemBackground)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // MARK: - Confetti Layer
            
            ForEach(confettiParticles) { particle in
                ConfettiView(particle: particle)
            }
            
            // MARK: - Main Content
            
            VStack(spacing: 30) {
                Spacer()
                
                // MARK: - Animated Icon
                
                ZStack {
                    // Pulsing circles background
                    Circle()
                        .fill(Color.purple.opacity(0.2))
                        .frame(width: 180, height: 180)
                        .scaleEffect(pulseAnimation ? 1.2 : 1.0)
                        .opacity(pulseAnimation ? 0 : 0.5)
                    
                    Circle()
                        .fill(Color.blue.opacity(0.2))
                        .frame(width: 160, height: 160)
                        .scaleEffect(pulseAnimation ? 1.15 : 1.0)
                        .opacity(pulseAnimation ? 0 : 0.5)
                    
                    // Main icon container
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.purple, .blue, .cyan],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 140, height: 140)
                            .shadow(color: .blue.opacity(0.5), radius: 20, x: 0, y: 10)
                        
                        // Xcode + AI Symbol
                        VStack(spacing: 8) {
                            Image(systemName: "chevron.left.forwardslash.chevron.right")
                                .font(.system(size: 40, weight: .bold))
                                .foregroundStyle(.white)
                            
                            Image(systemName: "brain.head.profile")
                                .font(.system(size: 30, weight: .semibold))
                                .foregroundStyle(.white.opacity(0.9))
                                .offset(y: -4)
                        }
                    }
                    .rotationEffect(.degrees(rotateAnimation ? 360 : 0))
                }
                .opacity(showMainContent ? 1 : 0)
                .scaleEffect(showMainContent ? 1 : 0.5)
                .padding(.bottom, 20)
                
                // MARK: - Title
                
                VStack(spacing: 12) {
                    Text("🎉 Welcome! 🎉")
                        .font(.system(size: 36, weight: .heavy, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.purple, .blue, .cyan],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .opacity(showMainContent ? 1 : 0)
                        .offset(y: showMainContent ? 0 : 20)
                    
                    Text("Claude AI in Xcode")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)
                        .opacity(showSubtitle ? 1 : 0)
                        .offset(y: showSubtitle ? 0 : 20)
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                
                // MARK: - Description
                
                VStack(spacing: 16) {
                    Text("You're now empowered with AI assistance right in your development environment!")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                        .opacity(showSubtitle ? 1 : 0)
                    
                    // Feature badges
                    HStack(spacing: 12) {
                        FeatureBadge(icon: "sparkles", title: "Smart Code", color: .purple)
                        FeatureBadge(icon: "lightbulb.fill", title: "Insights", color: .blue)
                        FeatureBadge(icon: "bolt.fill", title: "Fast Help", color: .cyan)
                    }
                    .opacity(showSubtitle ? 1 : 0)
                    .offset(y: showSubtitle ? 0 : 30)
                }
                .padding(.top, 10)
                
                Spacer()
                
                // MARK: - Action Button
                
                Button {
                    // Action to continue
                } label: {
                    HStack(spacing: 12) {
                        Text("Let's Code!")
                            .font(.system(size: 20, weight: .semibold))
                        
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.system(size: 24))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        LinearGradient(
                            colors: [.purple, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .purple.opacity(0.5), radius: 15, x: 0, y: 8)
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 40)
                .opacity(showSubtitle ? 1 : 0)
                .scaleEffect(showSubtitle ? 1 : 0.8)
            }
        }
        .onAppear {
            startAnimations()
            generateConfetti()
        }
    }
    
    // MARK: - Animation Methods
    
    private func startAnimations() {
        // Stagger animations
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            showMainContent = true
        }
        
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.3)) {
            showSubtitle = true
        }
        
        // Continuous pulse animation
        withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
            pulseAnimation = true
        }
        
        // Slow rotation animation
        withAnimation(.linear(duration: 20.0).repeatForever(autoreverses: false)) {
            rotateAnimation = true
        }
    }
    
    private func generateConfetti() {
        // Generate confetti particles
        for _ in 0..<50 {
            let particle = ConfettiParticle(
                color: confettiColors.randomElement() ?? .blue,
                shape: [ConfettiShape.circle, .square, .triangle].randomElement() ?? .circle,
                x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                y: CGFloat.random(in: -100...(-20)),
                rotation: Double.random(in: 0...360),
                scale: CGFloat.random(in: 0.3...0.8),
                speed: CGFloat.random(in: 2...5)
            )
            confettiParticles.append(particle)
        }
        
        // Animate confetti falling
        animateConfetti()
    }
    
    private func animateConfetti() {
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { timer in
            for index in confettiParticles.indices {
                confettiParticles[index].y += confettiParticles[index].speed
                
                // Reset particle if it goes off screen
                if confettiParticles[index].y > UIScreen.main.bounds.height + 50 {
                    confettiParticles[index].y = -50
                    confettiParticles[index].x = CGFloat.random(in: 0...UIScreen.main.bounds.width)
                }
            }
        }
    }
}

// MARK: - Feature Badge Component

struct FeatureBadge: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.15))
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(color)
            }
            
            Text(title)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Confetti View Component

struct ConfettiView: View {
    let particle: ConfettiParticle
    
    var body: some View {
        Group {
            switch particle.shape {
            case .circle:
                Circle()
                    .fill(particle.color)
            case .square:
                Rectangle()
                    .fill(particle.color)
            case .triangle:
                Triangle()
                    .fill(particle.color)
            }
        }
        .frame(width: 10 * particle.scale, height: 10 * particle.scale)
        .rotationEffect(.degrees(particle.rotation))
        .position(x: particle.x, y: particle.y)
    }
}

// MARK: - Triangle Shape

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Preview

#Preview("Celebration View") {
    CelebrationView()
}
