import SwiftUI

class DailyViewModel: ObservableObject {
    @Published var timeRemaining: TimeInterval = 0
    @Published var canClaimReward: Bool = false
    
    private let lastClaimKey = "lastDailyRewardClaim"
    private var timer: Timer?
    @Published var isPremium: Bool = UserDefaults.standard.bool(forKey: "isPremium")
    @Published var showAlert = false
    var alertMessage = ""
    
    init() {
        checkTimeRemaining()
        startTimer()
    }
    
    func buyPremium() {
        let premiumCost = 5_000_000
        if isPremium {
            return
        }
        
        if UserDefaultsManager.shared.coins >= premiumCost {
            UserDefaultsManager.shared.coins -= premiumCost
            let _ = UserDefaultsManager.shared.spendCoins(premiumCost)
            isPremium = true
            UserDefaults.standard.set(true, forKey: "isPremium")
        } else {
            alertMessage = "Not enough coins"
            showAlert = true
        }
    }
    
    func checkTimeRemaining() {
        if let lastClaim = UserDefaults.standard.object(forKey: lastClaimKey) as? Date {
            let now = Date()
            let nextClaimDate = Calendar.current.date(byAdding: .hour, value: 24, to: lastClaim)!
            timeRemaining = max(0, nextClaimDate.timeIntervalSince(now))
            canClaimReward = timeRemaining == 0
        } else {
            canClaimReward = true
            timeRemaining = 0
        }
    }
    
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            self.checkTimeRemaining()
        }
    }
    
    func claimReward() {
        guard canClaimReward else { return }
        
        UserDefaultsManager.shared.addCoins(isPremium ? 2000 : 1000)
        
        UserDefaults.standard.set(Date(), forKey: lastClaimKey)
        
        checkTimeRemaining()
    }
    
    func formattedTime() -> String {
        let hours = Int(timeRemaining) / 3600
        let minutes = (Int(timeRemaining) % 3600) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
    
    deinit {
        timer?.invalidate()
    }
}

