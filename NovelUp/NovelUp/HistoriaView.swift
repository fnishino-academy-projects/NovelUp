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

    private var historia : History
    
    //    private var fases: [Fase_] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]
    
    var body: some View {
        VStack {
            ScrollView {
                VStack {
                    ForEach((historia.pages?.filter({($0 as! Page).id == historia.lastViewedPage}).first as! Page).cells!.sortedArray(using: [NSSortDescriptor(key: "id", ascending: true)]) as! [TextCell], id: \.self) { cell in
                        CellView(cell: cell)
                    }
                }
            }
            HStack {
                Button("Anterior") {
                    DispatchQueue.global(qos: .userInteractive).async {
                        historia.lastViewedPage = Int16(viewModel.changePage(paginaAtual: historia.lastViewedPage, next: false))
                    }
                }
                Spacer()
                Button("Próxima") {
                    DispatchQueue.global(qos: .userInitiated).async {
                        historia.lastViewedPage = Int16(viewModel.changePage(paginaAtual: historia.lastViewedPage, next: true))
                    }
                }
            }
        }
        .padding(20)
        .navigationTitle("\(historia.title!), Fase \(historia.lastViewedPage) ")
        .onDisappear {
            viewModel.saveContext(context: viewContext)
        }
    }
}

struct CellView: View {
    @State private var cell : TextCell
    
    // https://stackoverflow.com/questions/56691630/swiftui-state-var-initialization-issue
    init(cell: TextCell) {
        _cell = State(initialValue: cell)
    }
    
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
