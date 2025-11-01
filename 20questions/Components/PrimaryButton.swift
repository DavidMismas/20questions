//
//  PrimaryButton.swift
//  20questions
//
//  Created by David Mišmaš on 1. 11. 25.
//

import SwiftUI

struct PrimaryButton: View {
    
    var text: String
    var backgroundColor: Color = Color("AccentColor")
    
    
    var body: some View {
        Text(text)
            .frame(maxWidth: .infinity)
            
            .foregroundStyle(Color(.white))
            .font(.system(size: 18, weight: .semibold))
            .padding()
            .padding(.horizontal)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 30))
            .shadow(radius: 10)
            .padding()
    }
}

#Preview {
    PrimaryButton(text: "Next")
}
