//
//  HistoriaView.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

struct HistoriaView : View {
    @Environment(\.managedObjectContext) private var viewContext
    @ObservedObject var viewModel : HistoriaViewModel
    
    var predicate: UUID
//    var paginas: [Page]
    
    private var currentPage : Int {
        Int(viewModel.paginas.first!.fromHistory!.lastViewedPage)
    }
    
    init(predicate: UUID, viewModel: HistoriaViewModel) {
        self.predicate = predicate
        
        self.viewModel = viewModel
        
//        self.paginas = viewModel.fetchPages(fromHistoryWithId: predicate)
//        self.viewModel.loadPages()
        self.viewModel.fetchPages(fromHistoryWithId: predicate)
        self.viewModel.getPage(paginas: viewModel.paginas, paginaAtual: currentPage)
    }
    
    //    private var fases: [Fase_] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]
    
    var body: some View {
        VStack {
            ScrollView {
                VStack {
                    ForEach(viewModel.paginaAtual.cells!.sortedArray(using: [NSSortDescriptor(key: "id", ascending: true)]) as! [TextCell], id: \.self) { cell in
//                        CellView(pagina: viewModel.paginaAtual, index: index, viewModel: viewModel)
                        CellView(pagina: viewModel.paginaAtual, cell: cell, viewModel: viewModel)
                    }
                }
//                .padding(20)
            }
            HStack {
                Button("Anterior") {
                    DispatchQueue.global(qos: .userInteractive).async {
                        viewModel.changePage(next: false)
                    }
                }
                Spacer()
                Button("Próxima") {
                    DispatchQueue.global(qos: .userInitiated).async {
                        viewModel.changePage(next: true)
                    }
                }
            }
        }
        .padding(20)
        .navigationTitle("\(viewModel.paginas[0].fromHistory!.title!), Fase \(viewModel.paginaAtual.id) ")
        .onDisappear {
            viewModel.saveContext(context: viewContext)
        }
    }
}

struct CellView: View {
    private var pagina : Page
//    private var index : Int
    private var viewModel : HistoriaViewModel
    
    @State private var cell : TextCell
    
    // https://stackoverflow.com/questions/56691630/swiftui-state-var-initialization-issue
    init(pagina: Page, cell: TextCell, viewModel: HistoriaViewModel) {
        self.pagina = pagina
//        self.index = index
        self.viewModel = viewModel
//        _cell = State(initialValue: viewModel.getCell(inPage: pagina, cell: index))
        _cell = State(initialValue: cell)
    }
    
    //    @ViewBuilder
    var body : some View {
        VStack {
            HStack {
                Text(cell.label!)
                Spacer()
                Button(action: { print("Dica \(cell.id)" )}) {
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
// https://stackoverflow.com/questions/57021722/swiftui-optional-textfield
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
