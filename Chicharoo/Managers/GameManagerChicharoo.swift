import SwiftUI
import Foundation

@MainActor
class GameManagerChicharoo: ObservableObject {
    @Published var currentStateChicharoo: GameStateChicharoo = .loadingChicharoo
    @Published var playersChicharoo: [PlayerChicharoo] = []
    @Published var currentRoundChicharoo: GameRoundChicharoo?
    @Published var gameRoundsChicharoo: [GameRoundChicharoo] = []
    @Published var currentHostIndexChicharoo: Int = 0
    @Published var currentPlayerIndexChicharoo: Int = 0
    @Published var settingsChicharoo: GameSettingsChicharoo = .defaultChicharoo
    @Published var isGameActiveChicharoo: Bool = false
    @Published var winnerChicharoo: PlayerChicharoo?
    @Published var showingSettingsChicharoo: Bool = false
    @Published var showingRulesChicharoo: Bool = false
    
    private let questionsManagerChicharoo = QuestionsManagerChicharoo()
    private var usedAvatarsChicharoo: [String] = []
    private var availableAvatarsChicharoo: [String] = []
    
    init() {
        loadSettingsChicharoo()
        resetAvatarPoolChicharoo()
    }
    
    func changeStateChicharoo(to newState: GameStateChicharoo) {
        withAnimation(.easeInOut(duration: 0.5)) {
            currentStateChicharoo = newState
        }
    }
    
