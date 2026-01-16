//
//  ContentView.swift
//  SimpleInsta
//
//  Created by ashnas on 1/16/26.
//

import SwiftUI

struct Post: Identifiable {
    let id = UUID()
    let username: String
    let caption: String
    let imageName: String
}

struct ContentView: View {
    let posts: [Post] = [
        Post(username: "ally.sunshine", caption: "A quiet moment.", imageName: "allyimage"),
        Post(username: "jake_from_state_farm", caption: "Just vibes", imageName: "jakeimage"),
        Post(username: "maddieee", caption: "Another day, another scroll!", imageName: "maddisonimage"),
        Post(username: "evan04", caption: "The best night", imageName: "evanimage"),
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(posts) { post in
                        PostCard(post: post)
                        Divider()
                    }
                }
            }
            .navigationTitle("Instagram")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Image(systemName: "camera")
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Image(systemName: "paperplane")
                }
            }
        }
    }
}

struct PostCard: View {
    let post: Post
    @State private var isLiked = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Circle()
                    .fill(.gray.opacity(0.3))
                    .frame(width: 34, height: 34)
                
                Text(post.username)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Image(systemName: "ellipsis")
            }
            .padding(.top, 10)
            .padding(.horizontal, 4)
            
            Image(post.imageName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, minHeight: 320, maxHeight: 320)
                .clipped()
                .overlay(
                    Image(systemName: "photo")
                        .font(.system(size: 40))
                        .opacity(0.0)
                )
            
            HStack(spacing: 16) {
                Button {
                    isLiked.toggle()
                }
                label: {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .foregroundColor(isLiked ? .red : .primary)
                }
                
                Image(systemName: "message")
                Image(systemName: "paperplane")
                
                Spacer()
                
                Image(systemName: "bookmark")
            }
            .font(.title3)
            .padding(.horizontal, 4)
            
            HStack(alignment: .top, spacing: 6) {
                Text(post.username)
                    .fontWeight(.semibold)
                Text(post.caption)
            }
            .font(.subheadline)
            .padding(.bottom, 12)
            .padding(.horizontal, 4)
        }
    }
}

#Preview {
    ContentView()
}
