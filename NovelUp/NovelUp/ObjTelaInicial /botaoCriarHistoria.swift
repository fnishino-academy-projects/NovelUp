//
//  botaoCriarHistoria.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

let sizes = [7, 9, 17]
let Campos = [["Era uma vez...", "Todo dia...", "Até que um dia...", "E por isso...", "E por isso...", "Até que finalmente...", "Desde então..."], ["A abertura", "Estabeleça a cena", "Introduza a personagem", "Uma série de eventos", "Conflitos e obstáculos", "Turning points", "Mudança nas personagens", "Climax", "Resolução"], ["Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça"]]

struct botaoCriarHistoria : View {
    @Environment(\.managedObjectContext) private var viewContext //Talvez isso saia daqui quando MVVM estiver integrado

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \History.creationDate, ascending: true)],
        animation: .default)
    private var historias: FetchedResults<History>
    
    @ObservedObject var viewModel : HistoriaViewModel

    var body: some View{
        HStack{
            Image(systemName: "plus")
                .resizable()
                .frame(width: 25, height: 25, alignment: .center)
                .foregroundColor(.black)
                .padding(20)
                .border(Color.gray, width: 1)
                
            
            Button("Criar nova história"){
                addItem()
            }
            .font(.system(size: 25, weight: .bold, design: .default))
            .foregroundColor(.black)
            .padding(15)
        }
        .padding(15)
        .border(Color.gray, width: 1)
    }
    
    private func addItem() {
        withAnimation {
            let newHistory = History(context: viewContext)
            newHistory.id = UUID()
            newHistory.creationDate = Date()
            newHistory.title = "História \(historias.count + 1)"
            newHistory.historyProgress = .phaseOne
            newHistory.lastViewedPage = 0
            for i in 0..<3 {
                let newPage = Page(context: viewContext)
                newPage.id = Int16(i)
                newPage.size = Int16(sizes[i])
                var textArray = [String]()
                for j in 0..<newPage.size {
                    textArray.append("TextBox \(j)")
                }
                newPage.texts = textArray
                newPage.fromHistory = newHistory
            }
            saveContext()
        }
    }
    
    private func saveContext(){
        do {
            try viewContext.save()
        } catch {
            // Replace this implementation with code to handle the error appropriately.
            // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
    }
}
/*
struct botaoCriarHistoria_Previews: PreviewProvider {
    static var previews: some View {
        botaoCriarHistoria().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
*/
