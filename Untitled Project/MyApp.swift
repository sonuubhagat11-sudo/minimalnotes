/*welcome and tysmmm for using this (:*/import SwiftUI
@main struct MyApp: App {@State private var slidersbrain = 0.0
    
    @State private var meowy = "This shows smaller text that can go in one line."
    @AppStorage("savedText") private var text = ""

    var body: some Scene {
        WindowGroup(id: "minimalnotes", for: UUID.self) { $id in
            nv(nid: $id.wrappedValue ?? UUID())
                
                    .onAppear {NSApp.windows.forEach { window in
                        window.hasShadow = false;
                        window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopIconWindow)) + 2)
                        window.standardWindowButton(.miniaturizeButton)?.isHidden = true
                        window.standardWindowButton(.zoomButton)?.isHidden = true
                        
                    }}}.windowStyle(.hiddenTitleBar)
        }    }
    
    struct nv: View {
        let nid: UUID
        @State private var tint: Color = .clear
        @Environment(\.openWindow) private var newn
        @AppStorage private var meow: String
        init(nid: UUID) {
            self.nid = nid
            self._meow = AppStorage(
                wrappedValue: "Welcome! This is a very lightweight note app. Press the + icon in a square to make a new note!",
                "note_\(nid.uuidString)",
            )
        }
        var body: some View {     TextEditor(text: $meow).padding(.top, 45) .font(.system(size:16)).scrollContentBackground(.hidden)
                .padding().frame(minWidth: 300,minHeight: 300)
                .glassEffect(.regular, in: .rect(cornerRadius: 0))
                .ignoresSafeArea()
            .containerBackground(.clear, for:.window).background(tint.opacity(0.25))
            .toolbar { ColorPicker("Tint Background", selection: $tint, supportsOpacity: false)
                    .fixedSize()
                Button("", systemImage: "plus.square") {
                    newn(id: "minimalnotes", value: UUID())
                   

                }.toolbarBackground(.hidden, for: .windowToolbar)}}}
    
