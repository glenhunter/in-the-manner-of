//
//  Models.swift
//  InTheMannerOf
//
//  Data models for the adverb game
//

import Foundation

enum Difficulty: String, Codable, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var displayName: String {
        rawValue
    }
}

struct Adverb: Identifiable, Codable, Hashable {
    let id: UUID
    let word: String
    let definition: String
    let difficulty: Difficulty

    init(word: String, definition: String, difficulty: Difficulty) {
        self.id = UUID()
        self.word = word
        self.definition = definition
        self.difficulty = difficulty
    }
}

@Observable
class WordBank {
    private(set) var allWords: [Adverb] = []
    private(set) var usedWordIDs: Set<UUID> = []

    init() {
        loadWords()
        loadUsedWords()
    }

    // Get available words for a specific difficulty
    func availableWords(for difficulty: Difficulty) -> [Adverb] {
        allWords.filter { $0.difficulty == difficulty && !usedWordIDs.contains($0.id) }
    }

    // Get all available words (for random mode)
    var availableWords: [Adverb] {
        allWords.filter { !usedWordIDs.contains($0.id) }
    }

    // Get a random word for the given difficulty
    func getRandomWord(difficulty: Difficulty?) -> Adverb? {
        let words: [Adverb]
        if let difficulty = difficulty {
            words = availableWords(for: difficulty)
        } else {
            words = availableWords
        }
        return words.randomElement()
    }

    // Mark a word as used
    func markAsUsed(_ adverb: Adverb) {
        usedWordIDs.insert(adverb.id)
        saveUsedWords()
    }

    // Reset used words for a specific difficulty
    func resetUsedWords(for difficulty: Difficulty) {
        let wordsToReset = allWords.filter { $0.difficulty == difficulty }
        wordsToReset.forEach { usedWordIDs.remove($0.id) }
        saveUsedWords()
    }

    // Reset all used words
    func resetAllUsedWords() {
        usedWordIDs.removeAll()
        saveUsedWords()
    }

    // Statistics
    func usedCount(for difficulty: Difficulty) -> Int {
        allWords.filter { $0.difficulty == difficulty && usedWordIDs.contains($0.id) }.count
    }

    func totalCount(for difficulty: Difficulty) -> Int {
        allWords.filter { $0.difficulty == difficulty }.count
    }

    func availableCount(for difficulty: Difficulty) -> Int {
        totalCount(for: difficulty) - usedCount(for: difficulty)
    }

    // MARK: - Persistence

    private func loadWords() {
        // For now, create sample data
        // Later this will load from a JSON file or database
        allWords = Self.sampleWords()
    }

    private func saveUsedWords() {
        let ids = Array(usedWordIDs).map { $0.uuidString }
        UserDefaults.standard.set(ids, forKey: "usedWordIDs")
    }

    private func loadUsedWords() {
        if let ids = UserDefaults.standard.array(forKey: "usedWordIDs") as? [String] {
            usedWordIDs = Set(ids.compactMap { UUID(uuidString: $0) })
        }
    }

    // MARK: - Sample Data

