import SwiftUI

struct DailyView: View {
    @StateObject var viewModel =  DailyViewModel()
    @Environment(\.presentationMode) var presentationMode
    @State var showAlert = false
    @State var isSettings = false
    @State var coins = UserDefaultsManager.shared.coins
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 57/255, green: 187/255, blue: 234/255),
                                    Color(red: 13/255, green: 22/255, blue: 138/255),
                                    Color(red: 26/255, green: 14/255, blue: 119/255),
                                    Color(red: 130/255, green: 74/255, blue: 216/255)], startPoint: .top, endPoint: .bottomTrailing)
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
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
                    VStack {
                        Image(.reward)
                            .resizable()
                            .overlay {
                                HStack {
                                    Spacer()
                                    
                                    VStack(spacing: 0) {
                                        Text("Daily Reward")
                                            .font(.custom("Koulen-Regular", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 249/255, blue: 211/255))
                                            .outlineText(color: Color(red: 175/255, green: 97/255, blue: 28/255), width: 0.3)
                                            .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                        
                                        HStack {
                                            Text(viewModel.isPremium ? "2000 +" : "1000 +")
                                                .font(.custom("Koulen-Regular", size: 24))
                                                .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                                         Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .leading, endPoint: .trailing))
                                                .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                            
                                            Image(.coin)
                                                .resizable()
                                                .frame(width: 24, height: 24)
                                        }
                                        
                                        VStack(spacing: 0) {
                                            Text(viewModel.formattedTime())
                                                .font(.custom("Koulen-Regular", size: 15))
                                                .foregroundStyle(Color(red: 137/255, green: 62/255, blue: 165/255))
                                            
                                            Button(action: {
                                                viewModel.claimReward()
                                                coins = UserDefaultsManager.shared.coins
                                            }) {
                                                Image(.take)
                                                    .resizable()
                                                    .frame(width: 90, height: 35)
                                            }
                                            .disabled(!viewModel.canClaimReward)
                                            .opacity(viewModel.canClaimReward ? 1 : 0.5)
                                        }
                                    }
                                    .padding(.horizontal, 30)
                                    .shadow(color: Color(red: 254/255, green: 243/255, blue: 180/255), radius: 10)
                                }
                            }
                            .aspectRatio(contentMode: .fit)
                            .cornerRadius(14)
                            .frame(width: 360, height: 220)
                            .shadow(color: Color(red: 254/255, green: 243/255, blue: 180/255), radius: 10)
                        
                        Image(.premiumBaner)
                            .resizable()
                            .overlay {
                                HStack {
                                    Spacer()
                                    
                                    VStack(alignment: .trailing, spacing: 0) {
                                        Text("Premium")
                                            .font(.custom("Koulen-Regular", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 249/255, blue: 211/255))
                                            .outlineText(color: Color(red: 175/255, green: 97/255, blue: 28/255), width: 0.3)
                                            .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                        
                                        VStack(alignment: .trailing, spacing: -8) {
                                            Text("Double Rewards")
                                                .font(.custom("Koulen-Regular", size: 14))
                                                .foregroundStyle(.black)
                                                .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                            
                                            Text("NO ADS")
                                                .font(.custom("Koulen-Regular", size: 14))
                                                .foregroundStyle(.black)
                                                .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                        }
                                        
                                        VStack(spacing: -2) {
                                            VStack(spacing: -5) {
                                                Text("forever")
                                                    .font(.custom("Koulen-Regular", size: 10))
                                                    .foregroundStyle(.black)
                                                    .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                                
                                                HStack {
                                                    Text("5.000.000")
                                                        .font(.custom("Koulen-Regular", size: 14))
                                                        .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                                                 Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .leading, endPoint: .trailing))
                                                    
                                                    Image(.coin)
                                                        .resizable()
                                                        .frame(width: 16, height: 16)
                                                        .shadow(color: Color(red: 254/255, green: 243/255, blue: 180/255), radius: 10)
                                                }
                                            }
                                            
                                            Button(action: {
                                                viewModel.buyPremium()
                                                coins = UserDefaultsManager.shared.coins
                                            }) {
                                                Image(.buy)
                                                    .resizable()
                                                    .frame(width: 90, height: 35)
                                            }
                                            .disabled(viewModel.isPremium)
                                            .opacity(viewModel.isPremium ? 0.5 : 1.0)
                                            .alert(isPresented: $viewModel.showAlert) {
                                                Alert(title: Text("Error"), message: Text(viewModel.alertMessage), dismissButton: .default(Text("Ок")))
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 30)
                                }
                            }
                            .aspectRatio(contentMode: .fit)
                            .cornerRadius(14)
                            .frame(width: 360, height: 180)
                            .shadow(color: Color(red: 254/255, green: 243/255, blue: 180/255), radius: 10)
                        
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
                                    ForEach(2..<8, id: \.self) { index in
                                        Button(action: {
                                            
                                        }) {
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
                                                    
                                                }) {
                                                    Image("crash\(index + 1)")
                                                        .resizable()
                                                        .frame(width: 160, height: 160)
                                                }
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
                                    ForEach(3..<8, id: \.self) { index in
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
    }
}

#Preview {
    DailyView()
}

