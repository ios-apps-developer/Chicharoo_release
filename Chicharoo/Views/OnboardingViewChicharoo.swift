import SwiftUI

struct OnboardingViewChicharoo: View {
    @ObservedObject var gameManagerChicharoo: GameManagerChicharoo
    @State private var currentPageChicharoo: Int = 0
    @State private var dragOffsetChicharoo: CGFloat = 0
    
    private let onboardingPagesChicharoo: [OnboardingPageChicharoo] = [
        OnboardingPageChicharoo(
            titleChicharoo: "Welcome to Chicharoo!",
            descriptionChicharoo: "The ultimate party game where creativity meets laughter. Gather your friends and get ready for endless fun!",
            iconChicharoo: "ava3Chicharoo",
            colorChicharoo: .purple
        ),
        OnboardingPageChicharoo(
            titleChicharoo: "How to Play",
            descriptionChicharoo: "Players take turns answering quirky questions while one person acts as the host who picks the funniest answer!",
            iconChicharoo: "ava4Chicharoo",
            colorChicharoo: .blue
        ),
        OnboardingPageChicharoo(
            titleChicharoo: "Score Points",
            descriptionChicharoo: "Get creative with your answers! The host chooses their favorite response, and that player earns a point.",
            iconChicharoo: "ava2Chicharoo",
            colorChicharoo: .orange
        ),
        OnboardingPageChicharoo(
            titleChicharoo: "Win Together",
            descriptionChicharoo: "First player to reach the target score wins! But remember, everyone wins when you're having fun together.",
            iconChicharoo: "ava1Chicharoo",
            colorChicharoo: .green
        )
    ]
    
    var body: some View {
        ZStack {
            VStack(spacing: 40) {
                Spacer()
                
                TabView(selection: $currentPageChicharoo) {
                    ForEach(Array(onboardingPagesChicharoo.enumerated()), id: \.offset) { index, page in
                        OnboardingPageContentChicharoo(pageChicharoo: page)
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .frame(maxHeight: 400)
                
                Spacer()
                
                HStack(spacing: 12) {
                    ForEach(0..<onboardingPagesChicharoo.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentPageChicharoo ? Color.white : Color.white.opacity(0.4))
                            .frame(width: 12, height: 12)
                            .scaleEffect(index == currentPageChicharoo ? 1.2 : 1.0)
                            .animation(.easeInOut(duration: 0.3), value: currentPageChicharoo)
                    }
                }
                .padding(.bottom, 20)
                
                HStack {
                    if currentPageChicharoo > 0 {
                        Button("Previous") {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                currentPageChicharoo -= 1
                            }
                        }
                        .foregroundColor(.white)
                        .padding()
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.2))
                        )
                    }
                    
                    Spacer()
                    
                    if currentPageChicharoo < onboardingPagesChicharoo.count - 1 {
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
                                .fill(Color.yellow.opacity(0.9))
                        )
                    } else {
                        Button("Get Started") {
                            completeOnboardingChicharoo()
                        }
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                        .padding(.horizontal, 30)
                        .padding(.vertical, 15)
                        .background(
                            Capsule()
                                .fill(Color.yellow.opacity(0.9))
                        )
                    }
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 4)
            }
        }
    }
    
    private func completeOnboardingChicharoo() {
        UserDefaults.standard.set(true, forKey: UserDefaultsKeysChicharoo.hasSeenOnboarding)
        gameManagerChicharoo.changeStateChicharoo(to: .mainMenuChicharoo)
    }
}

struct OnboardingPageChicharoo {
    let titleChicharoo: String
    let descriptionChicharoo: String
    let iconChicharoo: String
    let colorChicharoo: Color
}

struct OnboardingPageContentChicharoo: View {
    let pageChicharoo: OnboardingPageChicharoo
    @State private var animationOffsetChicharoo: CGFloat = 50
    @State private var animationOpacityChicharoo: Double = 0
    
    var body: some View {
        VStack(spacing: 30) {
            Image(pageChicharoo.iconChicharoo)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
            
            Text(pageChicharoo.titleChicharoo)
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .offset(y: animationOffsetChicharoo)
                .opacity(animationOpacityChicharoo)
            
            Text(pageChicharoo.descriptionChicharoo)
                .font(.system(size: 18, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .padding(.horizontal, 40)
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
    OnboardingViewChicharoo(gameManagerChicharoo: GameManagerChicharoo())
    }
}
