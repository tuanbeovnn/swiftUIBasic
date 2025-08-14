//
//  ContentView.swift
//  ProfileCard
//
//  Created by Tuan Nguyen on 14.8.2025.
//

import SwiftUI

struct Friend: Identifiable, Hashable {
    var id: UUID = UUID()
    var name: String
    var isOnline: Bool
}

struct ContentView: View {
    @State private var friends: [Friend] = [
        .init(name: "Anna", isOnline: true),
        .init(name: "Bob", isOnline: false),
        .init(name: "Charlie", isOnline: true),
    ]
    var body: some View {
        NavigationStack {
            List {
                ForEach(friends) {
                    friend in
                    NavigationLink(value: friend) {
                        HStack {
                            Circle()
                                .frame(width: 10, height: 10)
                                .foregroundColor(
                                    friend.isOnline ? .green : .gray
                                )
                            Text(friend.name)
                            Spacer()
                            if friend.isOnline {
                                Text(" online")
                                    .font(.caption)
                                    .foregroundStyle(.green)
                            }
                        }
                    }
                }
                .onDelete(perform: delete)
                .onMove(perform: move)

            }
        }
    }

    private func delete(at offsets: IndexSet) {
        friends.remove(atOffsets: offsets)
    }
    private func move(from source: IndexSet, to destination: Int) {
        friends.move(fromOffsets: source, toOffset: destination)
    }

}

#Preview {
    ContentView()
}
