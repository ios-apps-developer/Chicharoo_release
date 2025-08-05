import SwiftUI

struct MainMenuViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var buttonScaleChicharoo: CGFloat = 1.0
    @State private var titleOffsetChicharoo: CGFloat = -50
    @State private var titleOpacityChicharoo: Double = 0
    @State private var buttonsOffsetChicharoo: CGFloat = 50
    @State private var buttonsOpacityChicharoo: Double = 0
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Spacer()
                VStack(spacing: 15) {
                    Image("character1Chicharoo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 180)
                        .offset(y: titleOffsetChicharoo)
                        .opacity(titleOpacityChicharoo)
                    
                    Text("Chicharoo")
                        .font(.system(size: 42, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .offset(y: titleOffsetChicharoo)
                        .opacity(titleOpacityChicharoo)
                    
                    Text("Ultimate Party Game")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .offset(y: titleOffsetChicharoo)
                        .opacity(titleOpacityChicharoo)
                }
                
                Spacer()
                
                VStack(spacing: 20) {
                    MainMenuButtonChicharoo(
                        titleChicharoo: "Start New Game",
                        iconChicharoo: "play.circle.fill",
                        colorChicharoo: .green,
                        actionChicharoo: {
                            gameManagerChicharoo.changeStateChicharoo(to: .playerSetupChicharoo)
                        }
                    )
                    
                    MainMenuButtonChicharoo(
                        titleChicharoo: "Game Rules",
                        iconChicharoo: "info.circle.fill",
                        colorChicharoo: .blue,
                        actionChicharoo: {
                            gameManagerChicharoo.showingRulesChicharoo = true
                        }
                    )
                    
                    MainMenuButtonChicharoo(
                        titleChicharoo: "Settings",
                        iconChicharoo: "gearshape.fill",
                        colorChicharoo: .orange,
                        actionChicharoo: {
                            gameManagerChicharoo.showingSettingsChicharoo = true
                        }
                    )
                }
                .offset(y: buttonsOffsetChicharoo)
                .opacity(buttonsOpacityChicharoo)
                
                Spacer()
                
                Text("Version 1.0")
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(.white.opacity(0.6))
                    .offset(y: buttonsOffsetChicharoo)
                    .opacity(buttonsOpacityChicharoo)
            }
            .padding(.horizontal, 30)
        }
        .onAppear {
            startAnimationsChicharoo()
        }
        .sheet(isPresented: $gameManagerChicharoo.showingRulesChicharoo) {
            GameRulesViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
        }
        .sheet(isPresented: $gameManagerChicharoo.showingSettingsChicharoo) {
            SettingsViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeOut(duration: 0.8)) {
            titleOffsetChicharoo = 0
            titleOpacityChicharoo = 1
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.easeOut(duration: 0.8)) {
                buttonsOffsetChicharoo = 0
                buttonsOpacityChicharoo = 1
            }
        }
    }
}

struct MainMenuButtonChicharoo: View {
    let titleChicharoo: String
    let iconChicharoo: String
    let colorChicharoo: Color
    let actionChicharoo: () -> Void
    
    @State private var isPressed: Bool = false
    
    var body: some View {
        Button(action: actionChicharoo) {
            HStack(spacing: 15) {
                Image(systemName: iconChicharoo)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(titleChicharoo)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                
                Spacer()
            }
            .padding(.horizontal, 25)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                colorChicharoo.opacity(0.8),
                                colorChicharoo.opacity(0.6)
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .shadow(color: colorChicharoo.opacity(0.3), radius: 8, x: 0, y: 4)
            )
        }
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
    }
}

#Preview {
    ZStack {
        Image("bg_mainChicharoo")
            .resizable()
            .ignoresSafeArea(.all)
        MainMenuViewChicharoo(gameManagerChicharoo: GameManagerChicharoo())
    }
}
