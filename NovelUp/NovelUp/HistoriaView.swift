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
    
    private var fases: [Fase_] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]
    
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
        .navigationTitle("História \(paginas[0].fromHistory!.title!), Fase \(currentPage + 1) ")
    }

}

struct Fase_: Identifiable {
    var id: Int
    var etapas:Int
    var etapasCompletas: Int
    // Colocar a fase do banco de dados salva aqui
}

struct HistoriaView_Previews: PreviewProvider {
    static var previews: some View {
        HistoriaView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
