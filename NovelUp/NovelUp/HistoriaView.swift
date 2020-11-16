//
//  HistoriaView.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

struct HistoriaView : View {
    @Environment(\.managedObjectContext) private var viewContext
    
    //    @FetchRequest(
    //        sortDescriptors: [NSSortDescriptor(keyPath: \Page.id, ascending: true)],
    //        predicate: NSPredicate(format: "fromHistory = %@", parentHistoryId),
    //        animation: .default
    //    )
    
    
    @State private var a = "a"
    
    var predicate: UUID
    var fetchRequest: FetchRequest<Page>
    
    var paginas: [Page] {
        return fetchRequest.wrappedValue.compactMap({$0})
    }
    
    private var currentPage : Int {
        Int(paginas.first!.fromHistory!.lastViewedPage)
    }
    
    private var paginaAtual : Page {
        viewModel.getPage(paginas: paginas, paginaAtual: currentPage)
    }
    
    init(predicate: UUID, viewModel: HistoriaViewModel) {
        self.predicate = predicate
        self.fetchRequest = FetchRequest<Page>(
            sortDescriptors: [NSSortDescriptor(keyPath: \Page.id, ascending: true)],
            predicate: NSPredicate(format: "fromHistory.id == %@", predicate as CVarArg),
            //predicate: NSPredicate(format: "%K == %@", #keyPath(fromHistory.id), predicate as CVarArg),
            animation: .default
        )
        self.viewModel = viewModel
    }
    
    @ObservedObject var viewModel : HistoriaViewModel
    
    //    paginas[0].fromHistory!.lastViewedPage
    
    //    private var fases: [Fase_] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]
    
    var body: some View {
        ScrollView {
            VStack {
                ForEach(0..<sizes[Int(currentPage-1)], id: \.self) { index in
                    CellView(pagina: paginaAtual, index: index, viewModel: viewModel)
                }
                HStack {
                    Button(action: {print("ant")}, label: {
                        Text("Ant")
                    })
                    Spacer()
                    Button(action: {print("prox")}, label: {
                        Text("Prox")
                    })
                }
            }
            .padding(20)
        }
        .navigationTitle("\(paginas[0].fromHistory!.title!), Fase \(currentPage + 1) ")
        .onDisappear {
            viewModel.saveContext(context: viewContext)
        }
    }
    
}

struct CellView: View {
    private var pagina : Page
    private var index : Int
    private var viewModel : HistoriaViewModel
    
    @State private var cell : TextCell
    
    init(pagina: Page, index: Int, viewModel: HistoriaViewModel) {
        self.pagina = pagina
        self.index = index
        self.viewModel = viewModel
        _cell = State(initialValue: viewModel.getCell(inPage: pagina, cell: index))
    }
    
    //    @ViewBuilder
    var body : some View {
        VStack {
            HStack {
                Text(cell.label!)
                Spacer()
                Button(action: { print("Dica \(index)" )}) {
                    Image(systemName: "questionmark.circle")
                }
            }
            
            ZStack {
                RoundedRectangle(cornerRadius: 25.0).stroke(Color.black, lineWidth: 1.0)
                TextEditor(text: $cell.content ?? "default value")
            }
            HStack {
                Spacer()
                Toggle("Finalizado", isOn: $cell.isFinished)
            }
        }.padding(.bottom, 30)
        
    }
    
    // MARK: - Drawing Constants
}

func ??<T>(lhs: Binding<Optional<T>>, rhs: T) -> Binding<T> {
    Binding(
        get: { lhs.wrappedValue ?? rhs },
        set: { lhs.wrappedValue = $0 }
    )
}

struct Fase_: Identifiable {
    var id: Int
    var etapas:Int
    var etapasCompletas: Int
    // Colocar a fase do banco de dados salva aqui
}
//
//struct HistoriaView_Previews: PreviewProvider {
//    static var previews: some View {
//        HistoriaView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
//    }
//}
