//
//  ContentView.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 26/10/20.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \History.creationDate, ascending: true)],
        animation: .default)
    private var historias: FetchedResults<History>
    
    @ObservedObject var searchBar: SearchBar = SearchBar()
    
    @ObservedObject var viewModel : HistoriaViewModel = HistoriaViewModel()

    var body: some View {
        NavigationView{
                List {
                    
                    botaoCriarHistoria(viewModel: viewModel).environment(\.managedObjectContext, viewContext).padding(.leading)
                    ForEach(historias.filter {
                        searchBar.text.isEmpty || $0.title!.localizedStandardContains(searchBar.text)
                    }) { historia in
                        
                        ZStack{
                            
                            
                            botaoVisualizarHistoria(titulo:historia.title!, temFoto: true)
                            
                            NavigationLink(destination: VisualizacaoHistoria()){
                                

                            }
                        }      
                    }
                    .onDelete(perform: {IndexSet in
                        viewModel.objectWillChange.send()
                        viewModel.deleteItems(context: viewContext, offsets: IndexSet )
                    })
                    
                }
            .navigationTitle("Histórias")
            .add(self.searchBar)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