    static func sampleWords() -> [Adverb] {
        [
            // EASY (30 words) - Common adverbs, easy to demonstrate physically
            Adverb(word: "Angrily", definition: "In a manner showing anger or irritation", difficulty: .easy),
            Adverb(word: "Boldly", definition: "In a brave and confident manner", difficulty: .easy),
            Adverb(word: "Carefully", definition: "With attention to avoid danger or mistakes", difficulty: .easy),
            Adverb(word: "Cheerfully", definition: "In a happy and optimistic manner", difficulty: .easy),
            Adverb(word: "Clumsily", definition: "In an awkward, uncoordinated manner", difficulty: .easy),
            Adverb(word: "Eagerly", definition: "With keen interest or enthusiasm", difficulty: .easy),
            Adverb(word: "Gently", definition: "In a soft, mild, or tender manner", difficulty: .easy),
            Adverb(word: "Happily", definition: "In a happy manner; with pleasure", difficulty: .easy),
            Adverb(word: "Hungrily", definition: "In a manner showing hunger or strong desire", difficulty: .easy),
            Adverb(word: "Lazily", definition: "In a manner lacking energy or effort", difficulty: .easy),
            Adverb(word: "Loudly", definition: "With a lot of volume or noise", difficulty: .easy),
            Adverb(word: "Nervously", definition: "In an anxious or uneasy manner", difficulty: .easy),
            Adverb(word: "Proudly", definition: "With a feeling of pride or satisfaction", difficulty: .easy),
            Adverb(word: "Quickly", definition: "At a fast speed; rapidly", difficulty: .easy),
            Adverb(word: "Quietly", definition: "With little or no sound", difficulty: .easy),
            Adverb(word: "Rudely", definition: "In an impolite or disrespectful manner", difficulty: .easy),
            Adverb(word: "Sadly", definition: "In a sad manner; with sorrow", difficulty: .easy),
            Adverb(word: "Shyly", definition: "In a timid or bashful manner", difficulty: .easy),
            Adverb(word: "Sleepily", definition: "In a drowsy or tired manner", difficulty: .easy),
            Adverb(word: "Slowly", definition: "At a slow speed or pace", difficulty: .easy),
            Adverb(word: "Smoothly", definition: "In an even, flowing manner without bumps", difficulty: .easy),
            Adverb(word: "Softly", definition: "In a gentle, quiet manner", difficulty: .easy),
            Adverb(word: "Stiffly", definition: "In a rigid, inflexible manner", difficulty: .easy),
            Adverb(word: "Stupidly", definition: "In a foolish or unintelligent manner", difficulty: .easy),
            Adverb(word: "Sweetly", definition: "In a pleasant or kind manner", difficulty: .easy),
            Adverb(word: "Tiredly", definition: "In an exhausted or weary manner", difficulty: .easy),
            Adverb(word: "Warmly", definition: "In a friendly, affectionate manner", difficulty: .easy),
            Adverb(word: "Weakly", definition: "With little strength or force", difficulty: .easy),
            Adverb(word: "Wildly", definition: "In an uncontrolled, excited manner", difficulty: .easy),
            Adverb(word: "Wisely", definition: "In a manner showing good judgment", difficulty: .easy),

            // MEDIUM (40 words) - More nuanced behaviors requiring creativity
            Adverb(word: "Absentmindedly", definition: "In a distracted, forgetful manner", difficulty: .medium),
            Adverb(word: "Arrogantly", definition: "In an overly proud, superior manner", difficulty: .medium),
            Adverb(word: "Awkwardly", definition: "In a clumsy or embarrassed manner", difficulty: .medium),
            Adverb(word: "Cautiously", definition: "With care to avoid danger or risk", difficulty: .medium),
            Adverb(word: "Coldly", definition: "In an unfriendly, emotionless manner", difficulty: .medium),
            Adverb(word: "Confidently", definition: "In a self-assured manner", difficulty: .medium),
            Adverb(word: "Cunningly", definition: "In a clever, crafty manner", difficulty: .medium),
            Adverb(word: "Defensively", definition: "In a manner showing self-protection", difficulty: .medium),
            Adverb(word: "Deliberately", definition: "In an intentional, purposeful manner", difficulty: .medium),
            Adverb(word: "Delicately", definition: "In a careful, fragile manner", difficulty: .medium),
            Adverb(word: "Desperately", definition: "With urgent need or hopelessness", difficulty: .medium),
            Adverb(word: "Dramatically", definition: "In an exaggerated, theatrical manner", difficulty: .medium),
            Adverb(word: "Energetically", definition: "With great energy and enthusiasm", difficulty: .medium),
            Adverb(word: "Frantically", definition: "In a wild, panic-stricken manner", difficulty: .medium),
            Adverb(word: "Gracefully", definition: "In a smooth, elegant manner", difficulty: .medium),
            Adverb(word: "Grumpily", definition: "In a bad-tempered, irritable manner", difficulty: .medium),
            Adverb(word: "Guiltily", definition: "In a manner showing shame or regret", difficulty: .medium),
            Adverb(word: "Hesitantly", definition: "With doubt or reluctance", difficulty: .medium),
            Adverb(word: "Impatiently", definition: "Without patience; restlessly", difficulty: .medium),
            Adverb(word: "Joyfully", definition: "With great happiness and delight", difficulty: .medium),
            Adverb(word: "Mischievously", definition: "In a playfully naughty manner", difficulty: .medium),
            Adverb(word: "Mysteriously", definition: "In a strange or unexplained way", difficulty: .medium),
            Adverb(word: "Painfully", definition: "With physical or emotional pain", difficulty: .medium),
            Adverb(word: "Playfully", definition: "In a fun, lighthearted manner", difficulty: .medium),
            Adverb(word: "Politely", definition: "In a courteous, well-mannered way", difficulty: .medium),
            Adverb(word: "Powerfully", definition: "With great strength or force", difficulty: .medium),
            Adverb(word: "Reluctantly", definition: "Unwillingly; with hesitation", difficulty: .medium),
            Adverb(word: "Romantically", definition: "In a loving, passionate manner", difficulty: .medium),
            Adverb(word: "Sarcastically", definition: "With mocking or ironic speech", difficulty: .medium),
            Adverb(word: "Seriously", definition: "In a solemn, earnest manner", difficulty: .medium),
            Adverb(word: "Shamelessly", definition: "Without embarrassment or guilt", difficulty: .medium),
            Adverb(word: "Silently", definition: "Without making any sound", difficulty: .medium),
            Adverb(word: "Suspiciously", definition: "With distrust or doubt", difficulty: .medium),
            Adverb(word: "Thoughtfully", definition: "In a considerate or pensive manner", difficulty: .medium),
            Adverb(word: "Timidly", definition: "In a fearful, lacking confidence manner", difficulty: .medium),
            Adverb(word: "Triumphantly", definition: "In a victorious, celebrating manner", difficulty: .medium),
            Adverb(word: "Violently", definition: "With physical force or intensity", difficulty: .medium),
            Adverb(word: "Wearily", definition: "In an extremely tired manner", difficulty: .medium),
            Adverb(word: "Wickedly", definition: "In an evil or mischievous manner", difficulty: .medium),
            Adverb(word: "Worriedly", definition: "In an anxious, troubled manner", difficulty: .medium),

            // HARD (40 words) - Abstract, sophisticated, or challenging to portray
            Adverb(word: "Absurdly", definition: "In a ridiculously unreasonable manner", difficulty: .hard),
            Adverb(word: "Begrudgingly", definition: "In a resentful, envious manner", difficulty: .hard),
            Adverb(word: "Blissfully", definition: "In an extremely happy, unaware manner", difficulty: .hard),
            Adverb(word: "Carelessly", definition: "Without attention or concern", difficulty: .hard),
            Adverb(word: "Condescendingly", definition: "In a patronizing, superior manner", difficulty: .hard),
            Adverb(word: "Cynically", definition: "With distrust of others' motives", difficulty: .hard),
            Adverb(word: "Daintily", definition: "In a delicate, refined manner", difficulty: .hard),
            Adverb(word: "Defiantly", definition: "In a boldly resistant manner", difficulty: .hard),
            Adverb(word: "Deviously", definition: "In a deceitful, cunning manner", difficulty: .hard),
            Adverb(word: "Diplomatically", definition: "In a tactful, sensitive manner", difficulty: .hard),
            Adverb(word: "Discreetly", definition: "In a careful, unobtrusive manner", difficulty: .hard),
            Adverb(word: "Distractedly", definition: "With divided or wandering attention", difficulty: .hard),
            Adverb(word: "Dubiously", definition: "With doubt or suspicion", difficulty: .hard),
            Adverb(word: "Ecstatically", definition: "With overwhelming happiness", difficulty: .hard),
            Adverb(word: "Elegantly", definition: "With refined, tasteful grace", difficulty: .hard),
            Adverb(word: "Enviously", definition: "With resentful desire for others' traits", difficulty: .hard),
            Adverb(word: "Erratically", definition: "In an unpredictable, irregular manner", difficulty: .hard),
            Adverb(word: "Flamboyantly", definition: "In a showy, exuberant manner", difficulty: .hard),
            Adverb(word: "Gleefully", definition: "With great joy or triumph", difficulty: .hard),
            Adverb(word: "Grudgingly", definition: "In an unwilling, resentful manner", difficulty: .hard),
            Adverb(word: "Haughtily", definition: "In an arrogantly superior manner", difficulty: .hard),
            Adverb(word: "Hysterically", definition: "In an extremely emotional manner", difficulty: .hard),
            Adverb(word: "Indifferently", definition: "With lack of interest or concern", difficulty: .hard),
            Adverb(word: "Ironically", definition: "In a manner opposite to expectations", difficulty: .hard),
            Adverb(word: "Menacingly", definition: "In a threatening, dangerous manner", difficulty: .hard),
            Adverb(word: "Meticulously", definition: "In a very careful and precise manner", difficulty: .hard),
            Adverb(word: "Mockingly", definition: "In a ridiculing, contemptuous manner", difficulty: .hard),
            Adverb(word: "Monotonously", definition: "In a dull, repetitive manner", difficulty: .hard),
            Adverb(word: "Nonchalantly", definition: "In a casually calm and relaxed manner", difficulty: .hard),
            Adverb(word: "Nostalgically", definition: "With sentimental longing for the past", difficulty: .hard),
            Adverb(word: "Ominously", definition: "In a threatening, foreboding manner", difficulty: .hard),
            Adverb(word: "Patronizingly", definition: "In a condescending manner", difficulty: .hard),
            Adverb(word: "Pensively", definition: "In a deeply thoughtful manner", difficulty: .hard),
            Adverb(word: "Pompously", definition: "In an overly self-important manner", difficulty: .hard),
            Adverb(word: "Recklessly", definition: "Without care for consequences", difficulty: .hard),
            Adverb(word: "Sheepishly", definition: "In an embarrassed, meek manner", difficulty: .hard),
            Adverb(word: "Smugly", definition: "In a self-satisfied, superior manner", difficulty: .hard),
            Adverb(word: "Stoically", definition: "Without showing emotion or complaint", difficulty: .hard),
            Adverb(word: "Surreptitiously", definition: "In a secretive or stealthy manner", difficulty: .hard),
            Adverb(word: "Whimsically", definition: "In a playful or fanciful manner", difficulty: .hard),
        ]
    }
}
