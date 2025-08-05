import SwiftUI

struct PlayerSetupViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var newPlayerNameChicharoo: String = ""
    @State private var showingAddPlayerChicharoo: Bool = false
    @State private var animationOffsetChicharoo: CGFloat = 50
    @State private var animationOpacityChicharoo: Double = 0
    
    var body: some View {
        ZStack {
            
            VStack(spacing: 25) {
                VStack(spacing: 15) {
                    Text("👥")
                        .font(.system(size: 50))
                        .offset(y: animationOffsetChicharoo)
                        .opacity(animationOpacityChicharoo)
                    
                    Text("Add Players")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .offset(y: animationOffsetChicharoo)
                        .opacity(animationOpacityChicharoo)
                    
                    Text("Minimum \(gameManagerChicharoo.settingsChicharoo.minPlayersChicharoo) players required")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .offset(y: animationOffsetChicharoo)
                        .opacity(animationOpacityChicharoo)
                }
                .padding(.top, 20)
                
                ScrollView {
                    LazyVStack(spacing: 15) {
                        ForEach(Array(gameManagerChicharoo.playersChicharoo.enumerated()), id: \.element.id) { index, player in
                            PlayerCardChicharoo(
                                playerChicharoo: player,
                                indexChicharoo: index,
                                onRemoveChicharoo: {
                                    withAnimation(.easeInOut(duration: 0.3)) {
                                        gameManagerChicharoo.removePlayerChicharoo(at: index)
                                    }
                                }
                            )
                            .transition(.asymmetric(
                                insertion: .scale.combined(with: .opacity),
                                removal: .scale.combined(with: .opacity)
                            ))
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .frame(maxHeight: 300)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
                
                VStack(spacing: 15) {
                    if showingAddPlayerChicharoo {
                        HStack {
                            TextField("Enter player name", text: $newPlayerNameChicharoo)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .onSubmit {
                                    addPlayerChicharoo()
                                }
                            
                            Button("Add") {
                                addPlayerChicharoo()
                            }
                            .buttonStyle(AddButtonStyleChicharoo())
                            .disabled(newPlayerNameChicharoo.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                        .padding(.horizontal, 20)
                        .transition(.scale.combined(with: .opacity))
                    }
                    
                    Button(showingAddPlayerChicharoo ? "Cancel" : "Add Player") {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            if showingAddPlayerChicharoo {
                                showingAddPlayerChicharoo = false
                                newPlayerNameChicharoo = ""
                            } else {
                                showingAddPlayerChicharoo = true
                            }
                        }
                    }
                    .buttonStyle(MainButtonStyleChicharoo(
                        colorChicharoo: showingAddPlayerChicharoo ? .red : .blue,
                        isEnabledChicharoo: gameManagerChicharoo.playersChicharoo.count < gameManagerChicharoo.settingsChicharoo.maxPlayersChicharoo
                    ))
                    .disabled(gameManagerChicharoo.playersChicharoo.count >= gameManagerChicharoo.settingsChicharoo.maxPlayersChicharoo)
                }
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
                
                Spacer()
                
                VStack(spacing: 15) {
                    Button("Start Game") {
                        gameManagerChicharoo.startNewGameChicharoo()
                    }
                    .buttonStyle(MainButtonStyleChicharoo(
                        colorChicharoo: .green,
                        isEnabledChicharoo: gameManagerChicharoo.canStartGameChicharoo()
                    ))
                    .disabled(!gameManagerChicharoo.canStartGameChicharoo())
                    
                    Button("Back to Menu") {
                        gameManagerChicharoo.changeStateChicharoo(to: .mainMenuChicharoo)
                    }
                    .foregroundColor(.white.opacity(0.8))
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                }
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
                .padding(.bottom, 30)
            }
        }
        .onAppear {
            startAnimationsChicharoo()
        }
    }
    
    private func addPlayerChicharoo() {
        let trimmedName = newPlayerNameChicharoo.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }
        
        withAnimation(.easeInOut(duration: 0.3)) {
            gameManagerChicharoo.addPlayerChicharoo(nameChicharoo: trimmedName)
            newPlayerNameChicharoo = ""
            showingAddPlayerChicharoo = false
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeOut(duration: 0.8)) {
            animationOffsetChicharoo = 0
            animationOpacityChicharoo = 1
        }
    }
}

struct PlayerCardChicharoo: View {
    let playerChicharoo: PlayerChicharoo
    let indexChicharoo: Int
    let onRemoveChicharoo: () -> Void
    
    var body: some View {
        HStack(spacing: 15) {
            Image(playerChicharoo.avatarChicharoo)
                .resizable()
                .scaledToFit()
                .frame(height: 60)
                
            
            VStack(alignment: .leading, spacing: 5) {
                Text(playerChicharoo.nameChicharoo)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                
                Text("Player \(indexChicharoo + 1)")
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            Button(action: onRemoveChicharoo) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.red.opacity(0.8))
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white.opacity(0.15))
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        )
    }
}

struct AddButtonStyleChicharoo: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(
                Capsule()
                    .fill(Color.blue)
                    .shadow(color: .blue.opacity(0.3), radius: 4, x: 0, y: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct MainButtonStyleChicharoo: ButtonStyle {
    let colorChicharoo: Color
    let isEnabledChicharoo: Bool
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .semibold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 40)
            .padding(.vertical, 15)
            .background(
                Capsule()
                    .fill(isEnabledChicharoo ? colorChicharoo : Color.gray)
                    .shadow(
                        color: (isEnabledChicharoo ? colorChicharoo : Color.gray).opacity(0.3),
                        radius: 6,
                        x: 0,
                        y: 3
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    PlayerSetupViewChicharoo(gameManagerChicharoo: GameManagerChicharoo())
}
