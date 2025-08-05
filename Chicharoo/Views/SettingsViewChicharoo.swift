import SwiftUI

struct SettingsViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @Environment(\.dismiss) private var dismiss
    @State private var tempWinningScoreChicharoo: Int
    
    init(gameManagerChicharoo: GameManagerChicharoo) {
        self.gameManagerChicharoo = gameManagerChicharoo
        self._tempWinningScoreChicharoo = State(initialValue: gameManagerChicharoo.settingsChicharoo.winningScoreChicharoo)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Image("bg_mainChicharoo")
                    .resizable()
                    .ignoresSafeArea(.all)
                ScrollView {
                    VStack(spacing: 25) {
                        VStack(spacing: 10) {
                            Text("⚙️")
                                .font(.system(size: 50))
                            
                            Text("Game Settings")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        }
                        .padding(.top, 20)
                        
                        VStack(spacing: 20) {
                            SettingsCardChicharoo {
                                VStack(alignment: .leading, spacing: 15) {
                                    Text("Winning Score")
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                        .foregroundColor(.primary)
                                    
                                    Text("Points needed to win the game")
                                        .font(.system(size: 14, design: .rounded))
                                        .foregroundColor(.secondary)
                                    
                                    HStack {
                                        Button("-") {
                                            if tempWinningScoreChicharoo > 1 {
                                                tempWinningScoreChicharoo -= 1
                                            }
                                        }
                                        .buttonStyle(ScoreButtonStyleChicharoo())
                                        
                                        Spacer()
                                        
                                        Text("\(tempWinningScoreChicharoo)")
                                            .font(.system(size: 24, weight: .bold, design: .rounded))
                                            .foregroundColor(.primary)
                                        
                                        Spacer()
                                        
                                        Button("+") {
                                            if tempWinningScoreChicharoo < 20 {
                                                tempWinningScoreChicharoo += 1
                                            }
                                        }
                                        .buttonStyle(ScoreButtonStyleChicharoo())
                                    }
                                }
                            }
                            
                            SettingsCardChicharoo {
                                VStack(alignment: .leading, spacing: 15) {
                                    Text("Player Limits")
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                        .foregroundColor(.primary)
                                    
                                    HStack {
                                        VStack {
                                            Text("Minimum")
                                                .font(.system(size: 14, design: .rounded))
                                                .foregroundColor(.secondary)
                                            Text("\(gameManagerChicharoo.settingsChicharoo.minPlayersChicharoo)")
                                                .font(.system(size: 20, weight: .bold, design: .rounded))
                                                .foregroundColor(.primary)
                                        }
                                        
                                        Spacer()
                                        
                                        Text("to")
                                            .font(.system(size: 16, design: .rounded))
                                            .foregroundColor(.secondary)
                                        
                                        Spacer()
                                        
                                        VStack {
                                            Text("Maximum")
                                                .font(.system(size: 14, design: .rounded))
                                                .foregroundColor(.secondary)
                                            Text("\(gameManagerChicharoo.settingsChicharoo.maxPlayersChicharoo)")
                                                .font(.system(size: 20, weight: .bold, design: .rounded))
                                                .foregroundColor(.primary)
                                        }
                                    }
                                }
                            }
                            
                           
                            
                            Button("Reset Tutorial") {
                                resetOnboardingChicharoo()
                            }
                            .buttonStyle(ResetButtonStyleChicharoo())
                        }
                        .padding(.horizontal, 20)
                        
                        Spacer(minLength: 100)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveSettingsChicharoo()
                    }
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                }
            }
        }
    }
    
    private func saveSettingsChicharoo() {
        gameManagerChicharoo.updateWinningScoreChicharoo(tempWinningScoreChicharoo)
        dismiss()
    }
    
    private func resetOnboardingChicharoo() {
        UserDefaults.standard.set(false, forKey: UserDefaultsKeysChicharoo.hasSeenOnboarding)
        dismiss()
    }
}

struct SettingsCardChicharoo<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
            )
    }
}

struct ScoreButtonStyleChicharoo: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 20, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .frame(width: 44, height: 44)
            .background(
                Circle()
                    .fill(Color.orange)
                    .shadow(color: .orange.opacity(0.3), radius: 4, x: 0, y: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct ResetButtonStyleChicharoo: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 30)
            .padding(.vertical, 12)
            .background(
                Capsule()
                    .fill(Color.red.opacity(0.8))
                    .shadow(color: .red.opacity(0.3), radius: 6, x: 0, y: 3)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    SettingsViewChicharoo(gameManagerChicharoo: GameManagerChicharoo())
}
