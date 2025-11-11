import SwiftUI

struct TabBarView: View {
    
    @State private var selectedTab: CustomTabBar.TabType = .Main
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                if selectedTab == .Main {
                    MainView()
                } else if selectedTab == .Games {
                    GamesView()
                } else if selectedTab == .Shop {
                    DailyView()
                }
            }
            .frame(maxHeight: .infinity)
            .safeAreaInset(edge: .bottom) {
                Color.clear.frame(height: 0)
            }
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    TabBarView()
}

struct CustomTabBar: View {
    @Binding var selectedTab: TabType
    
    enum TabType: Int {
        case Main
        case Games
        case Shop
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ZStack(alignment: .top) {
                ZStack {
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 17/255, green: 29/255, blue: 99/255),
                                                      Color(red: 97/255, green: 17/255, blue: 202/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 110)
                        .edgesIgnoringSafeArea(.bottom)
                }
                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                  Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(height: 1)
            }
            .shadow(color: Color(red: 201/255, green: 92/255, blue: 255/255), radius: 10, y: -3)
            .offset(y: 35)
            
            HStack(spacing: 10) {
                TabBarItem(imageName: "tab1", tab: .Main, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab2", tab: .Games, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab3", tab: .Shop, selectedTab: $selectedTab)
            }
            .padding(.top, 10)
            .frame(height: 60)
        }
    }
}

struct TabBarItem: View {
    let imageName: String
    let tab: CustomTabBar.TabType
    @Binding var selectedTab: CustomTabBar.TabType
    
    var body: some View {
        Button(action: {
            withAnimation {
                selectedTab = tab
            }
        }) {
            VStack(spacing: 12) {
                if selectedTab == tab {
                    ZStack {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 17/255, green: 29/255, blue: 99/255),
                                                          Color(red: 16/255, green: 3/255, blue: 36/255)], startPoint: .leading, endPoint: .trailing))
                            .cornerRadius(14)
                            .offset(y: 20)
                            .overlay {
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                    Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .offset(y: 20)
                                VStack(spacing: 0) {
                                    Image(selectedTab == tab ? "\(imageName)Picked" : imageName)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: selectedTab == tab ? 44 : 34, height: selectedTab == tab ? 34 : 24)
                                    
                                    Text("\(tab)")
                                        .font(.custom("Koulen-Regular", size: 22))
                                        .foregroundStyle(LinearGradient(colors: selectedTab == tab ? [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                                                      Color(red: 255/255, green: 197/255, blue: 52/255)] : [Color(red: 17/255, green: 29/255, blue: 99/255),
                                                                                                                                                            Color(red: 16/255, green: 3/255, blue: 36/255)], startPoint: .leading, endPoint: .trailing))
                                }
                            }
                            .frame(width: 80, height: 200)
                    }
                } else {
                    VStack(spacing: 0) {
                        Image(selectedTab == tab ? "\(imageName)Picked" : imageName)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: tab == .Games ? 34 : tab == .Main ? 18 : tab == .Shop ? 25 : 18, height: 24)
                        
                        Text("\(tab)")
                            .font(.custom("Koulen-Regular", size: 22))
                            .foregroundStyle(LinearGradient(colors: selectedTab == tab ? [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                                          Color(red: 255/255, green: 197/255, blue: 52/255)] : [Color(red: 17/255, green: 29/255, blue: 99/255),
                                                                                                                                                Color(red: 16/255, green: 3/255, blue: 36/255)], startPoint: .leading, endPoint: .trailing))
                    }
                    .frame(width: 80)
                }
            }
        }
    }
}
