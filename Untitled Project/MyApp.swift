import SwiftUI
@main struct MyApp: App {@State private var slidersbrain = 0.0
    @State private var meow = ""
    var body: some Scene {
        WindowGroup {TextEditor(text: $meow).padding(.top, 36) .font(.system(size:16)).scrollContentBackground(.hidden).padding().frame(minWidth: 300,minHeight: 300).glassEffect(.regular, in: .rect(cornerRadius: 12)).ignoresSafeArea().containerBackground(.clear,for:.window).onAppear {NSApp.windows.first?.hasShadow = false; NSApp.windows.first?.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopIconWindow)) + 1) }}.windowStyle(.hiddenTitleBar)}}
