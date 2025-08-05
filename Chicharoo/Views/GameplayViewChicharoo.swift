import SwiftUI

struct GameplayViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var playerAnswerChicharoo: String = ""
    @State private var animationOffsetChicharoo: CGFloat = 50
    @State private var animationOpacityChicharoo: Double = 0
    @State private var showingQuestionChicharoo: Bool = false
    @State private var showingAnswerFieldChicharoo: Bool = false
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        ZStack {
            
            VStack(spacing: 20) {
                HStack {
                    if let host = gameManagerChicharoo.getCurrentHostChicharoo() {
                        VStack(spacing: 4) {
                            Text("Host")
                                .font(.system(size: 12, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                            
                            HStack(spacing: 8) {
                                Image(host.avatarChicharoo)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 24, height: 24)
                                    .clipShape(Circle())
                                
                                Text(host.nameChicharoo)
                                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.2))
                        )
                    }
                    
                    Spacer()
                    
                    if let currentPlayer = gameManagerChicharoo.getCurrentPlayerChicharoo() {
                        VStack(spacing: 4) {
                            Text("Current Turn")
                                .font(.system(size: 12, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                            
                            HStack(spacing: 8) {
                                Image(currentPlayer.avatarChicharoo)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 24, height: 24)
                                    .clipShape(Circle())
                                
                                Text(currentPlayer.nameChicharoo)
                                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(Color.green.opacity(0.3))
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
                
                if let currentRound = gameManagerChicharoo.currentRoundChicharoo {
                    VStack(spacing: 15) {
                        Text("Question")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                            .opacity(showingQuestionChicharoo ? 1 : 0)
                        
                        ScrollView {
                            Text(currentRound.questionChicharoo.textChicharoo)
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .lineLimit(nil)
                                .padding(.horizontal, 20)
                        }
                        .frame(height: 120)
                        .opacity(showingQuestionChicharoo ? 1 : 0)
                        .scaleEffect(showingQuestionChicharoo ? 1 : 0.8)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.15))
                            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                    )
                    .padding(.horizontal, 20)
                }
                
                Text("Type your creative answer below:")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .opacity(showingAnswerFieldChicharoo ? 1 : 0)
                    .padding(.top, 10)
                
                VStack(spacing: 20) {
                    TextField("Type your creative answer here...", text: $playerAnswerChicharoo, axis: .vertical)
                        .textFieldStyle(CustomTextFieldStyleChicharoo())
                        .focused($isTextFieldFocused)
                        .lineLimit(3...6)
                        .opacity(showingAnswerFieldChicharoo ? 1 : 0)
                        .scaleEffect(showingAnswerFieldChicharoo ? 1 : 0.8)
                    
                    Button("Submit Answer") {
                        submitAnswerChicharoo()
                    }
                    .buttonStyle(SubmitButtonStyleChicharoo(isEnabledChicharoo: !playerAnswerChicharoo.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty))
                    .disabled(playerAnswerChicharoo.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .opacity(showingAnswerFieldChicharoo ? 1 : 0)
                    .scaleEffect(showingAnswerFieldChicharoo ? 1 : 0.8)
                }
                .padding(.horizontal, 20)
                
                if gameManagerChicharoo.playersChicharoo.count > 0 {
                    let totalAnswersNeeded = gameManagerChicharoo.playersChicharoo.count - 1
                    let currentAnswersCount = gameManagerChicharoo.currentRoundChicharoo?.answersChicharoo.count ?? 0
                    
                    VStack(spacing: 10) {
                        Text("Progress: \(currentAnswersCount) / \(totalAnswersNeeded) answers")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                        
                        ProgressView(value: Double(currentAnswersCount), total: Double(totalAnswersNeeded))
                            .progressViewStyle(LinearProgressViewStyle(tint: .white))
                            .scaleEffect(y: 2)
                            .padding(.horizontal, 40)
                    }
                    .opacity(showingAnswerFieldChicharoo ? 1 : 0)
                    .padding(.bottom, 20)
                }
                
                Spacer(minLength: 20)
            }
        }
        .onAppear {
            startAnimationsChicharoo()
        }
        .onTapGesture {
            isTextFieldFocused = false
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeOut(duration: 0.8)) {
            animationOffsetChicharoo = 0
            animationOpacityChicharoo = 1
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                showingQuestionChicharoo = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.easeOut(duration: 0.8)) {
                showingAnswerFieldChicharoo = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isTextFieldFocused = true
            }
        }
    }
    
    private func submitAnswerChicharoo() {
        let trimmedAnswer = playerAnswerChicharoo.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedAnswer.isEmpty else { return }
        
        gameManagerChicharoo.submitAnswerChicharoo(answerText: trimmedAnswer)
        playerAnswerChicharoo = ""
        
        showingQuestionChicharoo = false
        showingAnswerFieldChicharoo = false
        
        if gameManagerChicharoo.currentStateChicharoo == .gameplayChicharoo {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                startAnimationsChicharoo()
            }
        }
    }
}

struct CustomTextFieldStyleChicharoo: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .font(.system(size: 18, weight: .medium, design: .rounded))
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            )
    }
}

struct SubmitButtonStyleChicharoo: ButtonStyle {
    let isEnabledChicharoo: Bool
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 40)
            .padding(.vertical, 15)
            .background(
                Capsule()
                    .fill(isEnabledChicharoo ? Color.green : Color.gray)
                    .shadow(
                        color: (isEnabledChicharoo ? Color.green : Color.gray).opacity(0.3),
                        radius: 8,
                        x: 0,
                        y: 4
                    )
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
        PlayerChicharoo(nameChicharoo: "Charlie", avatarChicharoo: "🐥")
    ]
    gameManager.startNewGameChicharoo()
    
    return GameplayViewChicharoo(gameManagerChicharoo: gameManager)
}
