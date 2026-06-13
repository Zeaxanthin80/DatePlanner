import SwiftUI


struct BackgroundHelperView: View {
    var body: some View {
        Image("Background")
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
        // A soft gradient to improve text legibility
        LinearGradient(
            colors: [Color.black.opacity(0.25), Color.clear],
            startPoint: .top,
            endPoint: .center
        )
        .ignoresSafeArea()
    }
}

#Preview {
    BackgroundHelperView()
}
