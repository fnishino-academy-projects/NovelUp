//
//  ViewModel.swift
//  NovelUp
//
//  Created by Rodrigo Carvalho on 11/11/20.
//

import SwiftUI
import CoreData

class HistoriaViewModel : ObservableObject {
    
    @Environment(\.managedObjectContext) private var viewContext //Talvez isso saia daqui quando MVVM estiver integrado\
    
    @Published private(set) var historiaModel : [History] = HistoriaViewModel.fetch()
    
    private(set) var paginas : [Page] = [Page]()
    
    private(set) var paginaAtual : Page = Page()
    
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
        let newHistory = History(context: context)
        newHistory.id = UUID()
        newHistory.creationDate = Date()
        newHistory.title = "História \(historiaModel.count)"
        newHistory.historyProgress = .phaseOne
        newHistory.lastViewedPage = 1
        for i in 1...3 {
            let newPage = Page(context: context)
            newPage.id = Int16(i)
            newPage.size = Int16(sizes[i-1])
            for j in 1...newPage.size {
                let newCell = TextCell(context: context)
                newCell.content = "TextBox \(j)"
                newCell.isFinished = false
                newCell.id = j
                newCell.label = getDictValue(fase: newPage.id, cell: j, info: .descricao)
                newCell.tip = getDictValue(fase: newPage.id, cell: j, info: .dica)
                newCell.fromPage = newPage
                newPage.cells?.adding(newCell)
            }
            
            newPage.fromHistory = newHistory
            newHistory.pages?.adding(newPage)
        }
        saveContext(context: context)
        historiaModel.append(newHistory)
    }
    
    func getDictValue(fase: Int16, cell: Int16, info: Fases.Info) -> String {
        let key = String(fase) + String(cell)
        return Fases.descricaoDica[key]![info.rawValue]
    }
    
    func getCell(inPage page: Page, cell index: Int) -> TextCell {
        let celula = page.cells!.first(where: { cell in (cell as! TextCell).id == index + 1 }) as! TextCell
        return celula
    }
    
    func loadPages() {
        
    }
    
    func getPage(paginas: [Page], paginaAtual: Int) {
        self.paginaAtual = paginas.first(where: {page in page.id == paginaAtual})!
    }
    
    func changePage(next: Bool) {
        print("id antes da execução: \(paginaAtual.id)")
        if next && paginaAtual.id <= 2 {
            DispatchQueue.main.sync { [self] in
                objectWillChange.send()
                paginaAtual.fromHistory?.lastViewedPage = paginaAtual.id + 1
                paginaAtual = paginas[Int(paginaAtual.id)]
                
                print("id na main thread: \(paginaAtual.id)")
            }
            
            print("proxima pagina", paginaAtual.id)
            return
        }
        if !next && paginaAtual.id >= 2 {
            DispatchQueue.main.sync { [self] in
                objectWillChange.send()
                paginaAtual.fromHistory?.lastViewedPage = paginaAtual.id - 1
                paginaAtual = paginas[Int(paginaAtual.id) - 2]
                print("id na main thread: \(paginaAtual.id)")
            }
            print("pagina anterior", paginaAtual.id)
            
            return
        }
        print("sem mudança", paginaAtual.id)
    }
    
    func fetchPages(fromHistoryWithId predicate: UUID) {
        
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "Page")
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \Page.id, ascending: true)]
        fetchRequest.predicate = NSPredicate(format: "fromHistory.id == %@", predicate as CVarArg)
        do {
            let coreDataItems = try PersistenceController.shared.container.viewContext.fetch(fetchRequest) as? [Page]
            if let coreDataItems = coreDataItems {
                if coreDataItems.count != 0 { self.paginas = coreDataItems }
            }
        }
        catch {
            print("Error: Couldn't load [Item] from Core Data Store")
        }
//        return [Page]()
        
        //        let fetchRequest = FetchRequest<Page>(
        //            sortDescriptors: [NSSortDescriptor(keyPath: \Page.id, ascending: true)],
        //            predicate: NSPredicate(format: "fromHistory.id == %@", predicate as CVarArg),
        //            //predicate: NSPredicate(format: "%K == %@", #keyPath(fromHistory.id), predicate as CVarArg),
        //            animation: .default
        //        )
        
        //        return fetchRequest.wrappedValue.compactMap({$0})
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
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    func updateTitle(historia: History ) {
        
    }
    
    
    
    
    
    
    
    
}
