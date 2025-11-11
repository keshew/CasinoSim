import SwiftUI

class LuckySlotsViewModel: ObservableObject {
    @Published var slots: [[String]] = []
    @Published var coin =  UserDefaultsManager.shared.coins
    @Published var bet = 10
    let allFruits = ["lucky1", "lucky2", "lucky3", "lucky4", "lucky5", "lucky6"]
    @Published var winningPositions: [(row: Int, col: Int)] = []
    @Published var isSpinning = false
    @Published var isStopSpininng = false
    @Published var isWin = false
    @Published var win = 0
    var spinningTimer: Timer?
    @ObservedObject private var soundManager = SoundManager.shared
    @Published var isTurbo = false
    
    init() {
        resetSlots()
    }
    
    @Published var betString: String = "10" {
        didSet {
            if let newBet = Int(betString), newBet > 0 {
                bet = newBet
            }
        }
    }
    let symbolArray = [
        Symbol(image: "lucky1", value: "100"),
        Symbol(image: "lucky2", value: "50"),
        Symbol(image: "lucky3", value: "25"),
        Symbol(image: "lucky4", value: "15"),
        Symbol(image: "lucky5", value: "10"),
        Symbol(image: "lucky6", value: "5")
    ]
    
    func resetSlots() {
        slots = (0..<3).map { _ in
            (0..<3).map { _ in
                allFruits.randomElement()!
            }
        }
    }
    
    func spin() {
        let _ = UserDefaultsManager.shared.spendCoins(bet)
        UserDefaultsManager.shared.addXP(50)
        coin = UserDefaultsManager.shared.coins
        soundManager.playSlot1()
        isSpinning = true
        spinningTimer?.invalidate()
        winningPositions.removeAll()
        win = 0
        let columns = 3
        for col in 0..<columns {
            let delay = Double(col) * (isTurbo ? 0.01 : 0.4)
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                var spinCount = 0
                let timer = Timer.scheduledTimer(withTimeInterval: (self.isTurbo ? 0.01 : 0.1), repeats: true) { timer in
                    for row in 0..<3 {
                        withAnimation(.spring(response: 0.1, dampingFraction: 1.5, blendDuration: 0)) {
                            self.slots[row][col] = self.allFruits.randomElement()!
                        }
                    }
                    spinCount += 1
                    if spinCount > 12 + col * 4 {
                        timer.invalidate()
                        if col == columns - 1 {
                            self.isSpinning = false
                            self.soundManager.stopSlot()
                            self.isTurbo = false
                            self.checkWin()
                        }
                    }
                }
                RunLoop.current.add(timer, forMode: .common)
            }
        }
    }
    
    func checkWin() {
        winningPositions = []
        var totalWin = 0
        var maxMultiplier = 0
        let minCounts = [
            "lucky1": 3,
            "lucky2": 3,
            "lucky3": 3,
            "lucky4": 3,
            "lucky5": 3,
            "lucky6": 3
        ]
        let multipliers = [
            "lucky1": 100,
            "lucky2": 50,
            "lucky3": 25,
            "lucky4": 15,
            "lucky5": 10,
            "lucky6": 5
        ]
        
        for row in 0..<3 {
            let rowContent = slots[row]
            var currentSymbol = rowContent[0]
            var count = 1
            for col in 1..<rowContent.count {
                if rowContent[col] == currentSymbol {
                    count += 1
                } else {
                    if let minCount = minCounts[currentSymbol], count >= minCount {
                        totalWin += multipliers[currentSymbol] ?? 0
                        if let multiplierValue = multipliers[currentSymbol], multiplierValue > maxMultiplier {
                            maxMultiplier = multiplierValue
                        }
                        let startCol = col - count
                        for c in startCol..<col {
                            winningPositions.append((row: row, col: c))
                        }
                    }
                    currentSymbol = rowContent[col]
                    count = 1
                }
            }
            if let minCount = minCounts[currentSymbol], count >= minCount {
                totalWin += multipliers[currentSymbol] ?? 0
                if let multiplierValue = multipliers[currentSymbol], multiplierValue > maxMultiplier {
                    maxMultiplier = multiplierValue
                }
                let startCol = rowContent.count - count
                for c in startCol..<rowContent.count {
                    winningPositions.append((row: row, col: c))
                }
            }
        }
        
        func checkDiagonalLeftToRight() {
            let diagIndices = [(0,0), (1,1), (2,2)]
            let symbols = diagIndices.map { slots[$0.0][$0.1] }
            if Set(symbols).count == 1, let symbol = symbols.first, let minCount = minCounts[symbol], symbols.count >= minCount {
                totalWin += multipliers[symbol] ?? 0
                if let multiplierValue = multipliers[symbol], multiplierValue > maxMultiplier {
                    maxMultiplier = multiplierValue
                }
                for pos in diagIndices {
                    winningPositions.append((row: pos.0, col: pos.1))
                }
            }
        }
        
        func checkDiagonalRightToLeft() {
            let diagIndices = [(0,2), (1,1), (2,0)]
            let symbols = diagIndices.map { slots[$0.0][$0.1] }
            if Set(symbols).count == 1, let symbol = symbols.first, let minCount = minCounts[symbol], symbols.count >= minCount {
                totalWin += multipliers[symbol] ?? 0
                if let multiplierValue = multipliers[symbol], multiplierValue > maxMultiplier {
                    maxMultiplier = multiplierValue
                }
                for pos in diagIndices {
                    winningPositions.append((row: pos.0, col: pos.1))
                }
            }
        }

        checkDiagonalLeftToRight()
        checkDiagonalRightToLeft()
        
        if totalWin != 0 {
            win = totalWin
            isWin = true
            UserDefaultsManager.shared.addCoins(totalWin)
            coin = UserDefaultsManager.shared.coins
        }
    }
}
