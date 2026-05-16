import PopupView
import SwiftUI

// 主视图。
struct ContentView: View {
    @State private var showingPopup = false
    @State private var isPinned = false

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 24) {
                Text("PopupView")
                    .font(.largeTitle.bold())

                Text("核心点：浮层内容独立成子视图，展示方式由 `.popup` modifier 配置。")
                    .foregroundStyle(.secondary)

                Button("显示顶部浮层") {
                    showingPopup.toggle()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Popup")
            .popup(isPresented: $showingPopup) {
                PopupCard(isPinned: $isPinned)
            } customize: {
                $0
                    .type(.floater())
                    .displayMode(.overlay)
                    .position(.top)
                    .autohideIn(2)
                    .closeOnTapOutside(true)
                    .backgroundColor(.black.opacity(0.16))
            }
        }
    }
}

// 浮层内容。
private struct PopupCard: View {
    @Binding var isPinned: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("PopupView Float")
                .font(.headline)

            Text(isPinned ? "当前状态：Pinned" : "当前状态：Normal")
                .foregroundStyle(.secondary)

            Button("切换状态") {
                isPinned.toggle()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .padding(.horizontal, 16)
    }
}
