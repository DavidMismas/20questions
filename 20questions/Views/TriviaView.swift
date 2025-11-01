//
//  TriviaView.swift
//  20questions
//
//  Created by David Mišmaš on 2. 11. 25.
//

import SwiftUI

struct TriviaView: View {
    
    @EnvironmentObject private var triviaManager: TriviaManager
    
    var body: some View {
        if triviaManager.isGameOver {
            VStack(spacing: 20) {
                Text("Game Over")
                    .font(.largeTitle)
                Text("Score: \(triviaManager.score)/20")
                    .font(.largeTitle)
                Button {
                    Task.init {
                        await triviaManager.fetchTrivia()
                    }
                } label: {
                    PrimaryButton(text: "Play Again")
                }

            }
            .foregroundStyle(Color.accent)
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.background)
        } else {
            QuestionView()
                .environmentObject(triviaManager)
        }
        
    }
}

#Preview {
    TriviaView()
        .environmentObject(TriviaManager())
}
