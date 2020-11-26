//
//  GreenButton.swift
//  NovelUp
//
//  Created by Felipe Nishino on 26/11/20.
//

import SwiftUI

// TODO: Trocar o nome disso pelamor
struct Greenify : ViewModifier {
    func body(content: Content) -> some View {
        content
            .buttonStyle(PlainButtonStyle())
            .foregroundColor(.white)
            .background(Color("Background"))
            .cornerRadius(5)
    }
    
    private let cardCornerRadius : CGFloat = 15
    private let edgeLineWidth : CGFloat = 3
}

extension View {
    func greenify() -> some View {
        modifier(Greenify())
    }
}
