//
//  ContentView.swift
//  ProfileCard
//
//  Created by Tuan Nguyen on 14.8.2025.
//

import SwiftUI

struct ContentView: View {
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
            Divider()
                .frame(height: 2)
                .background(Color.blue)
            
            HStack(spacing: 40) {
                VStack {
                        Text("Posts")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        Text("120")
                            .font(.headline)
                    }
                    
                    Divider()
                        .frame(height: 30)
                    
                    VStack {
                        Text("Followers")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        Text("250")
                            .font(.headline)
                    }
                    
                    Divider()
                        .frame(height: 30)
                    
                    VStack {
                        Text("Following")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        Text("180")
                            .font(.headline)
                    }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