    func checkInitialStateChicharoo() {
        DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 3...6)) {
            let hasSeenOnboarding = UserDefaults.standard.bool(forKey: UserDefaultsKeysChicharoo.hasSeenOnboarding)
            
            if hasSeenOnboarding {
                self.changeStateChicharoo(to: .mainMenuChicharoo)
            } else {
                self.changeStateChicharoo(to: .onboardingChicharoo)
            }
        }
    }
    
    func addPlayerChicharoo(nameChicharoo: String) {
        guard playersChicharoo.count < settingsChicharoo.maxPlayersChicharoo else { return }
        
        let avatarChicharoo = getNextAvatarChicharoo()
        let newPlayer = PlayerChicharoo(
            nameChicharoo: nameChicharoo,
            avatarChicharoo: avatarChicharoo
        )
        playersChicharoo.append(newPlayer)
    }
    
    func removePlayerChicharoo(at index: Int) {
        guard index < playersChicharoo.count else { return }
        playersChicharoo.remove(at: index)
    }
    
    func canStartGameChicharoo() -> Bool {
        return playersChicharoo.count >= settingsChicharoo.minPlayersChicharoo
    }
    
    func startNewGameChicharoo() {
        guard canStartGameChicharoo() else { return }
        
        for i in 0..<playersChicharoo.count {
            playersChicharoo[i].scoreChicharoo = 0
        }
        
        currentHostIndexChicharoo = playersChicharoo.count - 1
        currentPlayerIndexChicharoo = 0
        
        gameRoundsChicharoo = []
        isGameActiveChicharoo = true
        winnerChicharoo = nil
        
        startNewRoundChicharoo()
    }
    
    func startNewRoundChicharoo() {
        guard let question = questionsManagerChicharoo.getRandomQuestionChicharoo() else {
            endGameChicharoo()
            return
        }
        
        let hostPlayerId = playersChicharoo[currentHostIndexChicharoo].id
        currentRoundChicharoo = GameRoundChicharoo(
            questionChicharoo: question,
            hostPlayerIdChicharoo: hostPlayerId
        )
        
        currentPlayerIndexChicharoo = 0
        skipHostPlayerChicharoo()
        
        changeStateChicharoo(to: .gameplayChicharoo)
    }
    
    func submitAnswerChicharoo(answerText: String) {
        guard let currentRound = currentRoundChicharoo,
              currentPlayerIndexChicharoo < playersChicharoo.count else { return }
        
        let currentPlayer = playersChicharoo[currentPlayerIndexChicharoo]
        
        guard currentPlayer.id != currentRound.hostPlayerIdChicharoo else {
            moveToNextPlayerChicharoo()
            return
        }
        
        let answer = AnswerChicharoo(
            textChicharoo: answerText,
            playerIdChicharoo: currentPlayer.id,
            playerNameChicharoo: currentPlayer.nameChicharoo
        )
        
        currentRoundChicharoo?.answersChicharoo.append(answer)
        moveToNextPlayerChicharoo()
    }
    
    private func moveToNextPlayerChicharoo() {
        currentPlayerIndexChicharoo += 1
        skipHostPlayerChicharoo()
        
        if currentPlayerIndexChicharoo >= playersChicharoo.count {
            currentRoundChicharoo?.answersChicharoo.shuffle()
            changeStateChicharoo(to: .answerSelectionChicharoo)
        }
    }
    
    private func skipHostPlayerChicharoo() {
        guard let currentRound = currentRoundChicharoo else { return }
        
        while currentPlayerIndexChicharoo < playersChicharoo.count &&
              playersChicharoo[currentPlayerIndexChicharoo].id == currentRound.hostPlayerIdChicharoo {
            currentPlayerIndexChicharoo += 1
        }
    }
    
    func selectAnswerChicharoo(_ answer: AnswerChicharoo) {
        currentRoundChicharoo?.selectedAnswerChicharoo = answer
        
        if let playerIndex = playersChicharoo.firstIndex(where: { $0.id == answer.playerIdChicharoo }) {
            playersChicharoo[playerIndex].scoreChicharoo += 1
        }
        
        if let completedRound = currentRoundChicharoo {
            gameRoundsChicharoo.append(completedRound)
        }
        
        if let winner = playersChicharoo.first(where: { $0.scoreChicharoo >= settingsChicharoo.winningScoreChicharoo }) {
            winnerChicharoo = winner
            endGameChicharoo()
        } else {
            moveToNextHostChicharoo()
            changeStateChicharoo(to: .scoreDisplayChicharoo)
        }
    }
    
    private func moveToNextHostChicharoo() {
        currentHostIndexChicharoo = (currentHostIndexChicharoo + 1) % playersChicharoo.count
    }
    
    func continueToNextRoundChicharoo() {
        startNewRoundChicharoo()
    }
    
    private func endGameChicharoo() {
        isGameActiveChicharoo = false
        changeStateChicharoo(to: .gameEndChicharoo)
    }
    
    func returnToMainMenuChicharoo() {
        playersChicharoo = []
        currentRoundChicharoo = nil
        gameRoundsChicharoo = []
        isGameActiveChicharoo = false
        winnerChicharoo = nil
        changeStateChicharoo(to: .mainMenuChicharoo)
    }
    
    func getCurrentPlayerChicharoo() -> PlayerChicharoo? {
        guard currentPlayerIndexChicharoo < playersChicharoo.count else { return nil }
        return playersChicharoo[currentPlayerIndexChicharoo]
    }
    
    func getCurrentHostChicharoo() -> PlayerChicharoo? {
        guard currentHostIndexChicharoo < playersChicharoo.count else { return nil }
        return playersChicharoo[currentHostIndexChicharoo]
    }
    
    func getSortedPlayersChicharoo() -> [PlayerChicharoo] {
        return playersChicharoo.sorted { $0.scoreChicharoo > $1.scoreChicharoo }
    }
    
    private func loadSettingsChicharoo() {
        if let data = UserDefaults.standard.data(forKey: UserDefaultsKeysChicharoo.gameSettings),
           let settings = try? JSONDecoder().decode(GameSettingsChicharoo.self, from: data) {
            settingsChicharoo = settings
        }
    }
    
    func saveSettingsChicharoo() {
        if let data = try? JSONEncoder().encode(settingsChicharoo) {
            UserDefaults.standard.set(data, forKey: UserDefaultsKeysChicharoo.gameSettings)
        }
    }
    
    func updateWinningScoreChicharoo(_ score: Int) {
        settingsChicharoo.winningScoreChicharoo = max(1, min(20, score))
        saveSettingsChicharoo()
    }
    
    private func resetAvatarPoolChicharoo() {
        availableAvatarsChicharoo = AvatarChicharoo.availableChicharoo
        availableAvatarsChicharoo.shuffle()
        usedAvatarsChicharoo = []
    }
    
    private func getNextAvatarChicharoo() -> String {
        if availableAvatarsChicharoo.isEmpty {
            resetAvatarPoolChicharoo()
        }
        
        if playersChicharoo.isEmpty {
            let avatar = availableAvatarsChicharoo.removeFirst()
            usedAvatarsChicharoo.append(avatar)
            return avatar
        }
        
        let lastUsedAvatar = playersChicharoo.last?.avatarChicharoo
        
        var selectedAvatar: String
        if let lastAvatar = lastUsedAvatar,
           let differentAvatar = availableAvatarsChicharoo.first(where: { $0 != lastAvatar }) {
            selectedAvatar = differentAvatar
            if let index = availableAvatarsChicharoo.firstIndex(of: selectedAvatar) {
                availableAvatarsChicharoo.remove(at: index)
            }
        } else {
            selectedAvatar = availableAvatarsChicharoo.removeFirst()
        }
        
        usedAvatarsChicharoo.append(selectedAvatar)
        return selectedAvatar
    }
}