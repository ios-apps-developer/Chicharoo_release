import SwiftUI

struct LoadingViewChicharoo: View {
    @State private var rotationAngleChicharoo: Double = 0
    @State private var scaleChicharoo: CGFloat = 0.8
    @State private var opacityChicharoo: Double = 0.0
    
    var body: some View {
        ZStack {
            VStack(spacing: 30) {
                ZStack {
                    Circle()
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [.white, .clear]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 4
                        )
                        .frame(width: 300, height: 300)
                        .rotationEffect(.degrees(rotationAngleChicharoo))
                    
                    Image("character2Chicharoo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                        .scaleEffect(scaleChicharoo)
                }
                .opacity(opacityChicharoo)
                
                VStack(spacing: 8) {
                    Text("Chicharoo")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .opacity(opacityChicharoo)
                    
                    Text("Ultimate Party Game")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .opacity(opacityChicharoo)
                }
                
                HStack(spacing: 8) {
                    ForEach(0..<3, id: \.self) { index in
                        Circle()
                            .fill(Color.white)
                            .frame(width: 12, height: 12)
                            .scaleEffect(scaleChicharoo)
                            .animation(
                                .easeInOut(duration: 0.8)
                                .repeatForever()
                                .delay(Double(index) * 0.2),
                                value: scaleChicharoo
                            )
                    }
                }
                .opacity(opacityChicharoo)
            }
        }
        .onAppear {
            startAnimationsChicharoo()
        }
    }
    
    private func startAnimationsChicharoo() {
        withAnimation(.easeInOut(duration: 1.0)) {
            opacityChicharoo = 1.0
        }
        
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
            scaleChicharoo = 1.2
        }
        
        withAnimation(.linear(duration: 3.0).repeatForever(autoreverses: false)) {
            rotationAngleChicharoo = 360
        }
    }
}

#Preview {
    ZStack {
        Image("bg_mainChicharoo")
            .resizable()
            .ignoresSafeArea(.all)
        LoadingViewChicharoo()
    }
}
