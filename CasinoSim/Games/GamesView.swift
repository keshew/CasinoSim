import SwiftUI

struct GamesView: View {
    @StateObject var gamesModel =  GamesViewModel()
    @State var showAlert = false
    @State var isSettings = false
    @State var coins = UserDefaultsManager.shared.coins
    @State var isCit = false
    @State var isSpark = false
    @State var isThun = false
    @State var isLucky = false
    @State var isOcean = false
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
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 15) {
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
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                                ForEach(0..<8, id: \.self) { index in
                                    if index >= 2 {
                                        ZStack(alignment: .bottom) {
                                            ZStack(alignment: .top) {
                                                Image("crash\(index + 1)")
                                                    .resizable()
                                                    .frame(width: 160, height: 160)
                                                
                                                Rectangle()
                                                    .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                                                  Color(red: 34/255, green: 12/255, blue: 99/255)], startPoint: .leading, endPoint: .trailing))
                                                    .overlay {
                                                        RoundedRectangle(cornerRadius: 8)
                                                            .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                            Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                                            .overlay {
                                                                HStack {
                                                                    Text("\(index * 50000000)")
                                                                        .font(.custom("Koulen-Regular", size: 14))
                                                                        .foregroundStyle(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                                                 Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing))
                                                                        .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                                                }
                                                            }
                                                    }
                                                    .frame(width: 120, height: 20)
                                                    .cornerRadius(8)
                                            }
                                            
                                            Button(action: {
                                                showAlert = true
                                            }) {
                                                Image(.buyBtn)
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 85, height: 30)
                                            }
                                            .alert("Not enought coins", isPresented: $showAlert) {
                                                Button("OK") {}
                                            }
                                        }
                                    } else {
                                        Button(action: {
                                            switch index {
                                            case 0: isCit = true
                                            case 1: isSpark = true
                                            default: isCit = true
                                            }
                                        }) {
                                            Image("crash\(index + 1)")
                                                .resizable()
                                                .frame(width: 160, height: 160)
                                        }
                                    }
                                }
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
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                                ForEach(0..<8, id: \.self) { index in
                                    Button(action: {
                                        
                                    }) {
                                        if index >= 3 {
                                            ZStack(alignment: .bottom) {
                                                ZStack(alignment: .top) {
                                                    Image("slot\(index + 1)")
                                                        .resizable()
                                                        .frame(width: 160, height: 160)
                                                    
                                                    Rectangle()
                                                        .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                                                      Color(red: 34/255, green: 12/255, blue: 99/255)], startPoint: .leading, endPoint: .trailing))
                                                        .overlay {
                                                            RoundedRectangle(cornerRadius: 8)
                                                                .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                                Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                                                .overlay {
                                                                    HStack {
                                                                        Text("\(index * 50000000)")
                                                                            .font(.custom("Koulen-Regular", size: 14))
                                                                            .foregroundStyle(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                                                     Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing))
                                                                            .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                                                    }
                                                                }
                                                        }
                                                        .frame(width: 120, height: 20)
                                                        .cornerRadius(8)
                                                }
                                                
                                                Button(action: {
                                                    showAlert = true
                                                }) {
                                                    Image(.buyBtn)
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: 85, height: 30)
                                                }
                                                .alert("Not enought coins", isPresented: $showAlert) {
                                                    Button("OK") {}
                                                }
                                            }
                                        } else {
                                            Button(action: {
                                                switch index {
                                                case 0: isThun = true
                                                case 1: isLucky = true
                                                case 2: isOcean = true
                                                default: isThun = true
                                                }
                                            }) {
                                                if index == 2 {
                                                    ZStack(alignment: .bottom) {
                                                        Image("slot\(index + 1)")
                                                            .resizable()
                                                            .frame(width: 160, height: 160)
                                                        
                                                        Image("rectSlot")
                                                            .resizable()
                                                            .overlay {
                                                                Text("Ocean treasure")
                                                                    .font(.custom("Koulen-Regular", size: 13))
                                                                    .foregroundStyle(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                                                             Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing))
                                                            }
                                                            .frame(width: 137, height: 40)
                                                            .offset(y: -13)
                                                    }
                                                } else {
                                                    Image("slot\(index + 1)")
                                                        .resizable()
                                                        .frame(width: 160, height: 160)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        
                        Color.clear.frame(height: 80)
                    }
                    .padding(.top)
                }
            }
            .padding(.top)
        }
        .fullScreenCover(isPresented: $isSettings) {
            SettingsView()
        }
        .onAppear() {
            NotificationCenter.default.addObserver(forName: Notification.Name("UserResourcesUpdated"), object: nil, queue: .main) { _ in
                coins = UserDefaultsManager.shared.coins
            }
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
        .fullScreenCover(isPresented: $isOcean) {
            OceanSlotsView()
        }
    }
}

#Preview {
    GamesView()
}

