//
//  ViewModel.swift
//  NovelUp
//
//  Created by Rodrigo Carvalho on 11/11/20.
//

import SwiftUI
import CoreData

class HistoriaViewModel : ObservableObject {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @Published private var historiaModel : [History] = HistoriaViewModel.initFromFetch()
    
    private static func initFromFetch () -> [History]{
        print("Entrei na função")
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: History.entity().name!)
        print("Tentei o fetch")
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: true)]
        print("Ordei")
        do {
            let coreDataItems = try PersistenceController.shared.container.viewContext.fetch(fetchRequest) as? [History]
            print("Fiz o fetch")
            if let coreDataItems = coreDataItems {
                if coreDataItems.count != 0 {return coreDataItems }
            }
        }
        catch {
            print("Error: Couldn't load [Item] from Core Data Store")
        }
        return [History]()
    }
}
