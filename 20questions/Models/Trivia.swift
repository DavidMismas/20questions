//
//  Trivia.swift
//  20questions
//
//  Created by David Mišmaš on 2. 11. 25.
//

import Foundation

struct Trivia: Decodable {
    var results: [Result]
    
    struct Result: Decodable, Identifiable {
        var id: UUID {
            UUID()
        }
        var category: String
        var correctAnswer: String
        var incorrectAnswers: [String]
        var question: String
        var type: String
        var difficulty: String
        
        var formattedQuestion: AttributedString {
            do {
              return try AttributedString(markdown: question)
            } catch {
                print("Error setting formatted question: \(error)")
                return ""
            }
        }
        
        var answers: [Answer] {
            do {
               let coreect = [Answer(text: try AttributedString(markdown: correctAnswer), isCorrect: true)]
                let incorrect = try incorrectAnswers.map { answer in
                    Answer(text: try AttributedString(markdown: answer), isCorrect: false)
                }
                let allAnswers = coreect + incorrect
                return allAnswers.shuffled()
                
            } catch {
                print("Error setting answers: \(error)")
                return []
            }
        }
    }
}
