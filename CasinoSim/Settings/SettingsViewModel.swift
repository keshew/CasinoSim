import SwiftUI

class SettingsViewModel: ObservableObject {
    let contact = SettingsModel()
    @Published var xp = UserDefaultsManager.shared.xp
    @Published var level = UserDefaultsManager.shared.level
    @Published var avatarImage: UIImage? = nil
    @ObservedObject private var soundManager = SoundManager.shared
    
    private let avatarKey = "selectedAvatarImage"
    @Published var playerName: String = UserDefaults.standard.string(forKey: "playerName") ?? "Player Name"
    
    func savePlayerName(_ name: String) {
        playerName = name
        UserDefaults.standard.set(name, forKey: "playerName")
    }
    
    @Published var isOn: Bool {
        didSet {
            UserDefaults.standard.set(isOn, forKey: "isOns")
            soundManager.toggleMusic()
            NotificationCenter.default.post(name: Notification.Name("UserResourcesUpdated"), object: nil)
        }
    }
    @Published var isSoundOn: Bool {
        didSet {
            soundManager.toggleSound()
            UserDefaults.standard.set(isSoundOn, forKey: "isSoundOn")
        }
    }
    
    init() {
        self.isOn = UserDefaults.standard.bool(forKey: "isOns")
        self.isSoundOn = UserDefaults.standard.bool(forKey: "isSoundOn")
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
    
    func saveAvatar(_ image: UIImage) {
        if let data = image.jpegData(compressionQuality: 0.8) {
            UserDefaults.standard.set(data, forKey: avatarKey)
            avatarImage = image
        }
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.presentationMode) var presentationMode
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.allowsEditing = false
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let selected = info[.originalImage] as? UIImage {
                parent.image = selected
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}
