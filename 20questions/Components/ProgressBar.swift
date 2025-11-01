//
//  ProgressBar.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import SwiftUI

struct ProgressBar: View {
    
    var progress: CGFloat
    
    var body: some View {
        ZStack(alignment: .leading) {
            Rectangle()
                .frame(maxWidth: 350, maxHeight: 20)
                .foregroundStyle(Color.light)
                .cornerRadius(10)
            Rectangle()
                .frame(width: progress, height: 20)
                .foregroundStyle(Color.accentColor)
                .cornerRadius(10)
        }
    }
}

#Preview {
    ProgressBar(progress: 50)
}
