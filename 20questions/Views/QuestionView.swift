//
//  QuestionView.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import SwiftUI

struct QuestionView: View {
    
    @EnvironmentObject private var triviaManager: TriviaManager
    
    var body: some View {
        VStack(spacing: 40) {
          HStack {
                Text("20 question")
                  .titleText()
              Spacer()
              
              Text("\(triviaManager.index + 1) out of \(triviaManager.lenght)")
                  .foregroundStyle(Color.fontColorMain)
                  .fontWeight(.heavy)
            }
            ProgressBar(progress: triviaManager.progress)
            
         Divider()
            
            VStack(alignment: .leading) {
                Text(triviaManager.question)
                    .font(.system(size: 20))
                    .foregroundStyle(Color.fontColorMain)
                
                ForEach(triviaManager.answerChoices, id: \.id) {
                    answer in AnswerRow(answer: answer)
                        .environmentObject(triviaManager)
                }
            }
            Button {
                triviaManager.goToNextQuestion()
            } label: {
                PrimaryButton(
                    text: "Next",
                    backgroundColor: triviaManager.answerSelected ? Color.accentColor : Color.gray.opacity(0.3)
                )
            }
            .disabled(!triviaManager.answerSelected)

           
            
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)
        .navigationBarBackButtonHidden(true)
    }
        
}

#Preview {
    QuestionView()
        .environmentObject(TriviaManager())
}

