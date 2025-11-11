import SwiftUI

struct CirtrusSurgeView: View {
    @StateObject var viewModel =  CirtrusSurgeViewModel()
    @Environment(\.presentationMode) var presentationMode
    let columns: [GridItem] = Array(repeating: .init(.fixed(80), spacing: 20), count: 3)
    let symbolArray = ["itemCard1", "itemCard2", "itemCard3", "itemCard6", "itemCard4", "itemCard5"]
    let guessX = ["x3", "x50", "x5", "x100", "x10", "LOSE"]
   
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 224/255, green: 65/255, blue: 162/255),
                                    Color(red: 167/255, green: 16/255, blue: 18/255),
                                    Color(red: 224/255, green: 141/255, blue: 34/255),
                                    Color(red: 224/255, green: 141/255, blue: 34/255)], startPoint: .top, endPoint: .bottomTrailing)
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
                    
                    Text("YOUR GUESS")
                        .font(.custom("Koulen-Regular", size: 20))
                        .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                 Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                        .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                        .padding(.trailing)
                    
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
                    VStack {
                        Rectangle()
                            .fill(LinearGradient(colors: [ Color(red: 167/255, green: 16/255, blue: 18/255),Color(red: 224/255, green: 65/255, blue: 162/255),
                                                                      Color(red: 167/255, green: 16/255, blue: 18/255)], startPoint: .top, endPoint: .bottomTrailing).opacity(0.6))
                            .overlay {
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color(red: 255/255, green: 168/255, blue: 151/255), lineWidth: 2)
                                    .overlay {
                                        VStack {
                                            LazyVGrid(columns: columns, spacing: 15) {
                                                ForEach(0..<9, id: \.self) { index in
                                                    Button(action: {
                                                        viewModel.openCell(at: index)
                                                    }) {
                                                        if let opened = viewModel.openedSymbols.first(where: { $0.index == index }) {
                                                            Image(opened.symbol.image)
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 75, height: 75)
                                                                .shadow(
                                                                    color: viewModel.winningIndexes.contains(index) &&
                                                                           viewModel.openedSymbols.filter { $0.symbol.image == "winScratch" }.count >= 3
                                                                           ? Color.yellow.opacity(0.8) : Color.clear,
                                                                    radius: 10
                                                                )

                                                        } else {
                                                            Image(.closed)
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 75, height: 75)
                                                        }
                                                    }
                                                    .disabled(!viewModel.isGameActive || viewModel.openedSymbols.contains(where: { $0.index == index }) || viewModel.isBomb)
                                                }
                                            }
                                            
                                            VStack(spacing: 0) {
                                                Text("CARD COST")
                                                    .font(.custom("Koulen-Regular", size: 24))
                                                    .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                                             Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                                                    .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                                                
                                                
                                                ZStack {
                                                    Rectangle()
                                                        .fill(LinearGradient(colors: [Color(red: 255/255, green: 120/255, blue: 130/255),
                                                                                      Color(red: 160/255, green: 0/255, blue: 33/255),
                                                                                      Color(red: 230/255, green: 169/255, blue: 54/255).opacity(0.5)], startPoint: .top, endPoint: .bottom))
                                                        .overlay {
                                                            Text("\(viewModel.bet)")
                                                                .font(.custom("Koulen-Regular", size: 23))
                                                                .foregroundStyle(Color(red: 255/255, green: 232/255, blue: 207/255))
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
                                                            Rectangle()
                                                                .fill(Color(red: 255/255, green: 214/255, blue: 88/255))
                                                                .overlay {
                                                                    RoundedRectangle(cornerRadius: 8)
                                                                        .stroke(Color(red: 254/255, green: 241/255, blue: 183/255), lineWidth: 3)
                                                                        .overlay {
                                                                            Text("-")
                                                                                .font(.custom("Koulen-Regular", size: 24))
                                                                                .foregroundStyle(.black)
                                                                        }
                                                                }
                                                                .frame(width: 30, height: 30)
                                                                .cornerRadius(8)
                                                        }
                                                        .opacity(viewModel.bet <= 10 ? 0.8 : 1)
                                                        .disabled(viewModel.bet <= 10 ? true : false)
                                                        
                                                        Spacer()
                                                        
                                                        Button(action:{
                                                            if viewModel.bet <= (viewModel.coin - 50) {
                                                                viewModel.bet += 50
                                                            }
                                                        }) {
                                                            Rectangle()
                                                                .fill(Color(red: 255/255, green: 214/255, blue: 88/255))
                                                                .overlay {
                                                                    RoundedRectangle(cornerRadius: 8)
                                                                        .stroke(Color(red: 254/255, green: 241/255, blue: 183/255), lineWidth: 3)
                                                                        .overlay {
                                                                            Text("+")
                                                                                .font(.custom("Koulen-Regular", size: 24))
                                                                                .foregroundStyle(.black)
                                                                        }
                                                                }
                                                                .frame(width: 30, height: 30)
                                                                .cornerRadius(8)
                                                        }
                                                        .opacity(viewModel.bet <= (viewModel.coin - 50) ? 1 : 0.5)
                                                        .disabled(viewModel.bet <= (viewModel.coin - 50) ? false : true)
                                                    }
                                                    .padding(.horizontal)
                                                }
                                                
                                                HStack {
                                                    Button(action: {
                                                        viewModel.startGame()
                                                    }) {
                                                        Rectangle()
                                                            .fill(Color(red: 255/255, green: 214/255, blue: 88/255))
                                                            .overlay {
                                                                RoundedRectangle(cornerRadius: 8)
                                                                    .stroke(Color(red: 254/255, green: 241/255, blue: 183/255), lineWidth: 3)
                                                                    .overlay {
                                                                        Text("SHUFFLE THE CARDS")
                                                                            .font(.custom("Koulen-Regular", size: 24))
                                                                            .foregroundStyle(Color(red: 110/255, green: 34/255, blue: 13/255))
                                                                    }
                                                            }
                                                            .frame(height: 40)
                                                            .cornerRadius(8)
                                                            .shadow(color: Color(red: 254/255, green: 241/255, blue: 183/255), radius: 5, y: 5)
                                                    }
                                                    .padding(.top, 10)
                                                }
                                                .padding(.horizontal, 20)
                                            }
                                            .padding(.top, 10)
                                            
                                            VStack(spacing: 0) {
                                                Text("VALUE OF SYMBOLS")
                                                    .font(.custom("Koulen-Regular", size: 24))
                                                    .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 244/255, blue: 148/255),
                                                                                             Color(red: 255/255, green: 197/255, blue: 52/255)], startPoint: .top, endPoint: .bottom))
                                                    .outlineText(color: Color(red: 136/255, green: 52/255, blue: 1/255), width: 0.5)
                                                
                                                
                                                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                                                    ForEach(0..<6, id: \.self) { index in
                                                        HStack {
                                                            HStack(alignment: .bottom, spacing: 5) {
                                                                ForEach(0..<3) { index2 in
                                                                    Image(symbolArray[index])
                                                                        .resizable()
                                                                        .aspectRatio(contentMode: .fit)
                                                                        .frame(width: index2 == 0 ? 32 : index2 == 1 ? 24 : 18, height: index2 == 0 ? 32 : index2 == 1 ? 24 : 18)
                                                                }
                                                            }
                                                            Spacer()
                                                            Text(guessX[index])
                                                                .font(.custom("Koulen-Regular", size: 18))
                                                                .foregroundStyle(Color(red: 255/255, green: 232/255, blue: 207/255))
                                                        }
                                                        .padding(.horizontal)
                                                    }
                                                }
                                                
                                                
                                            }
                                            .padding(.top, 10)
                                        }
                                    }
                            }
                            .frame(height: 640)
                            .cornerRadius(16)
                            .padding(.horizontal)
                            .padding(.top)
                        

                    }
                }
            }
        }
    }
}

#Preview {
    CirtrusSurgeView()
}

