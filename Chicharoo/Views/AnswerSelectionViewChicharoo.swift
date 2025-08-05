import SwiftUI

struct AnswerSelectionViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var animationOffsetChicharoo: CGFloat = 50
    @State private var animationOpacityChicharoo: Double = 0
    @State private var selectedAnswerIdChicharoo: UUID? = nil
    @State private var showingAnswersChicharoo: Bool = false
    
    var body: some View {
        ZStack {
            
            VStack(spacing: 25) {
                if let host = gameManagerChicharoo.getCurrentHostChicharoo() {
                    VStack(spacing: 10) {
                        Text("🏆")
                            .font(.system(size: 40))
                            .offset(y: animationOffsetChicharoo)
                            .opacity(animationOpacityChicharoo)
                        
                        Text("\(host.nameChicharoo), Choose Your Favorite!")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .offset(y: animationOffsetChicharoo)
                            .opacity(animationOpacityChicharoo)
                        
                        HStack(spacing: 10) {
                            Image(host.avatarChicharoo)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24, height: 24)
                                .clipShape(Circle())
                            
                            Text("Host")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .padding(.horizontal, 15)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.2))
                        )
                        .offset(y: animationOffsetChicharoo)
                        .opacity(animationOpacityChicharoo)
                    }
                    .padding(.top, 20)
                }
                
                if let currentRound = gameManagerChicharoo.currentRoundChicharoo {
                    VStack(spacing: 10) {
                        Text("Question")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Text(currentRound.questionChicharoo.textChicharoo)
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .lineLimit(nil)
                            .padding(.horizontal, 20)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 15)
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.white.opacity(0.15))
                    )
                    .padding(.horizontal, 20)
                    .offset(y: animationOffsetChicharoo)
                    .opacity(animationOpacityChicharoo)
                }
                
                ScrollView {
                    LazyVStack(spacing: 15) {
                        if let currentRound = gameManagerChicharoo.currentRoundChicharoo {
                            ForEach(Array(currentRound.answersChicharoo.enumerated()), id: \.element.id) { index, answer in
                                AnswerCardChicharoo(
                                    answerChicharoo: answer,
                                    indexChicharoo: index + 1,
                                    isSelectedChicharoo: selectedAnswerIdChicharoo == answer.id,
                                    onSelectChicharoo: {
                                        selectAnswerChicharoo(answer)
                                    }
                                )
                                .opacity(showingAnswersChicharoo ? 1 : 0)
                                .offset(y: showingAnswersChicharoo ? 0 : 30)
                                .animation(
                                    .easeOut(duration: 0.6).delay(Double(index) * 0.1),
                                    value: showingAnswersChicharoo
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .frame(maxHeight: 400)
                
                Spacer()
                
                Text("Tap your favorite answer")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.8))
                    .offset(y: animationOffsetChicharoo)
                    .opacity(animationOpacityChicharoo)
                    .padding(.bottom, 30)
            }
        }
        .onAppear {
            startAnimationsChicharoo()
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeOut(duration: 0.8)) {
            animationOffsetChicharoo = 0
            animationOpacityChicharoo = 1
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            showingAnswersChicharoo = true
        }
    }
    
    private func selectAnswerChicharoo(_ answer: AnswerChicharoo) {
        selectedAnswerIdChicharoo = answer.id
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            gameManagerChicharoo.selectAnswerChicharoo(answer)
        }
    }
}

struct AnswerCardChicharoo: View {
    let answerChicharoo: AnswerChicharoo
    let indexChicharoo: Int
    let isSelectedChicharoo: Bool
    let onSelectChicharoo: () -> Void
    
    @State private var isPressed: Bool = false
    
    var body: some View {
        Button(action: onSelectChicharoo) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Answer \(indexChicharoo)")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    if isSelectedChicharoo {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.green)
                    }
                }
                
                Text(answerChicharoo.textChicharoo)
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(nil)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color(.systemBackground))
                    .shadow(
                        color: isSelectedChicharoo ? .green.opacity(0.3) : .black.opacity(0.1),
                        radius: isSelectedChicharoo ? 10 : 5,
                        x: 0,
                        y: isSelectedChicharoo ? 6 : 3
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(
                                isSelectedChicharoo ? Color.green : Color.clear,
                                lineWidth: 2
                            )
                    )
            )
        }
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .scaleEffect(isSelectedChicharoo ? 1.02 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelectedChicharoo)
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
    }
}
