//
//  Project: ClaudeDemo
//  File: ProfileView.swift
//  Created by Noah Carpenter
//
//  📺 YouTube: Noah Does Coding
//  https://www.youtube.com/@NoahDoesCoding97
//  Like and Subscribe for coding tutorials and fun! 💻✨
//  Dream Big. Code Bigger 🚀
//

import SwiftUI

// MARK: - Profile Data Model

/// Mock user profile data structure
struct UserProfile {
    var name: String
    var email: String
    var profileImage: String // SF Symbol name for placeholder
    
    static let mock = UserProfile(
        name: "Noah Carpenter",
        email: "noah@example.com",
        profileImage: "person.circle.fill"
    )
}

// MARK: - Profile Option Model

/// Represents a single profile menu option
struct ProfileOption: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let iconColor: Color
    let destination: ProfileDestination
}

/// Enum representing all possible navigation destinations
enum ProfileDestination {
    case editProfile
    case changePassword
    case privacySettings
    case notifications
    case theme
    case language
    case helpCenter
    case about
}

// MARK: - Profile View

struct ProfileView: View {
    // MARK: - Properties
    
    @Environment(\.dismiss) private var dismiss
    @State private var userProfile = UserProfile.mock
    @State private var showSignOutAlert = false
    
    // MARK: - Profile Options Data
    
    /// Account-related options
    private let accountOptions = [
        ProfileOption(icon: "person.fill", title: "Edit Profile", iconColor: .blue, destination: .editProfile),
        ProfileOption(icon: "lock.fill", title: "Change Password", iconColor: .orange, destination: .changePassword),
        ProfileOption(icon: "hand.raised.fill", title: "Privacy Settings", iconColor: .purple, destination: .privacySettings)
    ]
    
    /// User preference options
    private let preferenceOptions = [
        ProfileOption(icon: "bell.fill", title: "Notifications", iconColor: .red, destination: .notifications),
        ProfileOption(icon: "paintbrush.fill", title: "Theme", iconColor: .indigo, destination: .theme),
        ProfileOption(icon: "globe", title: "Language", iconColor: .green, destination: .language)
    ]
    
    /// Support and information options
    private let supportOptions = [
        ProfileOption(icon: "questionmark.circle.fill", title: "Help Center", iconColor: .cyan, destination: .helpCenter),
        ProfileOption(icon: "info.circle.fill", title: "About", iconColor: .gray, destination: .about)
    ]
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            // MARK: - Background
            
            /// Gradient background
            LinearGradient(
                colors: [
                    Color.purple.opacity(0.3),
                    Color.blue.opacity(0.2),
                    Color(.systemGroupedBackground)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // MARK: - Main Content
            
            List {
                // MARK: - Header Section
                
                /// User profile header with image and details
                Section {
                    HStack(spacing: 16) {
                        // Profile image placeholder
                        Image(systemName: userProfile.profileImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 80)
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.purple, .blue],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .accessibilityLabel("Profile picture")
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text(userProfile.name)
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundStyle(.primary)
                                .accessibilityAddTraits(.isHeader)
                            
                            Text(userProfile.email)
                                .font(.system(size: 15, weight: .regular))
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                    }
                    .padding(.vertical, 12)
                }
                .listRowBackground(Color(.systemBackground))
                
                // MARK: - Account Section
                
                /// Account management options
                Section {
                    ForEach(accountOptions) { option in
                        ProfileOptionRow(option: option)
                    }
                } header: {
                    Text("Account")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
                .listRowBackground(Color(.systemBackground))
                
                // MARK: - Preferences Section
                
                /// User preference options
                Section {
                    ForEach(preferenceOptions) { option in
                        ProfileOptionRow(option: option)
                    }
                } header: {
                    Text("Preferences")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
                .listRowBackground(Color(.systemBackground))
                
                // MARK: - Support Section
                
                /// Help and information options
                Section {
                    ForEach(supportOptions) { option in
                        ProfileOptionRow(option: option)
                    }
                } header: {
                    Text("Support")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
                .listRowBackground(Color(.systemBackground))
                
                // MARK: - Sign Out Section
                
                /// Sign out button with destructive styling
                Section {
                    Button {
                        showSignOutAlert = true
                    } label: {
                        HStack {
                            Spacer()
                            Label("Sign Out", systemImage: "arrow.right.square.fill")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(.red)
                            Spacer()
                        }
                    }
                    .accessibilityHint("Sign out of your account")
                }
                .listRowBackground(Color(.systemBackground))
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.large)
        .alert("Sign Out", isPresented: $showSignOutAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Sign Out", role: .destructive) {
                // Handle sign out logic here
                dismiss()
            }
        } message: {
            Text("Are you sure you want to sign out?")
        }
    }
}

// MARK: - Profile Option Row Component

/// Reusable row component for profile options
struct ProfileOptionRow: View {
    let option: ProfileOption
    
    var body: some View {
        NavigationLink {
            // Navigate to detail view based on destination
            ProfileDetailView(destination: option.destination)
        } label: {
            HStack(spacing: 14) {
                // Icon with colored background
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(option.iconColor.opacity(0.15))
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: option.icon)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(option.iconColor)
                }
                .accessibilityHidden(true)
                
                // Option title
                Text(option.title)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundStyle(.primary)
                
                Spacer()
                
                // Chevron is automatically added by NavigationLink
            }
            .padding(.vertical, 4)
        }
        .accessibilityLabel(option.title)
        .accessibilityHint("Navigate to \(option.title)")
    }
}

// MARK: - Profile Detail View

/// Placeholder detail view for each profile option
struct ProfileDetailView: View {
    let destination: ProfileDestination
    
    /// Get the title for the current destination
    private var title: String {
        switch destination {
        case .editProfile: return "Edit Profile"
        case .changePassword: return "Change Password"
        case .privacySettings: return "Privacy Settings"
        case .notifications: return "Notifications"
        case .theme: return "Theme"
        case .language: return "Language"
        case .helpCenter: return "Help Center"
        case .about: return "About"
        }
    }
    
    /// Get the icon for the current destination
    private var icon: String {
        switch destination {
        case .editProfile: return "person.fill"
        case .changePassword: return "lock.fill"
        case .privacySettings: return "hand.raised.fill"
        case .notifications: return "bell.fill"
        case .theme: return "paintbrush.fill"
        case .language: return "globe"
        case .helpCenter: return "questionmark.circle.fill"
        case .about: return "info.circle.fill"
        }
    }
    
    var body: some View {
        ZStack {
            // Background matching profile page
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Image(systemName: icon)
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                    .padding(.top, 40)
                
                Text(title)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
                
                Text("This is a placeholder for the \(title.lowercased()) screen.")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                
                Spacer()
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Preview

#Preview("Profile View") {
    NavigationStack {
        ProfileView()
    }
}

#Preview("Profile Option Row") {
    List {
        ProfileOptionRow(
            option: ProfileOption(
                icon: "person.fill",
                title: "Edit Profile",
                iconColor: .blue,
                destination: .editProfile
            )
        )
    }
    .listStyle(.insetGrouped)
}
