//
//  ContentView.swift
//  ProfileCard
//
//  Created by Tuan Nguyen on 14.8.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var isFollowing = false
    @State private var followers = 250

    var body: some View {
        VStack(spacing: 20) {
            Image("profile")
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 200)
                .clipShape(Circle())
                .shadow(radius: 20)

            Text("Tuan Nguyen")
                .font(.system(size: 32))
                .fontWeight(.bold)
                .foregroundColor(
                    Color(red: 0x80/255, green: 0x00/255, blue: 0xFF/255)
                )

            Divider()
                .frame(width: 200, height: 2)
                .background(Color.blue)

            Text("iOS Developer")
                .font(.subheadline)
                .foregroundColor(.gray)

            Text("Followers: \(followers)")
                .font(.headline)

            Button(action: {
                if isFollowing {
                    followers -= 1
                } else {
                    followers += 1
                }
                isFollowing.toggle()
            }) {
                Text(isFollowing ? "Unfollow" : "Follow")
                    .foregroundColor(.white)
                    .padding()
                    .frame(width: 120)
                    .background(isFollowing ? Color.red : Color.green)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
