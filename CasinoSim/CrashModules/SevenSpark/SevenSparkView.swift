import SwiftUI

struct SevenSparkView: View {
    @StateObject var viewModel =  SevenSparkViewModel()
    @Environment(\.presentationMode) var presentationMode
    let columns: [GridItem] = Array(repeating: .init(.fixed(60), spacing: 0), count: 5)
    let symbolArray = ["spark1", "spark2", "spark3", "spark4", "spark5", "spark6"]
    let guessX = ["x100", "x50", "x25", "x15", "x10", "x5"]
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 66/255, green: 166/255, blue: 213/255),
                                    Color(red: 70/255, green: 21/255, blue: 101/255),
                                    Color(red: 119/255, green: 26/255, blue: 186/255)], startPoint: .top, endPoint: .bottomTrailing)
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
                        .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                 Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                        .outlineText(color: Color(red: 82/255, green: 0/255, blue: 140/255), width: 0.5)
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
                            .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                          Color(red: 34/255, green: 12/255, blue: 99/255)], startPoint: .leading, endPoint: .trailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color(red: 27/255, green: 154/255, blue: 249/255), lineWidth: 2)
                                    .overlay {
                                        VStack(spacing: 0) {
                                            LazyVGrid(columns: columns, spacing: 5) {
                                                ForEach(0..<25, id: \.self) { index in
                                                    Button(action: {
                                                        viewModel.openCell(at: index)
                                                    }) {
                                                        if let opened = viewModel.openedSymbols.first(where: { $0.index == index }) {
                                                            Image(opened.symbol.image)
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 50, height: 50)
                                                                .shadow(
                                                                    color: viewModel.winningIndexes.contains(index) &&
                                                                           viewModel.openedSymbols.filter { $0.symbol.image == "winScratch" }.count >= 3
                                                                           ? Color.yellow.opacity(0.8) : Color.clear,
                                                                    radius: 10
                                                                )

                                                        } else {
                                                            Image(.closed2)
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 50, height: 50)
                                                        }
                                                    }
                                                    .disabled(!viewModel.isGameActive || viewModel.openedSymbols.contains(where: { $0.index == index }) || viewModel.isBomb)
                                                }
                                            }
                                            
                                            VStack(spacing: 0) {
                                                Text("CARD COST")
                                                    .font(.custom("Koulen-Regular", size: 24))
                                                    .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                             Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                                    .outlineText(color: Color(red: 82/255, green: 0/255, blue: 140/255), width: 0.5)
                                                
                                                
                                                ZStack {
                                                    Rectangle()
                                                        .fill(LinearGradient(colors: [Color(red: 37/255, green: 45/255, blue: 162/255),
                                                                                      Color(red: 34/255, green: 12/255, blue: 99/255),
                                                                                      Color(red: 97/255, green: 17/255, blue: 202/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                                        .overlay {
                                                            RoundedRectangle(cornerRadius: 14)
                                                                .stroke(Color(red: 137/255, green: 189/255, blue: 252/255))
                                                                .overlay {
                                                                    Text("\(viewModel.bet)")
                                                                        .font(.custom("Koulen-Regular", size: 23))
                                                                        .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                                                 Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                                                }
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
                                                                .frame(width: 60, height: 60)
                                                        }
                                                        .opacity(viewModel.bet <= 10 ? 0.8 : 1)
                                                        .disabled(viewModel.bet <= 10 ? true : false)
                                                        
                                                        Spacer()
                                                        
                                                        Button(action:{
                                                            if viewModel.bet <= (viewModel.coin - 50) {
                                                                viewModel.bet += 50
                                                            }
                                                        }) {
                                                            Image(.plusBtn)
                                                                .resizable()
                                                                .frame(width: 60, height: 60)
                                                        }
                                                        .opacity(viewModel.bet <= (viewModel.coin - 50) ? 1 : 0.5)
                                                        .disabled(viewModel.bet <= (viewModel.coin - 50) ? false : true)
                                                    }
//                                                    .padding(.horizontal)
                                                }
                                                
                                                HStack {
                                                    Button(action: {
                                                        viewModel.startGame()
                                                    }) {
                                                        Rectangle()
                                                            .fill(LinearGradient(colors: [Color(red: 130/255, green: 215/255, blue: 255/255),
                                                                                          Color(red: 52/255, green: 43/255, blue: 212/255),
                                                                                          Color(red: 184/255, green: 89/255, blue: 231/255).opacity(0.5)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                                            .overlay {
                                                                Text("SHUFFLE THE CARDS")
                                                                    .font(.custom("Koulen-Regular", size: 24))
                                                                    .foregroundStyle(Color(red: 17/255, green: 12/255, blue: 58/255))
                                                            }
                                                            .frame(height: 40)
                                                            .cornerRadius(8)
                                                            .shadow(color: Color(red: 177/255, green: 48/255, blue: 224/255), radius: 5, y: 5)
                                                    }
                                                    .padding(.top, 10)
                                                }
                                                .padding(.horizontal, 20)
                                            }
                                            .padding(.top, 10)
                                            
                                            VStack(spacing: 0) {
                                                Text("VALUE OF SYMBOLS")
                                                    .font(.custom("Koulen-Regular", size: 24))
                                                    .foregroundStyle(LinearGradient(colors: [Color(red: 189/255, green: 244/255, blue: 255/255),
                                                                                             Color(red: 98/255, green: 181/255, blue: 233/255)], startPoint: .top, endPoint: .bottom))
                                                    .outlineText(color: Color(red: 82/255, green: 0/255, blue: 140/255), width: 0.5)
                                                
                                                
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
    SevenSparkView()
}

