import SwiftUI

struct LoadingView: View {
    @State var isTab = false
    var body: some View {
        ZStack {
            ZStack(alignment: .bottom) {
                LinearGradient(colors: [Color(red: 57/255, green: 187/255, blue: 234/255),
                                        Color(red: 13/255, green: 22/255, blue: 138/255),
                                        Color(red: 26/255, green: 14/255, blue: 119/255),
                                        Color(red: 130/255, green: 74/255, blue: 216/255)], startPoint: .top, endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                Image(.stars)
                    .resizable()
                    .ignoresSafeArea()
                
                Image(.shadow)
                    .resizable()
                    .ignoresSafeArea()
                
                Image(.lighting)
                    .resizable()
                    .frame(height: 200)
                    .ignoresSafeArea(edges: .bottom)
            }
            .ignoresSafeArea(edges: .bottom)
            
            Image(.light)
                .resizable()
                .frame(width: 300, height: 400)
            
            VStack {
                ZStack {
                    Image(.coinsImg)
                        .resizable()
                        .frame(width: 260, height: 110)
                    
                    Image(.light)
                        .resizable()
                        .frame(width: 150, height: 200)
                    
                    HStack {
                        Text("GAME")
                            .font(.custom("Koulen-Regular", size: 60))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 233/255, blue: 140/255),
                                                                     Color(red: 255/255, green: 194/255, blue: 82/255)], startPoint: .leading, endPoint: .trailing))
                            .outlineText(color: Color(red: 28/255, green: 42/255, blue: 75/255), width: 2)
                        
                        Text("NAME")
                            .font(.custom("Koulen-Regular", size: 60))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 17/255, green: 162/255, blue: 214/255),
                                                                     Color(red: 30/255, green: 111/255, blue: 204/255)], startPoint: .leading, endPoint: .trailing))
                            .outlineText(color: Color(red: 28/255, green: 42/255, blue: 75/255), width: 2)
                    }
                    .offset(y: 50)
                }
                
                Spacer()
                
                Text("Loading...")
                    .font(.custom("Koulen-Regular", size: 40))
                    .foregroundStyle(LinearGradient(colors: [Color(red: 255/255, green: 233/255, blue: 140/255),
                                                             Color(red: 255/255, green: 194/255, blue: 82/255)], startPoint: .leading, endPoint: .trailing))
                    .outlineText(color: Color(red: 207/255, green: 143/255, blue: 87/255), width: 1)
                    .shadow(color: Color(red: 255/255, green: 207/255, blue: 64/255).opacity(0.7), radius: 5)
                    .padding(.bottom, 30)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                isTab = true
            }
        }
        .fullScreenCover(isPresented: $isTab) {
            TabBarView()
        }
    }
}

#Preview {
    LoadingView()
}

extension View {
    func outlineText(color: Color, width: CGFloat) -> some View {
        modifier(StrokeModifier(strokeSize: width, strokeColor: color))
    }
}

struct StrokeModifier: ViewModifier {
    private let id = UUID()
    var strokeSize: CGFloat = 1
    var strokeColor: Color = .blue
    
    func body(content: Content) -> some View {
        content
            .padding(strokeSize*2)
            .background (Rectangle()
                .foregroundStyle(strokeColor)
                .mask({
                    outline(context: content)
                })
            )}
    
    func outline(context:Content) -> some View {
        Canvas { context, size in
            context.addFilter(.alphaThreshold(min: 0.01))
            context.drawLayer { layer in
                if let text = context.resolveSymbol(id: id) {
                    layer.draw(text, at: .init(x: size.width/2, y: size.height/1.9))
                }
            }
        } symbols: {
            context.tag(id)
                .blur(radius: strokeSize)
        }
    }
}
