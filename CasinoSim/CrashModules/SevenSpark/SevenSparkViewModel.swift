import SwiftUI

class SevenSparkViewModel: ObservableObject {
    @Published var openedSymbols: [(index: Int, symbol: Symbol)] = []
    @Published var isGameActive: Bool = false
    @Published var coin = UserDefaultsManager.shared.coins
    @Published var bet = 10
    @Published var winningIndexes: [Int] = []
    @Published var isBomb = false
    @ObservedObject private var soundManager = SoundManager.shared
    
    let maxOpen = 7
    let symbolArray = [
        Symbol(image: "sparkItem1", value: "100"),
        Symbol(image: "sparkItem2", value: "50"),
        Symbol(image: "sparkItem3", value: "25"),
        Symbol(image: "sparkItem4", value: "15"),
        Symbol(image: "sparkItem5", value: "10"),
        Symbol(image: "sparkItem6", value: "5")
    ]

    func openCell(at index: Int) {
        guard isGameActive else { return }
        guard openedSymbols.count < maxOpen else { return }
        guard !openedSymbols.contains(where: { $0.index == index }) else { return }
        soundManager.playSoundBtn()
        let randomSymbol = symbolArray.randomElement()!
        openedSymbols.append((index: index, symbol: randomSymbol))

        if openedSymbols.count == maxOpen {
            checkWin()
            isGameActive = false
        }
    }

    func checkWin() {
        let filteredOpened = openedSymbols.filter { $0.symbol.value != "LOSE" }
        let symbolCounts = Dictionary(grouping: filteredOpened, by: { $0.symbol.image })
            .mapValues { $0.count }

        if let (symbol, _) = symbolCounts.first(where: { $0.value >= 3 }),
           let winningSymbol = symbolArray.first(where: { $0.image == symbol }),
           let multiplier = Int(winningSymbol.value) {
            
            winningIndexes = openedSymbols
                .filter { $0.symbol.image == symbol }
                .map { $0.index }

            let winnings = bet * multiplier
            UserDefaultsManager.shared.addCoins(winnings)
            coin = UserDefaultsManager.shared.coins
        } else {
            winningIndexes = []
        }
    }

    func startGame() {
        UserDefaultsManager.shared.addXP(50)
        isBomb = false
        _ = UserDefaultsManager.shared.spendCoins(bet)
        coin = UserDefaultsManager.shared.coins
        openedSymbols = []
        winningIndexes = []
        isGameActive = true
    }

    private func resetGame() {
        openedSymbols = []
        winningIndexes = []
        isGameActive = false
        startGame()
    }
}
