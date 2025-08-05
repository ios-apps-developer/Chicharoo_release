import SwiftUI

struct GameEndViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var animationOffsetChicharoo: CGFloat = 100
    @State private var animationOpacityChicharoo: Double = 0
    @State private var showingTrophyChicharoo: Bool = false
    @State private var showingWinnerChicharoo: Bool = false
    @State private var showingFinalScoresChicharoo: Bool = false
    @State private var confettiAnimationChicharoo: Bool = false
    @State private var trophyScaleChicharoo: CGFloat = 0.5
    
    var body: some View {
        ZStack {
            
            if confettiAnimationChicharoo {
                ConfettiViewChicharoo()
            }
            
            VStack(spacing: 30) {
                VStack(spacing: 20) {
                    Text("🏆")
                        .font(.system(size: 80))
                        .scaleEffect(trophyScaleChicharoo)
                        .opacity(showingTrophyChicharoo ? 1 : 0)
                    
                    Text("Game Complete!")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .opacity(showingTrophyChicharoo ? 1 : 0)
                        .offset(y: showingTrophyChicharoo ? 0 : 20)
                }
                .padding(.top, 40)
                
                if let winner = gameManagerChicharoo.winnerChicharoo {
                    VStack(spacing: 15) {
                        Text("🎉 WINNER 🎉")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.yellow)
                            .opacity(showingWinnerChicharoo ? 1 : 0)
                        
                        HStack(spacing: 15) {
                            Image(winner.avatarChicharoo)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text(winner.nameChicharoo)
                                    .font(.system(size: 28, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                
                                Text("\(winner.scoreChicharoo) points")
                                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white.opacity(0.9))
                            }
                        }
                        .padding(.horizontal, 25)
                        .padding(.vertical, 20)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color.yellow.opacity(0.3),
                                            Color.orange.opacity(0.3)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .shadow(color: .yellow.opacity(0.3), radius: 15, x: 0, y: 8)
                        )
                        .opacity(showingWinnerChicharoo ? 1 : 0)
                        .scaleEffect(showingWinnerChicharoo ? 1 : 0.8)
                    }
                }
                
                Spacer()
                
                VStack(spacing: 20) {
                    Text("Final Scores")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .opacity(showingFinalScoresChicharoo ? 1 : 0)
                    
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(Array(gameManagerChicharoo.getSortedPlayersChicharoo().enumerated()), id: \.element.id) { index, player in
                                FinalScoreCardChicharoo(
                                    playerChicharoo: player,
                                    rankChicharoo: index + 1,
                                    isWinner: player.id == gameManagerChicharoo.winnerChicharoo?.id
                                )
                                .opacity(showingFinalScoresChicharoo ? 1 : 0)
                                .offset(x: showingFinalScoresChicharoo ? 0 : -100)
                                .animation(
                                    .easeOut(duration: 0.8).delay(Double(index) * 0.15),
                                    value: showingFinalScoresChicharoo
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .frame(maxHeight: 250)
                }
                
                Spacer()
                
                VStack(spacing: 15) {
                    Button("Play Again") {
                        playAgainChicharoo()
                    }
                    .buttonStyle(ActionButtonStyleChicharoo(colorChicharoo: .green))
                    
                    Button("Back to Menu") {
                        gameManagerChicharoo.returnToMainMenuChicharoo()
                    }
                    .buttonStyle(ActionButtonStyleChicharoo(colorChicharoo: .blue))
                }
                .opacity(showingFinalScoresChicharoo ? 1 : 0)
                .offset(y: showingFinalScoresChicharoo ? 0 : 30)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            startAnimationsChicharoo()
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeOut(duration: 1.0)) {
            showingTrophyChicharoo = true
        }
        
        withAnimation(.easeOut(duration: 1.0).delay(0.3)) {
            trophyScaleChicharoo = 1.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            confettiAnimationChicharoo = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            withAnimation(.easeOut(duration: 0.8)) {
                showingWinnerChicharoo = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            withAnimation(.easeOut(duration: 0.8)) {
                showingFinalScoresChicharoo = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
            confettiAnimationChicharoo = false
        }
    }
    
    private func playAgainChicharoo() {
        gameManagerChicharoo.startNewGameChicharoo()
    }
}

struct FinalScoreCardChicharoo: View {
    let playerChicharoo: PlayerChicharoo
    let rankChicharoo: Int
    let isWinner: Bool
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(rankColor)
                    .frame(width: 45, height: 45)
                
                if rankChicharoo <= 3 {
                    Text(medalEmoji)
                        .font(.system(size: 20))
                } else {
                    Text("\(rankChicharoo)")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
            }
            
            Image(playerChicharoo.avatarChicharoo)
                .resizable()
                .scaledToFit()
                .frame(height: 35)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(playerChicharoo.nameChicharoo)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                
                if isWinner {
                    Text("CHAMPION! 👑")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(.yellow)
                } else {
                    Text(rankTitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            
            Spacer()
            
            VStack(spacing: 2) {
                Text("\(playerChicharoo.scoreChicharoo)")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                Text("points")
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(
                    isWinner ?
                    LinearGradient(
                        gradient: Gradient(colors: [.yellow.opacity(0.4), .orange.opacity(0.4)]),
                        startPoint: .leading,
                        endPoint: .trailing
                    ) :
                    LinearGradient(
                        gradient: Gradient(colors: [.white.opacity(0.15), .white.opacity(0.1)]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .shadow(
                    color: isWinner ? .yellow.opacity(0.3) : .black.opacity(0.1),
                    radius: isWinner ? 10 : 5,
                    x: 0,
                    y: isWinner ? 5 : 2
                )
        )
    }
    
    private var rankColor: Color {
        switch rankChicharoo {
        case 1: return .yellow
        case 2: return .gray
        case 3: return .orange
        default: return .white.opacity(0.3)
        }
    }
    
    private var medalEmoji: String {
        switch rankChicharoo {
        case 1: return "🥇"
        case 2: return "🥈"
        case 3: return "🥉"
        default: return ""
        }
    }
    
    private var rankTitle: String {
        switch rankChicharoo {
        case 1: return "1st Place"
        case 2: return "2nd Place"
        case 3: return "3rd Place"
        default: return "\(rankChicharoo)th Place"
        }
    }
}

struct ActionButtonStyleChicharoo: ButtonStyle {
    let colorChicharoo: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 50)
            .padding(.vertical, 15)
            .background(
                Capsule()
                    .fill(colorChicharoo)
                    .shadow(color: colorChicharoo.opacity(0.3), radius: 8, x: 0, y: 4)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    let gameManager = GameManagerChicharoo()
    gameManager.playersChicharoo = [
        PlayerChicharoo(nameChicharoo: "Alice", avatarChicharoo: "🦄"),
        PlayerChicharoo(nameChicharoo: "Bob", avatarChicharoo: "🐸"),
        PlayerChicharoo(nameChicharoo: "Charlie", avatarChicharoo: "🐥"),
        PlayerChicharoo(nameChicharoo: "Diana", avatarChicharoo: "🦋")
    ]
    gameManager.playersChicharoo[0].scoreChicharoo = 5
    gameManager.playersChicharoo[1].scoreChicharoo = 3
    gameManager.playersChicharoo[2].scoreChicharoo = 2
    gameManager.playersChicharoo[3].scoreChicharoo = 1
    gameManager.winnerChicharoo = gameManager.playersChicharoo[0]
    
    return GameEndViewChicharoo(gameManagerChicharoo: gameManager)
}
