import SwiftUI
import Foundation

enum GameStateChicharoo: CaseIterable {
    case loadingChicharoo
    case onboardingChicharoo 
    case mainMenuChicharoo
    case playerSetupChicharoo
    case gameplayChicharoo
    case answerSelectionChicharoo
    case scoreDisplayChicharoo
    case gameEndChicharoo
}

struct PlayerChicharoo: Identifiable, Codable {
    var id = UUID()
    var nameChicharoo: String
    var avatarChicharoo: String
    var scoreChicharoo: Int = 0
    var isHostChicharoo: Bool = false
    
    init(nameChicharoo: String, avatarChicharoo: String, isHostChicharoo: Bool = false) {
        self.nameChicharoo = nameChicharoo
        self.avatarChicharoo = avatarChicharoo
        self.isHostChicharoo = isHostChicharoo
    }
}

struct QuestionChicharoo: Identifiable, Codable {
    var id = UUID()
    let textChicharoo: String
    var isUsedChicharoo: Bool = false
    
    init(textChicharoo: String) {
        self.textChicharoo = textChicharoo
    }
}

struct AnswerChicharoo: Identifiable, Codable {
    var id = UUID()
    let textChicharoo: String
    let playerIdChicharoo: UUID
    let playerNameChicharoo: String
    
    init(textChicharoo: String, playerIdChicharoo: UUID, playerNameChicharoo: String) {
        self.textChicharoo = textChicharoo
        self.playerIdChicharoo = playerIdChicharoo
        self.playerNameChicharoo = playerNameChicharoo
    }
}

struct GameRoundChicharoo: Identifiable, Codable {
    var id = UUID()
    let questionChicharoo: QuestionChicharoo
    var answersChicharoo: [AnswerChicharoo] = []
    var selectedAnswerChicharoo: AnswerChicharoo?
    var hostPlayerIdChicharoo: UUID
    
    init(questionChicharoo: QuestionChicharoo, hostPlayerIdChicharoo: UUID) {
        self.questionChicharoo = questionChicharoo
        self.hostPlayerIdChicharoo = hostPlayerIdChicharoo
    }
}

struct GameSettingsChicharoo: Codable {
    var winningScoreChicharoo: Int = 5
    var maxPlayersChicharoo: Int = 20
    var minPlayersChicharoo: Int = 3
    
    static let defaultChicharoo = GameSettingsChicharoo()
}

struct AvatarChicharoo {
    static let availableChicharoo: [String] = [
        "ava1Chicharoo", "ava2Chicharoo", "ava3Chicharoo", 
        "ava4Chicharoo", "ava5Chicharoo"
    ]
    
    static func randomChicharoo() -> String {
        return availableChicharoo.randomElement() ?? "ava1Chicharoo"
    }
}

struct UserDefaultsKeysChicharoo {
    static let hasSeenOnboarding = "hasSeenOnboardingChicharoo"
    static let gameSettings = "gameSettingsChicharoo"
    static let playerNames = "savedPlayerNamesChicharoo"
}
