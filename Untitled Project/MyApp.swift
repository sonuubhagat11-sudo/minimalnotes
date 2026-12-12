/*welcome and tysmmm for using this (:*/import SwiftUI
@main struct MyApp: App {@State private var slidersbrain = 0.0

    @State private var meowy = "This shows smaller text that can go in one line."
    @AppStorage("savedText") private var text = ""
    @Environment(\.openWindow) private var newn
    var body: some Scene {
        WindowGroup(id: "minimalnotes") {
            
            nv()
                .toolbar {
                    Button("", systemImage: "plus.square") {
                        newn(id: "minimalnotes")
                        }.toolbarBackground(.hidden, for: .windowToolbar)}
        
                .onAppear {NSApp.windows.forEach { window in
                    window.hasShadow = false;
                        window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopIconWindow)) + 2)
                    window.standardWindowButton(.miniaturizeButton)?.isHidden = true
                    window.standardWindowButton(.zoomButton)?.isHidden = true
                    
                }}}.windowStyle(.hiddenTitleBar)
    }    }
struct nv: View {
    @State private var meow = "Welcome! This is a very lightweight note app. Press the + icon in a square to make a new note!"
    var body: some View {
        TextEditor(text: $meow).padding(.top, 45) .font(.system(size:16)).scrollContentBackground(.hidden)
            .padding().frame(minWidth: 300,minHeight: 300)
            .glassEffect(.regular, in: .rect(cornerRadius: 0))
            .ignoresSafeArea()
        .containerBackground(.clear, for:.window)}}

 
