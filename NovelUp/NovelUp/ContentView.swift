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
                    .onDelete(perform: deleteItems)
                    
                }
            .navigationTitle("Histórias")
            .add(self.searchBar)
        }
    }

    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { historias[$0] }.forEach(viewContext.delete)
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

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .medium
    return formatter
}()

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
