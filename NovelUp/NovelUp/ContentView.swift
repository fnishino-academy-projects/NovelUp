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
    
    @ObservedObject var viewModel : HistoriaViewModel = HistoriaViewModel()
    @ObservedObject var searchBar : SearchBar = SearchBar()
    @State var escrever : Bool = false
    
    var body: some View {
        NavigationView{
            List {
                botaoCriarHistoria(viewModel: viewModel, function: {
                    viewModel.objectWillChange.send()
                    viewModel.addItem(context: viewContext)
                    escrever.toggle()
                })
                /*.environment(\.managedObjectContext, viewContext)*/
                ForEach(historias.filter {
                    searchBar.text.isEmpty || $0.title!.localizedStandardContains(searchBar.text)
                }) { historia in
                    ZStack {
                        botaoVisualizarHistoria(historia)
                        NavigationLink(destination: VisualizacaoHistoria(historia: historia, viewModel: viewModel)){
                            //                        NavigationLink(destination: HistoriaView(viewModel: viewModel, historia: historia)){
                        }
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        viewModel.deleteItems(context: viewContext, index: index)
                    }
                }
            }
            .fullScreenCover(isPresented: $escrever, content:{
                HistoriaView(viewModel: viewModel, historia: viewModel.historiaModel.last!)
            })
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
