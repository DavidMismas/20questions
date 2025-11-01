//
//  WelcomeView.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import SwiftUI

struct WelcomeView: View {
    
    @StateObject var triviaManager = TriviaManager()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 40) {
                
                VStack(spacing: 29) {
                    Text("Welcome to 20 Questions")
                        .titleText()
                    
                    Text("Are you ready?")
                        .font(.system(size: 20))
                        .foregroundStyle(Color.fontColorMain)
                        .multilineTextAlignment(.center)
                }
                
                NavigationLink {
                    TriviaView()
                        .environmentObject(triviaManager)
                } label: {
                    PrimaryButton(text: "Start")
                }
                
              
                
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .edgesIgnoringSafeArea(.all)
            .background(Color.background)
        }
    }
}

#Preview {
    WelcomeView()
}
