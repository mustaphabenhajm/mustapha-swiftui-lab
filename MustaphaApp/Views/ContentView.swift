//
//  ContentView.swift
//  MustaphaApp
//
//  Created by Mustapha Benhaj Miniaoui on 9/1/2026.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @State private var ownerName = ""
    @State private var dateString = ""
    
    var backgroundColor: Color {
        #if canImport(UIKit)
        return Color(UIColor.systemBackground)
        #elseif canImport(AppKit)
        return Color(NSColor.windowBackgroundColor)
        #else
        return Color.white
        #endif
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Hello \(ownerName.isEmpty ? "there" : ownerName)")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()
            another_view
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(backgroundColor)
        .onAppear {
            ownerName = getDeviceOwnerName()
        }
    }
    
    var another_view : some View {
        VStack(spacing: 20) {
            Button(action: signIn) {
                HStack(spacing: 10) {
                    Image(systemName: "person.circle.fill")
                        .font(.title2)
                    Text("Sign In")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                    LinearGradient(
                        colors: [.blue, .indigo],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
            }
            .padding(.horizontal)
            Text("You signed in at:")
                .font(.subheadline)
                .foregroundColor(.gray)
            if !dateString.isEmpty {
                Text(dateString)
                    .font(.headline)
                    .foregroundColor(.black)
            }
        }
    }
    func getDeviceOwnerName() -> String {
        let user_name = UIDevice.current.name
        return user_name
    }
    func signIn(){
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        dateString = formatter.string(from: Date())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
