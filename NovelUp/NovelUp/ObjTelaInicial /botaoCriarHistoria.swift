//
//  botaoCriarHistoria.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

let sizes = [8, 9, 12]
let Campos = [["Era uma vez...", "Todo dia...", "Até que um dia...", "E por isso...", "E por isso...", "Até que finalmente...", "Desde então..."], ["A abertura", "Estabeleça a cena", "Introduza a personagem", "Uma série de eventos", "Conflitos e obstáculos", "Turning points", "Mudança nas personagens", "Climax", "Resolução"], ["Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça", "Preguiça"]]

struct botaoCriarHistoria : View {
    @Environment(\.managedObjectContext) private var viewContext //Talvez isso saia daqui quando MVVM estiver integrado\

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \History.creationDate, ascending: true)],
        animation: .default)
    private var historias: FetchedResults<History>

    
    @ObservedObject var viewModel : HistoriaViewModel

    var body: some View{
        HStack{
            Image(systemName: "plus")
                .resizable()
                .frame(width: 30, height: 30, alignment: .center)
                .foregroundColor(Color("TextColor"))
                .padding(20)
                .background(Color("BackgroundPhoto"))
                //.border(Color("BorderPhoto"), width: 1)
                
            
            Button("Criar nova história"){
                viewModel.objectWillChange.send()
                viewModel.addItem(context: viewContext)
            }
            .font(.system(size: 25, weight: .bold, design: .default))
            .foregroundColor(Color("TextColor"))
            .padding(15)
        }
        .padding(15)
        .background(Color("BackgroundView"))
        //.border(Color("BorderButton"), width: 1)
    }
}

struct BB: PreviewProvider {
    static var previews: some View {
        botaoCriarHistoria(viewModel: HistoriaViewModel()).environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
