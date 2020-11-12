//
//  ViewModel.swift
//  NovelUp
//
//  Created by Rodrigo Carvalho on 11/11/20.
//

import SwiftUI
import CoreData

class HistoriaViewModel : ObservableObject {
    
    @Published private var historiaModel : [History] = HistoriaViewModel.initFromFetch()
    
    private static func initFromFetch () -> [History]{
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: History.entity().name!)
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: true)]
        do {
            let coreDataItems = try PersistenceController.shared.container.viewContext.fetch(fetchRequest) as? [History]
            if let coreDataItems = coreDataItems {
                if coreDataItems.count != 0 {return coreDataItems }
            }
        }
        catch {
            print("Error: Couldn't load [Item] from Core Data Store")
        }
        return [History]()
    }
    
    
    func addItem(context: NSManagedObjectContext) {
        withAnimation {
            let newHistory = History(context: context)
            newHistory.id = UUID()
            newHistory.creationDate = Date()
            newHistory.title = "História viewmodel"
            newHistory.historyProgress = .phaseOne
            newHistory.lastViewedPage = 0
            for i in 0..<3 {
                let newPage = Page(context: context)
                newPage.id = Int16(i)
                newPage.size = Int16(sizes[i])
                var textArray = [String]()
                for j in 0..<newPage.size {
                    textArray.append("TextBox \(j)")
                }
                newPage.texts = textArray
                newPage.fromHistory = newHistory
            }
            saveContext(context: context)
            historiaModel.append(newHistory)
        }
    }
    
    func saveContext(context: NSManagedObjectContext){
        do {
            try context.save()
        } catch {
            // Replace this implementation with code to handle the error appropriately.
            // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
    }
    
    func deleteItems(context: NSManagedObjectContext, offsets: IndexSet) {
            for index in offsets {

                let obj = historiaModel[index]
                context.delete(obj)
                saveContext(context: context)
                
                let index = historiaModel.firstIndex(of: obj)!
                
                historiaModel.remove(at: index)
            }
    }
}
