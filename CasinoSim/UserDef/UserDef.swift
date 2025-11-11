import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()
    private let coinsKey = "coinsValue"
    private let xpKey = "xpValue"
    
    private init() {}

    var coins: Int {
        get { UserDefaults.standard.integer(forKey: coinsKey) }
        set { UserDefaults.standard.set(newValue, forKey: coinsKey) }
    }

    var xp: Int {
        get { UserDefaults.standard.integer(forKey: xpKey) }
        set { UserDefaults.standard.set(newValue, forKey: xpKey) }
    }

    var level: Int {
        return xp / 1000 + 1
    }

    func addXP(_ amount: Int) {
        xp += amount
    }
    
    func addCoins(_ amount: Int) {
        coins += amount
    }

    func spendCoins(_ amount: Int) -> Bool {
        if coins >= amount {
            coins -= amount
            return true
        }
        return false
    }
}
