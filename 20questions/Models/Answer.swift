//
//  Answer.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import Foundation

struct Answer: Identifiable {
    var id = UUID()
    var text: AttributedString
    var isCorrect: Bool
}
