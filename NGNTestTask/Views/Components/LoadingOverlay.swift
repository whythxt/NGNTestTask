import SwiftUI

struct LoadingOverlay: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.25)
                .ignoresSafeArea()

            ProgressView()
                .controlSize(.large)
                .padding(24)
                .background(.regularMaterial, in: .rect(cornerRadius: 16))
        }
    }
}

#Preview {
    LoadingOverlay()
}
