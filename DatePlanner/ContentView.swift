import SwiftUI


struct ContentView: View {
    @EnvironmentObject private var eventData: EventData

    var body: some View {

            NavigationView {
                EventList()
                    
                Text("Select an Event")
                    .foregroundStyle(.secondary)
                    .background(Color.clear)
            }


    }
}

#Preview {
    ContentView()
        .environmentObject(EventData())
}
