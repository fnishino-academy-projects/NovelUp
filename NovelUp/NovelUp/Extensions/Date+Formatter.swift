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
        formatador.timeZone = .current
        formatador.locale = .current
        let template = "MM/dd/yyyy"
        formatador.dateFormat = DateFormatter.dateFormat(fromTemplate: template, options: 0, locale: formatador.locale)!
        return formatador.string(from: self)
    }
}
