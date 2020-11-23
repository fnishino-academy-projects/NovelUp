//
//  ViewModel.swift
//  NovelUp
//
//  Created by Rodrigo Carvalho on 11/11/20.
//

import SwiftUI
import CoreData

class HistoriaViewModel : ObservableObject {
    
    @Published private(set) var historiaModel : [History] = HistoriaViewModel.fetch()
    
    private static func fetch () -> [History]{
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
        let imageData = UIImage.pngData(UIImage(named: "NPreto")!)
        let newHistory = History(context: context)
        newHistory.id = UUID()
        newHistory.creationDate = Date()
        newHistory.title = "História \(historiaModel.count)"
        newHistory.historyProgress = .phaseOne
        newHistory.synopsis = nil
        newHistory.genre = nil
        newHistory.tags = nil
        newHistory.image = imageData()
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
            newHistory.pages?.adding(newPage)
        }
        saveContext(context: context)
        historiaModel.append(newHistory)
        //print(historiaModel.description)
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
    
    func deleteItems(context: NSManagedObjectContext, index: Int) {
        let historia = historiaModel[index]
        context.delete(historia)
        historiaModel.remove(at: index)
        saveContext(context: context)
        //historiaModel = HistoriaViewModel.fetch()
        //print(historiaModel.description)
    }
    
    func updateImage(historia: History, imagem: UIImage) {
        let imageData = imagem.pngData()
        historia.image = imageData
    }
    
    func updateTitle(historia: History, title: String) {
        if title == ""{
            return
        } else {
            historia.title = title
        }
    }
    
    func updateSinopse(historia: History, sinopse: String) {
        if sinopse == ""{
            return      
        } else {
            historia.synopsis = sinopse
        }
    }
    
    func updateTags(historia: History, tags: String) {
        if tags == ""{
            return
        } else {
            historia.tags = tags
        }
    }
    
    func updateGenre(historia: History, genero: String) {
        historia.genre = genero
    }

}
