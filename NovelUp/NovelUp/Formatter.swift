//
//  Formatter.swift
//  NovelUp
//
//  Created by Rodrigo Carvalho on 11/11/20.
//

import Foundation

extension Date {
    
    func formatoData () -> String {
        let formatador = DateFormatter()
        formatador.dateFormat = "dd/MM/yyyy"
        return formatador.string(from: self)
    }
}
