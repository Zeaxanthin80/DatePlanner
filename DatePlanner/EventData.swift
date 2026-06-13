import SwiftUI
import Combine


class EventData: ObservableObject {
    @Published var events: [Event] = [
        Event(symbol: "bolt.fill",
              color: .orange,
              title: "Robotics Competition",
              tasks: [EventTask(text: "Calibrate robot motors"),
                      EventTask(text: "Test autonomous mode"),
                      EventTask(text: "Pack team tools"),
                      EventTask(text: "Review competition rules"),
                     ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 14)),
        Event(symbol: "laptopcomputer",
              color: .blue,
              title: "Hackathon",
              tasks: [EventTask(text: "Form a team"),
                      EventTask(text: "Brainstorm project ideas"),
                      EventTask(text: "Prepare laptop and chargers"),
                      EventTask(text: "Review API documentation"),
                     ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 7)),
        Event(symbol: "leaf.fill",
              color: .green,
              title: "Spring Garden Planting",
              tasks: [EventTask(text: "Buy tomato seeds"),
                      EventTask(text: "Prepare soil beds"),
                      EventTask(text: "Water seedlings"),
                      EventTask(text: "Set up irrigation system"),
                     ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 3)),
        Event(symbol: "gear",
              color: .red,
              title: "Arduino Project Workshop",
              tasks: [EventTask(text: "Gather circuit components"),
                      EventTask(text: "Review project documentation"),
                      EventTask(text: "Test sensor connections"),
                      EventTask(text: "Write firmware code"),
                     ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 10)),
        Event(symbol: "camera.macro",
              color: .pink,
              title: "Flower Garden Blooming",
              tasks: [EventTask(text: "Prune dead flowers"),
                      EventTask(text: "Add mulch to beds"),
                      EventTask(text: "Check soil moisture"),
                      EventTask(text: "Take garden photos"),
                     ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 21)),
        Event(symbol: "square.and.pencil",
              color: .purple,
              title: "Code Review Meeting",
              tasks: [
                  EventTask(text: "Prepare code for review"),
                  EventTask(text: "Document changes"),
                  EventTask(text: "Test all features"),
                  EventTask(text: "Gather feedback"),
              ],
              date: Date.roundedHoursFromNow(60 * 60 * 24)),
        Event(symbol: "hammer.fill",
              color: .cyan,
              title: "Robot Assembly Session",
              tasks: [
                  EventTask(text: "Order replacement parts"),
                  EventTask(text: "Review assembly diagrams"),
                  EventTask(text: "Organize workspace"),
                  EventTask(text: "Complete mechanical build"),
              ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 28)),
        Event(symbol: "carrot.fill",
              color: .orange,
              title: "Vegetable Garden Harvest",
              tasks: [
                  EventTask(text: "Pick ripe vegetables"),
                  EventTask(text: "Water remaining plants"),
                  EventTask(text: "Prepare compost"),
                  EventTask(text: "Plan next season crops"),
              ],
              date: Date.from(month: 8, day: 15, year: 2026)),
        Event(symbol: "command",
              color: .indigo,
              title: "JavaScript Framework Study",
              tasks: [
                  EventTask(text: "Watch tutorial videos"),
                  EventTask(text: "Build sample project"),
                  EventTask(text: "Review best practices"),
                  EventTask(text: "Complete coding challenge"),
              ],
              date: Date.roundedHoursFromNow(60 * 60 * 24 * 5)),
    ]

    func delete(_ event: Event) {
        events.removeAll { $0.id == event.id }
    }
    
    func add(_ event: Event) {
        events.append(event)
    }
    
    func exists(_ event: Event) -> Bool {
        events.contains(event)
    }
    
    func sortedEvents(period: Period) -> Binding<[Event]> {
        Binding<[Event]>(
            get: {
                self.events
                    .filter {
                        switch period {
                        case .nextSevenDays:
                            return $0.isWithinSevenDays
                        case .nextThirtyDays:
                            return $0.isWithinSevenToThirtyDays
                        case .future:
                            return $0.isDistant
                        case .past:
                            return $0.isPast
                        }
                    }
                    .sorted { $0.date < $1.date }
            },
            set: { events in
                for event in events {
                    if let index = self.events.firstIndex(where: { $0.id == event.id }) {
                        self.events[index] = event
                    }
                }
            }
        )
    }
}

enum Period: String, CaseIterable, Identifiable {
    case nextSevenDays = "Next 7 Days"
    case nextThirtyDays = "Next 30 Days"
    case future = "Future"
    case past = "Past"
    
    var id: String { self.rawValue }
    var name: String { self.rawValue }
}

extension Date {
    static func from(month: Int, day: Int, year: Int) -> Date {
        var dateComponents = DateComponents()
        dateComponents.year = year
        dateComponents.month = month
        dateComponents.day = day
        
        let calendar = Calendar(identifier: .gregorian)
        if let date = calendar.date(from: dateComponents) {
            return date
        } else {
            return Date()
        }
    }

    static func roundedHoursFromNow(_ hours: Double) -> Date {
        let exactDate = Date(timeIntervalSinceNow: hours)
        guard let hourRange = Calendar.current.dateInterval(of: .hour, for: exactDate) else {
            return exactDate
        }
        return hourRange.end
    }
}
