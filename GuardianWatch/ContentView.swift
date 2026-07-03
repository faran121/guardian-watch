//
//  ContentView.swift
//  GuardianWatch
//
//  Created by Work on 01/05/2024.
//

import SwiftUI
import SwiftUI
import Combine

// Model
struct AccessAttempt: Identifiable {
    var id = UUID()
    var date: Date
    var isSuccess: Bool
    var detail: String
}

// ViewModel
class AttemptsViewModel: ObservableObject {
    @Published var attempts: [AccessAttempt] = []

    init() {
        loadSampleData()
    }

    private func loadSampleData() {
        let sampleDetails = ["Wrong Passcode", "Face ID Recognition Failed", "Successfully Logged In"]
        let success = [true, false, true]

        for i in 0..<3 {
            let attempt = AccessAttempt(
                date: Date().addingTimeInterval(-Double(i * 60)), // 1 minute apart
                isSuccess: success[i],
                detail: sampleDetails[i]
            )
            attempts.append(attempt)
        }
    }
}

// Detail View
struct AttemptDetailView: View {
    var attempt: AccessAttempt

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Attempt Details")
                .font(.title)
            HStack {
                Text("Status:")
                Text(attempt.isSuccess ? "Success" : "Failure")
                    .foregroundColor(attempt.isSuccess ? .green : .red)
                    .fontWeight(.semibold)
            }
            HStack {
                Text("Detail:")
                Text(attempt.detail)
            }
            HStack {
                Text("Date:")
                Text("\(attempt.date, formatter: itemFormatter)")
            }
            Spacer()
        }
        .padding()
        .navigationBarTitle("Attempt Detail", displayMode: .inline)
    }

    private var itemFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .medium
        return formatter
    }
}

// Attempts Log View
struct AttemptsLogView: View {
    @ObservedObject var viewModel: AttemptsViewModel

    var body: some View {
        NavigationView {
            List(viewModel.attempts) { attempt in
                NavigationLink(destination: AttemptDetailView(attempt: attempt)) {
                    VStack(alignment: .leading) {
                        Text(attempt.isSuccess ? "Success" : "Failure")
                            .foregroundColor(attempt.isSuccess ? .green : .red)
                        Text(attempt.detail)
                            .font(.subheadline)
                        Text("Date: \(attempt.date, formatter: itemFormatter)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("Access Attempts")
        }
    }

    private var itemFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter
    }
}

// Main View
struct MainView: View {
    var body: some View {
        NavigationView {
            Text("Welcome to WTMP Guard")
                .navigationTitle("WTMP Guard")
        }
    }
}

// ContentView with Tabs
struct ContentView: View {
    var viewModel = AttemptsViewModel()

    var body: some View {
        TabView {
            MainView()
                .tabItem {
                    Label("Main", systemImage: "house.fill")
                }

            AttemptsLogView(viewModel: viewModel)
                .tabItem {
                    Label("Attempts", systemImage: "list.bullet.rectangle")
                }
        }
    }
}


#Preview {
    ContentView()
}
