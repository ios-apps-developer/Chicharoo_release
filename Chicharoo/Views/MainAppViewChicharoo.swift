import SwiftUI

struct MainAppViewChicharoo: View {
    @StateObject private var gameManagerChicharoo = GameManagerChicharoo()
    
    var body: some View {
        ZStack {
            Image("bg_mainChicharoo")
                .resizable()
                .ignoresSafeArea(.all)
            
            Group {
                switch gameManagerChicharoo.currentStateChicharoo {
                case .loadingChicharoo:
                    LoadingViewChicharoo()
                        .transition(.opacity)
                    
                case .onboardingChicharoo:
                    OnboardingViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .move(edge: .trailing).combined(with: .opacity),
                            removal: .move(edge: .leading).combined(with: .opacity)
                        ))
                    
                case .mainMenuChicharoo:
                    MainMenuViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .move(edge: .bottom).combined(with: .opacity),
                            removal: .move(edge: .top).combined(with: .opacity)
                        ))
                    
                case .playerSetupChicharoo:
                    PlayerSetupViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .move(edge: .trailing).combined(with: .opacity),
                            removal: .move(edge: .leading).combined(with: .opacity)
                        ))
                    
                case .gameplayChicharoo:
                    GameplayViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .move(edge: .bottom).combined(with: .opacity),
                            removal: .move(edge: .top).combined(with: .opacity)
                        ))
                    
                case .answerSelectionChicharoo:
                    AnswerSelectionViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .move(edge: .trailing).combined(with: .opacity),
                            removal: .move(edge: .leading).combined(with: .opacity)
                        ))
                    
                case .scoreDisplayChicharoo:
                    ScoreDisplayViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .scale.combined(with: .opacity),
                            removal: .opacity
                        ))
                    
                case .gameEndChicharoo:
                    GameEndViewChicharoo(gameManagerChicharoo: gameManagerChicharoo)
                        .transition(.asymmetric(
                            insertion: .scale.combined(with: .opacity),
                            removal: .opacity
                        ))
                }
            }
            .animation(.easeInOut(duration: 0.5), value: gameManagerChicharoo.currentStateChicharoo)
        }
        .onAppear {
            gameManagerChicharoo.checkInitialStateChicharoo()
        }
        .preferredColorScheme(.dark)
        .statusBarHidden(true)
    }
}

#Preview {
    MainAppViewChicharoo()
}
