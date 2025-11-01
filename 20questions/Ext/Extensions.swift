//
//  Extensions.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import Foundation
import SwiftUI

extension Text {
    
    func titleText() -> some View {
        self
        .font(.title)
        .bold()
        .foregroundStyle(Color.fontColorMain)
        .multilineTextAlignment(.center)
    }
    
}
