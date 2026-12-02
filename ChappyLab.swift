import SwiftUI

@main
struct ChappyLabApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var verified = false
    private let accent = Color(red: 0.73, green: 0.25, blue: 0.48)
    var body: some View {
        ZStack {
            Color(red: 1, green: 0.94, blue: 0.97).ignoresSafeArea()
            VStack(spacing: 24) {
                Text("CHAPPY LAB")
                    .font(.system(.title2, design: .rounded).weight(.bold))
                    .tracking(4)
                Image(systemName: verified ? "checkmark.circle.fill" : "sparkles")
                    .font(.system(size: 68))
                    .accessibilityHidden(true)
                Text(verified ? "ちゃっぴー単独開発成功！" : "ちゃっぴーの実験室")
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)
                    .accessibilityAddTraits(.isHeader)
                Button {
                    verified.toggle()
                } label: {
                    Text(verified ? "もう一度" : "動作確認ボタン")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 28)
                        .padding(.vertical, 16)
                        .background(accent, in: RoundedRectangle(cornerRadius: 16))
                }
                Text("v0.0.1")
                    .font(.caption.monospaced())
            }
            .foregroundStyle(accent)
            .padding(24)
        }
    }
}
