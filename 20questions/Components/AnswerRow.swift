//
//  AnswerRow.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import SwiftUI

struct AnswerRow: View {
    
    @EnvironmentObject private var triviaManager: TriviaManager
    
    var answer: Answer
    @State private var isSelected = false
    
    var green = Color(.green)
    var red = Color(.red)
    
    
    var body: some View {
        HStack(spacing: 20) {
            Image(systemName: "circle.fill")
            Text(answer.text)
                .bold()
            
            if isSelected {
                Spacer()
                Image(systemName: answer.isCorrect ? "checkmark.square.fill" : "xmark.square.fill")
                    .font(.title2)
                    .foregroundStyle(answer.isCorrect ? Color.greenAlert : Color.redAlert)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .foregroundStyle(triviaManager.answerSelected ? (isSelected ? Color.fontColorMain : Color.accent) : Color.accent)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .shadow(color: isSelected ? answer.isCorrect  ? Color.greenAlert : Color.redAlert : .gray, radius: 4, x: 0, y: 2)
       
        .onTapGesture {
            if !triviaManager.answerSelected {
                isSelected = true
                triviaManager.selectAnswer(answer: answer)
            }
            
        }
    }
}

#Preview {
    AnswerRow(answer: Answer(text: "Single", isCorrect: true))
        .environmentObject(TriviaManager())
}
