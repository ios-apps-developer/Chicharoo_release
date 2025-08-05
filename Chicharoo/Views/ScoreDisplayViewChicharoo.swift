import SwiftUI

struct ScoreDisplayViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var animationOffsetChicharoo: CGFloat = 50
    @State private var animationOpacityChicharoo: Double = 0
    @State private var showingWinnerChicharoo: Bool = false
    @State private var showingScoresChicharoo: Bool = false
    @State private var confettiAnimationChicharoo: Bool = false
    
    var body: some View {
        ZStack {
            
            if confettiAnimationChicharoo {
                ConfettiViewChicharoo()
            }
            
            VStack(spacing: 30) {
                if let selectedAnswer = gameManagerChicharoo.currentRoundChicharoo?.selectedAnswerChicharoo {
                    VStack(spacing: 20) {
                        Text("🎉")
                            .font(.system(size: 60))
                            .opacity(showingWinnerChicharoo ? 1 : 0)
                            .scaleEffect(showingWinnerChicharoo ? 1 : 0.5)
                        
                        Text("Point Awarded!")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .opacity(showingWinnerChicharoo ? 1 : 0)
                            .offset(y: showingWinnerChicharoo ? 0 : 20)
                        
                        VStack(spacing: 15) {
                            Text("Winning Answer:")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                            
                            Text(selectedAnswer.textChicharoo)
                                .font(.system(size: 20, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .lineLimit(nil)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 15)
                                .background(
                                    RoundedRectangle(cornerRadius: 15)
                                        .fill(Color.white.opacity(0.2))
                                )
                            
                            HStack(spacing: 10) {
                                Text("by")
                                    .font(.system(size: 16, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.8))
                                
                                if let player = gameManagerChicharoo.playersChicharoo.first(where: { $0.id == selectedAnswer.playerIdChicharoo }) {
                                    HStack(spacing: 8) {
                                        Text(player.avatarChicharoo)
                                            .font(.system(size: 24))
                                        
                                        Text(player.nameChicharoo)
                                            .font(.system(size: 20, weight: .bold, design: .rounded))
                                            .foregroundColor(.white)
                                    }
                                    .padding(.horizontal, 15)
                                    .padding(.vertical, 8)
                                    .background(
                                        Capsule()
                                            .fill(Color.white.opacity(0.3))
                                    )
                                }
                            }
                        }
                        .opacity(showingWinnerChicharoo ? 1 : 0)
                        .offset(y: showingWinnerChicharoo ? 0 : 30)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                }
                
                Spacer()
                
                VStack(spacing: 20) {
                    Text("Current Scores")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .opacity(showingScoresChicharoo ? 1 : 0)
                    
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(Array(gameManagerChicharoo.getSortedPlayersChicharoo().enumerated()), id: \.element.id) { index, player in
                                ScoreCardChicharoo(
                                    playerChicharoo: player,
                                    rankChicharoo: index + 1,
                                    targetScoreChicharoo: gameManagerChicharoo.settingsChicharoo.winningScoreChicharoo,
                                    isWinner: player.scoreChicharoo >= gameManagerChicharoo.settingsChicharoo.winningScoreChicharoo
                                )
                                .opacity(showingScoresChicharoo ? 1 : 0)
                                .offset(x: showingScoresChicharoo ? 0 : -50)
                                .animation(
                                    .easeOut(duration: 0.6).delay(Double(index) * 0.1),
                                    value: showingScoresChicharoo
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .frame(maxHeight: 300)
                }
                
                Spacer()
                
                Button("Continue to Next Round") {
                    gameManagerChicharoo.continueToNextRoundChicharoo()
                }
                .buttonStyle(ContinueButtonStyleChicharoo())
                .opacity(showingScoresChicharoo ? 1 : 0)
                .offset(y: showingScoresChicharoo ? 0 : 20)
                .padding(.bottom, 30)
            }
        }
        .onAppear {
            startAnimationsChicharoo()
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeOut(duration: 0.8)) {
            showingWinnerChicharoo = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            confettiAnimationChicharoo = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.easeOut(duration: 0.8)) {
                showingScoresChicharoo = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            confettiAnimationChicharoo = false
        }
    }
}

struct ScoreCardChicharoo: View {
    let playerChicharoo: PlayerChicharoo
    let rankChicharoo: Int
    let targetScoreChicharoo: Int
    let isWinner: Bool
    
    var body: some View {
        HStack(spacing: 15) {
            Text("\(rankChicharoo)")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .frame(width: 35, height: 35)
                .background(
                    Circle()
                        .fill(rankColor)
                )
            
            Image(playerChicharoo.avatarChicharoo)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(playerChicharoo.nameChicharoo)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                
                if isWinner {
                    Text("WINNER! 🏆")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(.yellow)
                }
            }
            
            Spacer()
            
            VStack(spacing: 4) {
                Text("\(playerChicharoo.scoreChicharoo)")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                Text("/ \(targetScoreChicharoo)")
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
                        gradient: Gradient(colors: [.yellow.opacity(0.3), .orange.opacity(0.3)]),
                        startPoint: .leading,
                        endPoint: .trailing
                    ) :
                    LinearGradient(
                        gradient: Gradient(colors: [.white.opacity(0.15), .white.opacity(0.1)]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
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
}

struct ContinueButtonStyleChicharoo: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 40)
            .padding(.vertical, 15)
            .background(
                Capsule()
                    .fill(Color.green)
                    .shadow(color: .green.opacity(0.3), radius: 8, x: 0, y: 4)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct ConfettiViewChicharoo: View {
    @State private var confettiPieces: [ConfettiPieceChicharoo] = []
    
    var body: some View {
        ZStack {
            ForEach(confettiPieces, id: \.id) { piece in
                Text(piece.emoji)
                    .font(.system(size: piece.size))
                    .position(x: piece.x, y: piece.y)
                    .rotationEffect(.degrees(piece.rotation))
                    .opacity(piece.opacity)
            }
        }
        .onAppear {
            startConfettiChicharoo()
        }
    }
    
    private func startConfettiChicharoo() {
        let emojis = ["🎉", "🎊", "⭐", "✨", "🎈", "🥳", "🏆", "👏"]
        
        for _ in 0..<50 {
            let piece = ConfettiPieceChicharoo(
                emoji: emojis.randomElement()!,
                x: Double.random(in: 0...UIScreen.main.bounds.width),
                y: -50,
                size: Double.random(in: 16...24),
                rotation: Double.random(in: 0...360),
                opacity: 1.0
            )
            confettiPieces.append(piece)
        }
        
        animateConfettiChicharoo()
    }
    
    private func animateConfettiChicharoo() {
        for i in 0..<confettiPieces.count {
            let delay = Double.random(in: 0...2)
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                withAnimation(.easeIn(duration: 3.0)) {
                    confettiPieces[i].y = UIScreen.main.bounds.height + 100
                    confettiPieces[i].opacity = 0.0
                    confettiPieces[i].rotation += 360
                }
            }
        }
    }
}

struct ConfettiPieceChicharoo: Identifiable {
    let id = UUID()
    let emoji: String
    var x: Double
    var y: Double
    let size: Double
    var rotation: Double
    var opacity: Double
}

#Preview {
    let gameManager = GameManagerChicharoo()
    gameManager.playersChicharoo = [
        PlayerChicharoo(nameChicharoo: "Alice", avatarChicharoo: "🦄"),
        PlayerChicharoo(nameChicharoo: "Bob", avatarChicharoo: "🐸"),
        PlayerChicharoo(nameChicharoo: "Charlie", avatarChicharoo: "🐥")
    ]
    gameManager.playersChicharoo[0].scoreChicharoo = 3
    gameManager.playersChicharoo[1].scoreChicharoo = 2
    gameManager.playersChicharoo[2].scoreChicharoo = 1
    
    return ScoreDisplayViewChicharoo(gameManagerChicharoo: gameManager)
}
