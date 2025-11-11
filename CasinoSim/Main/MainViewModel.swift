import SwiftUI

class MainViewModel: ObservableObject {
    let contact = MainModel()
    @Published var xp = UserDefaultsManager.shared.xp
    @Published var level = UserDefaultsManager.shared.level
    @Published var avatarImage: UIImage? = nil
    private let avatarKey = "selectedAvatarImage"
    @Published var playerName: String = UserDefaults.standard.string(forKey: "playerName") ?? "Player Name"
    
    init() {
        loadAvatar()
    }
    
    func loadAvatar() {
        if let data = UserDefaults.standard.data(forKey: avatarKey),
           let image = UIImage(data: data) {
            avatarImage = image
        } else {
            avatarImage = nil
        }
    }
}
