import SwiftUI

struct GameRulesViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @Environment(\.dismiss) private var dismiss
    @State private var currentPageChicharoo: Int = 0
    
    private let rulesPageChicharoo: [RulesPageChicharoo] = [
        RulesPageChicharoo(
            titleChicharoo: "Game Setup",
            contentChicharoo: "• Add 3-20 players\n• Each player gets a random avatar\n• The last player becomes the first host",
            iconChicharoo: "ava2Chicharoo",
            colorChicharoo: .blue
        ),
        RulesPageChicharoo(
            titleChicharoo: "Answering Questions",
            contentChicharoo: "• The app shows a quirky question\n• All players except the host write answers\n• Pass the device around for each answer\n• Be creative and funny!",
            iconChicharoo: "ava1Chicharoo",
            colorChicharoo: .green
        ),
        RulesPageChicharoo(
            titleChicharoo: "Choosing Winners",
            contentChicharoo: "• The host sees all answers (shuffled)\n• Host picks their favorite answer\n• The author gets 1 point\n• Host role passes to next player",
            iconChicharoo: "ava3Chicharoo",
            colorChicharoo: .orange
        ),
        RulesPageChicharoo(
            titleChicharoo: "Victory Conditions",
            contentChicharoo: "• First player to reach target score wins\n• Target score can be changed in settings\n• Default winning score is 5 points\n• Play as many rounds as you want!",
            iconChicharoo: "ava5Chicharoo",
            colorChicharoo: .purple
        )
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                Image("bg_mainChicharoo")
                    .resizable()
                    .ignoresSafeArea(.all)
                VStack(spacing: 30) {
                    VStack(spacing: 10) {
                        Text("📖")
                            .font(.system(size: 50))
                        
                        Text("How to Play")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    .padding(.top, 20)
                    
                    TabView(selection: $currentPageChicharoo) {
                        ForEach(Array(rulesPageChicharoo.enumerated()), id: \.offset) { index, page in
                            RulesPageContentChicharoo(pageChicharoo: page)
                                .tag(index)
                        }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                    .frame(maxHeight: 400)
                    
                    HStack(spacing: 12) {
                        ForEach(0..<rulesPageChicharoo.count, id: \.self) { index in
                            Circle()
                                .fill(index == currentPageChicharoo ? Color.white : Color.white.opacity(0.4))
                                .frame(width: 12, height: 12)
                                .scaleEffect(index == currentPageChicharoo ? 1.2 : 1.0)
                                .animation(.easeInOut(duration: 0.3), value: currentPageChicharoo)
                        }
                    }
                    
                    HStack {
                        if currentPageChicharoo > 0 {
                            Button("Previous") {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    currentPageChicharoo -= 1
                                }
                            }
                            .foregroundColor(.white)
                            .padding()
                        }
                        
                        Spacer()
                        
                        if currentPageChicharoo < rulesPageChicharoo.count - 1 {
                            Button("Next") {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    currentPageChicharoo += 1
                                }
                            }
                            .foregroundColor(.white)
                            .fontWeight(.semibold)
                            .padding()
                            .background(
                                Capsule()
                                    .fill(Color.white.opacity(0.2))
                            )
                        } else {
                            Button("Got It!") {
                                dismiss()
                            }
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 15)
                            .background(
                                Capsule()
                                    .fill(Color.white.opacity(0.3))
                            )
                        }
                    }
                    .padding(.horizontal, 30)
                    
                    Spacer()
                }
            }
            .animation(.easeInOut(duration: 0.5), value: currentPageChicharoo)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

struct RulesPageChicharoo {
    let titleChicharoo: String
    let contentChicharoo: String
    let iconChicharoo: String
    let colorChicharoo: Color
}

struct RulesPageContentChicharoo: View {
    let pageChicharoo: RulesPageChicharoo
    @State private var animationOffsetChicharoo: CGFloat = 50
    @State private var animationOpacityChicharoo: Double = 0
    
    var body: some View {
        VStack(spacing: 25) {
            Image(pageChicharoo.iconChicharoo)
                .resizable()
                .scaledToFit()
                .frame(height: 100)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
            
            Text(pageChicharoo.titleChicharoo)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
            
            Text(pageChicharoo.contentChicharoo)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.leading)
                .lineLimit(nil)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, 30)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                animationOffsetChicharoo = 0
                animationOpacityChicharoo = 1
            }
        }
        .onDisappear {
            animationOffsetChicharoo = 50
            animationOpacityChicharoo = 0
        }
    }
}

#Preview {
    ZStack {
        Image("bg_mainChicharoo")
            .resizable()
            .ignoresSafeArea(.all)
        GameRulesViewChicharoo(gameManagerChicharoo: GameManagerChicharoo())
    }
}
