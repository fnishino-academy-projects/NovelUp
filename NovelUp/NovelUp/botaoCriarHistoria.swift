//
//  botaoCriarHistoria.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

struct botaoCriarHistoria : View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.timestamp, ascending: true)],
        animation: .default)
    private var items: FetchedResults<Item>
    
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
            let newItem = Item(context: viewContext)
            newItem.timestamp = Date()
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

struct botaoCriarHistoria_Previews: PreviewProvider {
    static var previews: some View {
        botaoCriarHistoria().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
