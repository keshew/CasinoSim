import SwiftUI

struct SettingsView: View {
    @StateObject var viewModel =  SettingsViewModel()
    @Environment(\.presentationMode) var presentationMode
    @State private var isShowingImagePicker = false
    @State private var showNameAlert = false
    @State private var inputName = ""

    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 57/255, green: 187/255, blue: 234/255),
                                    Color(red: 13/255, green: 22/255, blue: 138/255),
                                    Color(red: 26/255, green: 14/255, blue: 119/255),
                                    Color(red: 130/255, green: 74/255, blue: 216/255)], startPoint: .top, endPoint: .bottomTrailing)
            .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack {
                    HStack {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 108/255, green: 30/255, blue: 203/255),
                                                          Color(red: 108/255, green: 30/255, blue: 203/255).opacity(0.1)], startPoint: .leading, endPoint: .trailing))
                            .overlay {
                                HStack {
                                    Image(.premium)
                                        .resizable()
                                        .frame(width: 42, height: 42)
                                    
                                    HStack(spacing: 0) {
                                        Text("Premium")
                                            .font(.custom("Koulen-Regular", size: 23))
                                            .foregroundStyle(LinearGradient(colors: [Color(red: 254/255, green: 192/255, blue: 255/255),
                                                                                     Color(red: 255/255, green: 99/255, blue: 211/255)], startPoint: .top, endPoint: .bottom))
                                            .padding(.leading, 5)
                                        
                                        Text(UserDefaults.standard.bool(forKey: "isPremium") ? "Active" :  "not active")
                                            .font(.custom("Koulen-Regular", size: 23))
                                            .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 149/255),
                                                                                     Color(red: 255/255, green: 197/255, blue: 51/255)], startPoint: .top, endPoint: .bottom))
                                            .padding(.leading, 6)
                                    }
                                    .shadow(color: Color(red: 255/255, green: 244/255, blue: 149/255).opacity(0.5), radius: 3)
                                    
                                    Spacer()
                                    
                                    Button(action: {
                                        NotificationCenter.default.post(name: Notification.Name("UserResourcesUpdated"), object: nil)
                                        presentationMode.wrappedValue.dismiss()
                                    }) {
                                        Image(.person)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 50, height: 55)
                                    }
                                    .offset(x: 20)
                                }
                                .offset(x: -8)
                            }
                            .frame(height: 33)
                    }
                    .padding(.horizontal, 20)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                      Color(red: 34/255, green: 12/255, blue: 99/255),
                                                      Color(red: 97/255, green: 17/255, blue: 202/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                .overlay {
                                    VStack(spacing: 5) {
                                        HStack(spacing: 10) {
                                            Button(action: {
                                                isShowingImagePicker = true
                                            }) {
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
                                                    Image("pickImg")
                                                        .resizable()
                                                        .frame(width: 45, height: 45)
                                                        .offset(x: -5)
                                                }
                                            }
                                            .sheet(isPresented: $isShowingImagePicker) {
                                                      ImagePicker(image: $viewModel.avatarImage)
                                                          .onDisappear {
                                                              if let img = viewModel.avatarImage {
                                                                  viewModel.saveAvatar(img)
                                                              }
                                                          }
                                                  }
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal, 10)
                                        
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
                                                        
                                                        Spacer()
                                                        
                                                        Button(action: {
                                                            inputName = viewModel.playerName
                                                                    showNameAlert = true
                                                        }) {
                                                            Image(.edit)
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 60, height: 60)
                                                        }
                                                        .alert("Enter your nickname", isPresented: $showNameAlert, actions: {
                                                                 TextField("Nickname", text: $inputName)
                                                                     .textInputAutocapitalization(.words)
                                                                 Button("OK") {
                                                                     viewModel.savePlayerName(inputName)
                                                                 }
                                                                 Button("Cancel", role: .cancel) {}
                                                             }, message: {
                                                                 Text("Please, enter nickname")
                                                             })
                                                    }
                                                }
                                                .frame(height: 35)
                                                .cornerRadius(10)
                                        }
                                        .padding(.vertical)
                                        .padding(.horizontal, 15)
                                        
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
                                        .padding(.horizontal, 15)
                                    }
                                }
                        }
                        .frame(height: 260)
                        .cornerRadius(14)
                        .padding(.horizontal, 25)
                        .padding(.top, 10)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 15/255, green: 24/255, blue: 104/255),
                                                      Color(red: 15/255, green: 24/255, blue: 104/255).opacity(0.1)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            VStack {
                                HStack {
                                    Image(.sound)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 60, height: 60)
                                    
                                    Text("Sound")
                                        .font(.custom("Koulen-Regular", size: 33))
                                        .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                 Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                    
                                    Spacer()
                                    
                                    Toggle("", isOn: $viewModel.isSoundOn)
                                        .toggleStyle(CustomToggleStyle())
                                        .frame(width: 48)
                                }
                                .padding(.horizontal)
                                
                                HStack {
                                    Image(.music)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 60, height: 60)
                                    
                                    Text("MUSIC")
                                        .font(.custom("Koulen-Regular", size: 33))
                                        .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                 Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                    
                                    Spacer()
                                    
                                    Toggle("", isOn: $viewModel.isOn)
                                        .toggleStyle(CustomToggleStyle())
                                        .frame(width: 48)
                                }
                                .padding(.horizontal)
                            }
                        }
                        .frame(height: 235)
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .padding(.top, 10)
                }
                .padding(.top)
            }
        }
    }
}

#Preview {
    SettingsView()
}

struct CustomToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            Spacer()
            RoundedRectangle(cornerRadius: 16)
                .fill(configuration.isOn ? Color(red: 253/255, green: 226/255, blue: 120/255) : Color(red: 255/255, green: 249/255, blue: 218/255))
                .frame(width: 54, height: 24)
                .overlay(
                    Circle()
                        .fill(configuration.isOn ? Color(red: 255/255, green: 249/255, blue: 218/255) : Color(red: 253/255, green: 226/255, blue: 120/255))
                        .frame(width: 20, height: 20)
                        .offset(x: configuration.isOn ? 15 : -15)
                        .animation(.easeInOut, value: configuration.isOn)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
        }
    }
}
