//
//  HistoriaModel.swift
//  NovelUp
//
//  Created by Rodrigo Carvalho on 11/11/20.
//

import Foundation

extension History {
    
    //funções do modelo
    func printId() {
        if let id = self.id {
        print(id.uuidString)
        }
    }
}
