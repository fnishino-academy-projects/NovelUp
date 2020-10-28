//
//  HistoriaView.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

struct HistoriaView : View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Page.id, ascending: true)],
        animation: .default)
    
    private var paginas: FetchedResults<Page>
    @State private var currentPage : Int = 0
    @State private var a = "a"
//    paginas[0].fromHistory!.lastViewedPage
    
    var body: some View {
        ScrollView {
            VStack {
                ForEach(0..<sizes[Int(currentPage)], id: \.self) { index in
                    Text(Campos[currentPage][index])
                    ZStack {
                        Rectangle().stroke(Color.red)
                        TextEditor(text: $a)
                    }
                }
            }
        }
        .toolbar(content: {
            HStack {
            Button(action: {currentPage -= 1}, label: {
                Text("Ant")
            })
            Button(action: {currentPage += 1}, label: {
                Text("Prox")
            })
            }
        })
        .navigationTitle("História \(paginas[0].fromHistory!.name!), Fase \(currentPage + 1) ")
    }

}

