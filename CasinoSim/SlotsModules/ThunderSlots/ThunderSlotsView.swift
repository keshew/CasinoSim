import SwiftUI

struct ThunderSlotsView: View {
    @StateObject var viewModel =  ThunderSlotsViewModel()
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 57/255, green: 187/255, blue: 234/255),
                                        Color(red: 13/255, green: 22/255, blue: 138/255),
                                        Color(red: 26/255, green: 14/255, blue: 119/255),
                                        Color(red: 130/255, green: 74/255, blue: 216/255)], startPoint: .top, endPoint: .bottomTrailing)
                
                Image(.lighting2)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 250)
            }
            .ignoresSafeArea()
            
            VStack {
                HStack {
                    Button(action: {
                        NotificationCenter.default.post(name: Notification.Name("UserResourcesUpdated"), object: nil)
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(.person)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50, height: 55)
                    }
                    
                    Spacer()
                    
                    Text("MAKE COMBINATIONS")
                        .font(.custom("Koulen-Regular", size: 20))
                        .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                 Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                        .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                      Color(red: 34/255, green: 12/255, blue: 99/255)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                .overlay {
                                    HStack(spacing: 5) {
                                        Image(.coin)
                                            .resizable()
                                            .frame(width: 18, height: 18)
                                        
                                        Text("\(viewModel.coin)")
                                            .font(.custom("Koulen-Regular", size: 20))
                                            .foregroundStyle(Color(red: 255/255, green: 249/255, blue: 211/255))
                                            .shadow(color: Color(red: 255/255, green: 249/255, blue: 211/255).opacity(0.5), radius: 5)
                                    }
                                }
                        }
                        .frame(width: 90, height: 30)
                        .cornerRadius(8)
                }
                .padding(.horizontal)
                
                ScrollView(showsIndicators: false) {
                    ZStack {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                          Color(red: 34/255, green: 12/255, blue: 99/255),
                                                          Color(red: 97/255, green: 17/255, blue: 202/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color(red: 255/255, green: 244/255, blue: 148/255), lineWidth: 5)
                                    .overlay {
                                        VStack(spacing: 20) {
                                            ForEach(0..<3, id: \.self) { row in
                                                HStack(spacing: 55) {
                                                    ForEach(0..<3, id: \.self) { col in
                                                        Image(viewModel.slots[row][col])
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 65, height: 65)
                                                            .shadow(
                                                                color: viewModel.winningPositions.contains(where: { $0.row == row && $0.col == col }) ? Color(red: 255/255, green: 249/255, blue: 211/255) : .clear,
                                                                radius: viewModel.isSpinning ? 0 : 25
                                                            )
                                                    }
                                                }
                                            }
                                        }
                                    }
                            }
                            .frame(height: 270)
                            .cornerRadius(14)
                            .padding(.horizontal, 20)
                        
                        HStack(spacing: 125) {
                            Color(red: 255/255, green: 244/255, blue: 148/255)
                                .frame(width: 3, height: 270)
                            
                            Color(red: 255/255, green: 244/255, blue: 148/255)
                                .frame(width: 3, height: 270)
                        }
                    }
                    
                    VStack(spacing: -10) {
                        Text("bet")
                            .font(.custom("Koulen-Regular", size: 24))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                     Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                            .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                        
                        
                        ZStack {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                              Color(red: 34/255, green: 12/255, blue: 99/255),
                                                              Color(red: 97/255, green: 17/255, blue: 202/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .overlay {
                                    Text("\(viewModel.bet)")
                                        .font(.custom("Koulen-Regular", size: 23))
                                        .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                 Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                        .padding(.leading, 10)
                                }
                                .frame(height: 30)
                                .cornerRadius(14)
                                .padding(.horizontal)
                            
                            HStack {
                                Button(action:{
                                    if viewModel.bet >= 60 {
                                        viewModel.bet -= 50
                                    }
                                }) {
                                    Image(.minusBtn)
                                        .resizable()
                                        .frame(width: 50, height: 50)
                                }
                                .opacity(viewModel.bet <= 10 ? 0.5 : 1)
                                .disabled(viewModel.bet <= 10 ? true : false)
                                
                                Spacer()
                                
                                Button(action:{
                                    if viewModel.bet <= (viewModel.coin - 50) {
                                        viewModel.bet += 50
                                    }
                                }) {
                                    Image(.plusBtn)
                                        .resizable()
                                        .frame(width: 50, height: 50)
                                }
                                .opacity(viewModel.bet <= (viewModel.coin - 50) ? 1 : 0.5)
                                .disabled(viewModel.bet <= (viewModel.coin - 50) ? false : true)
                            }
                        }
                        .padding(.horizontal, 25)
                        
                        HStack {
                            Button(action: {
                                viewModel.spin()
                            }) {
                                Image(.betBrn)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 170, height: 60)
                            }
                            
                            Button(action: {
                                viewModel.isTurbo = true
                                viewModel.spin()
                            }) {
                                Image(.turboBtn)
                                    .resizable()
                                    .frame(width: 170, height: 53)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.top, 10)
                    
                    VStack(spacing: 0) {
                        Text("lAST wIN")
                            .font(.custom("Koulen-Regular", size: 24))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                     Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                            .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                          Color(red: 34/255, green: 12/255, blue: 99/255),
                                                          Color(red: 97/255, green: 17/255, blue: 202/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(LinearGradient(colors: [Color(red: 119/255, green: 228/255, blue: 255/255),
                                                                    Color(red: 201/255, green: 92/255, blue: 255/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 1)
                                    .overlay {
                                        Text("\(viewModel.win)")
                                            .font(.custom("Koulen-Regular", size: 23))
                                            .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                     Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                            .padding(.leading, 10)
                                    }
                            }
                            .frame(height: 40)
                            .cornerRadius(6)
                            .padding(.horizontal, 40)
                    }
                    
                    VStack(spacing: 0) {
                        Text("Combinations")
                            .font(.custom("Koulen-Regular", size: 24))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                     Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                            .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                        
                        Image(.combinThunder)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 350, height: 80)
                    }
                }
                
            }
            .padding(.top)
            
            if viewModel.win >= 2000 {
                ZStack(alignment: .bottom) {
                    ZStack(alignment: .top) {
                        LinearGradient(colors: [Color(red: 57/255, green: 187/255, blue: 234/255),
                                                Color(red: 13/255, green: 22/255, blue: 138/255),
                                                Color(red: 26/255, green: 14/255, blue: 119/255),
                                                Color(red: 130/255, green: 74/255, blue: 216/255)], startPoint: .top, endPoint: .bottomTrailing).opacity(0.9)
                        
                        Image(.lighting2)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                    }
                    
                    VStack {
                        Image(.coins1)
                            .resizable()
                        
                        Image(.coins2)
                            .resizable()
                    }
                 
                    Image(.lighting3)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 350)
                }
                .ignoresSafeArea()
                
                VStack(spacing: 90) {
                    Image(.winThun)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 300, height: 200)
                    
                    HStack {
                        Text("\(viewModel.win)")
                            .font(.custom("Koulen-Regular", size: 60))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                     Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                            .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                        
                    }
                    
                    Button(action: {
                        viewModel.win = 0
                    }) {
                        Image(.take2)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 133, height: 50)
                    }
                }
            }
        }
    }
}

#Preview {
    ThunderSlotsView()
}

