import SwiftUI

struct MainView: View {
    @StateObject var viewModel =  MainViewModel()
    @State var isSettings = false
    @State var isCit = false
    @State var isSpark = false
    @State var isThun = false
    @State var isLucky = false
    @State var coins = UserDefaultsManager.shared.coins
    @ObservedObject private var soundManager = SoundManager.shared
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 57/255, green: 187/255, blue: 234/255),
                                    Color(red: 13/255, green: 22/255, blue: 138/255),
                                    Color(red: 26/255, green: 14/255, blue: 119/255),
                                    Color(red: 130/255, green: 74/255, blue: 216/255)], startPoint: .top, endPoint: .bottomTrailing)
            .ignoresSafeArea()
            
            VStack {
                HStack {
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                      Color(red: 34/255, green: 12/255, blue: 99/255)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                .overlay {
                                    HStack {
                                        Image(.coin)
                                            .resizable()
                                            .frame(width: 24, height: 24)
                                        
                                        Text("\(coins)")
                                            .font(.custom("Koulen-Regular", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 249/255, blue: 211/255))
                                            .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                    }
                                }
                        }
                        .frame(width: 135, height: 40)
                        .cornerRadius(14)
                    
                    Spacer()
                    
                    Button(action: {
                        isSettings = true
                    }) {
                        Image(.settingsBtn)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50, height: 55)
                    }
                }
                .padding(.horizontal)
                
                VStack(spacing: 0) {
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                      Color(red: 34/255, green: 12/255, blue: 99/255),
                                                      Color(red: 97/255, green: 17/255, blue: 202/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                .overlay {
                                    HStack(spacing: 10) {
                                        ZStack(alignment: .bottomTrailing) {
                                            ZStack(alignment: .bottomTrailing) {
                                                if let avatar = viewModel.avatarImage {
                                                    Image(uiImage: avatar)
                                                        .resizable()
                                                        .frame(width: 84, height: 84)
                                                        .clipShape(Circle())
                                                        .padding(.horizontal)
                                                        .padding(.vertical, 15)
                                                } else {
                                                    Image("avatar")
                                                        .resizable()
                                                        .frame(width: 114, height: 114)
                                                }
                                            }
                                            
                                            if UserDefaults.standard.bool(forKey: "isPremium") {
                                                Image(.premium)
                                                    .resizable()
                                                    .frame(width: 32, height: 32)
                                                    .offset(x: -15, y: -10)
                                            }
                                        }
                                        
                                        VStack {
                                            Rectangle()
                                                .fill(LinearGradient(colors: [Color(red: 15/255, green: 24/255, blue: 104/255),
                                                                              Color(red: 15/255, green: 24/255, blue: 104/255).opacity(0.1)], startPoint: .leading, endPoint: .trailing))
                                                .overlay {
                                                    HStack {
                                                        Text(viewModel.playerName)
                                                            .font(.custom("Koulen-Regular", size: 23))
                                                            .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                                     Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                                            .padding(.leading, 10)
                                                            .minimumScaleFactor(0.7)
                                                        
                                                        Spacer()
                                                    }
                                                }
                                                .frame(height: 35)
                                                .cornerRadius(10)
                                            
                                            VStack(spacing: 5) {
                                                    HStack {
                                                        Text("Level \(viewModel.level)")
                                                            .font(.custom("Koulen-Regular", size: 16))
                                                            .foregroundStyle(LinearGradient(colors: [Color(red: 16/255, green: 3/255, blue: 36/255)], startPoint: .leading, endPoint: .trailing))
                                                            .lineLimit(1)
                                                            .minimumScaleFactor(0.7)
                                                        
                                                        Spacer()
                                                        
                                                        Text("\(viewModel.xp % 1000)/\(viewModel.level)000 XP")
                                                            .font(.custom("Koulen-Regular", size: 16))
                                                            .foregroundStyle(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                                     Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing))
                                                            .lineLimit(1)
                                                            .minimumScaleFactor(0.7)
                                                    }
                                                    GeometryReader { geometry in
                                                        ZStack(alignment: .leading) {
                                                            Rectangle()
                                                                .fill(Color(red: 71/255, green: 17/255, blue: 163/255))
                                                                .overlay {
                                                                    RoundedRectangle(cornerRadius: 10)
                                                                        .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                                         Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 0.7)
                                                                }
                                                                .frame(width: geometry.size.width, height: 13)
                                                                .cornerRadius(10)
                                                            
                                                            Rectangle()
                                                                .fill(LinearGradient(colors: [Color(red: 130/255, green: 215/255, blue: 255/255),
                                                                                              Color(red: 52/255, green: 43/255, blue: 212/255),
                                                                                              Color(red: 184/255, green: 89/255, blue: 231/255)], startPoint: .leading, endPoint: .trailing))
                                                                .frame(width: CGFloat((viewModel.xp % 1000)) / 1000 * geometry.size.width, height: 11)
                                                                .cornerRadius(10)
                                                                .padding(.horizontal, 1)
                                                        }
                                                    }
                                                }
                                            .padding(.horizontal, 10)
                                        }
                                        .padding(.vertical)
                                    }
                                    .padding(.horizontal, 10)
                                }
                        }
                        .frame(height: 140)
                        .cornerRadius(14)
                        .padding(.horizontal, 20)
                    
                    ScrollView(showsIndicators: false) {
                        VStack {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 15/255, green: 24/255, blue: 104/255),
                                                              Color(red: 15/255, green: 24/255, blue: 104/255).opacity(0.1)], startPoint: .leading, endPoint: .trailing))
                                .overlay {
                                    HStack {
                                        Text("Crash games")
                                            .font(.custom("Koulen-Regular", size: 26))
                                            .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                     Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                            .padding(.leading, 10)
                                        
                                        Spacer()
                                    }
                                }
                                .frame(height: 45)
                                .cornerRadius(10)
                                .padding(.horizontal)
                            
                            HStack(spacing: 20) {
                                Button(action: {
                                    isCit = true
                                }) {
                                    Image(.crash1)
                                        .resizable()
                                        .frame(width: 160, height: 160)
                                }
                                
                                Button(action: {
                                    isSpark = true
                                }) {
                                    Image(.crash2)
                                        .resizable()
                                        .frame(width: 160, height: 160)
                                }
                            }
                            
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 15/255, green: 24/255, blue: 104/255),
                                                              Color(red: 15/255, green: 24/255, blue: 104/255).opacity(0.1)], startPoint: .leading, endPoint: .trailing))
                                .overlay {
                                    HStack {
                                        Text("Slot games")
                                            .font(.custom("Koulen-Regular", size: 26))
                                            .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                     Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                            .padding(.leading, 10)
                                        
                                        Spacer()
                                    }
                                }
                                .frame(height: 45)
                                .cornerRadius(10)
                                .padding(.horizontal)
                            
                            HStack(spacing: 20) {
                                Button(action: {
                                    isThun = true
                                }) {
                                    Image(.slot1)
                                        .resizable()
                                        .frame(width: 160, height: 160)
                                }
                                
                                Button(action: {
                                    isLucky = true
                                }) {
                                    Image(.slot2)
                                        .resizable()
                                        .frame(width: 160, height: 160)
                                }
                            }
                        }
                        .padding(.top)
                    }
                }
            }
            .padding(.top)
        }
        .onAppear() {
            NotificationCenter.default.addObserver(forName: Notification.Name("UserResourcesUpdated"), object: nil, queue: .main) { _ in
                coins = UserDefaultsManager.shared.coins
                viewModel.xp =  UserDefaultsManager.shared.xp
                viewModel.level = UserDefaultsManager.shared.level
                viewModel.loadAvatar()
                viewModel.playerName = UserDefaults.standard.string(forKey: "playerName") ?? "Player Name"
            }
        }
        .fullScreenCover(isPresented: $isSettings) {
            SettingsView()
        }
        .fullScreenCover(isPresented: $isCit) {
            CirtrusSurgeView()
        }
        .fullScreenCover(isPresented: $isSpark) {
            SevenSparkView()
        }
        .fullScreenCover(isPresented: $isThun) {
            ThunderSlotsView()
        }
        .fullScreenCover(isPresented: $isLucky) {
            LuckySlotsView()
        }
    }
}

#Preview {
    MainView()
}

