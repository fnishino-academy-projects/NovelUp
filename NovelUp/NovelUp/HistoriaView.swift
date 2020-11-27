//
//  HistoriaView.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 27/10/20.
//

import SwiftUI

struct HistoriaView : View {
    enum Section : Int {
        case description = 0
        case write
        case read
        
        init(index: Int16) {
            switch index {
            case 0:
                self = .description
            case 1:
                self = .write
            default:
                self = .read
            }
        }
        
        mutating func changeSection(prev: Bool, fase: Int, showDescription: Bool) -> Bool {
            if (self.rawValue == 0 && prev && fase == 1) || (self.rawValue == 2 && !prev && fase == 3) {
                return false
            }
            var didChangePage = false
            
            let oldSection = self.rawValue
            let newSection = abs((self.rawValue + powInt(num: -1, power: prev.numericValue)) %% 3)
            
            didChangePage = (newSection == 0 && oldSection == 2) || (newSection == 2 && oldSection == 0)
            
            let visibilityControl : Bool = SettingsBundle.getOrSetValue(forKey: fase + (didChangePage ? 1 : 0)) ?? true
            if !visibilityControl {
                didChangePage = (newSection == 0 && oldSection == 1) ? true : didChangePage
            }
            
            if oldSection == 0 && visibilityControl != showDescription {
                UserDefaults.getOrSetValue(value: showDescription, forKey: fase)
            }
            
            if fase == 1 && oldSection == 1 && newSection == 0 && !visibilityControl {
                return false
            }
            
            switch newSection {
            case 0:
                self = visibilityControl ? .description : (oldSection == 1 ? .read : .write)
            case 1:
                self = .write
            case 2:
                self = .read
            default:
                print("abacaxi")
            }
            return didChangePage
        }
    }
    // TODO: Carregar os valores do dicionário assincronamente, atualmente trava a UI.
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.managedObjectContext) private var viewContext
    @State var section : Section
    @State var fimHistoria : Bool = false
    @State var toggleExplicacao : Bool = false
    @State var mostrarDica = false
    @State var tituloDica:String = "Ops :("
    @State var mensagemDica: String = "Ainda estamos trabalhando nessa função."
    var viewModel : HistoriaViewModel
    var historia : History
    
    init(viewModel: HistoriaViewModel, historia: History) {
        self.viewModel = viewModel
        self.historia = historia
        _section = State(initialValue:Section(index: 1))
    }
    
    //    private var fases: [Fase_] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]
    
    var body: some View {
        NavigationView {
            if !fimHistoria {
                VStack {
                    switch section {
                    case .description:
                        Text(Fases.explicacaoFase[Int(historia.lastViewedPage) - 1])
                            .multilineTextAlignment(.leading)
                            .padding(.top, 20)
                        Spacer()
                        Toggle("Não mostrar novamente", isOn: $toggleExplicacao)
                    case .write:
                        ScrollView {
                            VStack {
                                ForEach((historia.pages?.filter({($0 as! Page).id == historia.lastViewedPage}).first as! Page).cells!.sortedArray(using: [NSSortDescriptor(key: "id", ascending: true)]) as! [TextCell], id: \.self) { cell in
                                    CellView(cell: cell, {
                                        //print("Oi")
                                        tituloDica = cell.label!
                                        mensagemDica = cell.tip!
                                        mostrarDica.toggle()
                                    })
                                    .padding(.leading,1)
                                    .padding(.trailing,2)
                                }
                            }
                        }
                    case .read:
                        ScrollView {
                            VStack {
                                ForEach((historia.pages?.filter({($0 as! Page).id == historia.lastViewedPage}).first as! Page).cells!.sortedArray(using: [NSSortDescriptor(key: "id", ascending: true)]) as! [TextCell], id: \.self) { cell in
                                    Text(cell.content!)
                                }
                            }
                        }
                    }
                    HStack {
                        Button("Anterior") {
                            viewModel.saveContext(context: viewContext)
                            if section.changeSection(prev: true, fase: Int(historia.lastViewedPage), showDescription: !toggleExplicacao) {
                                DispatchQueue.global(qos: .userInteractive).async {
                                    historia.lastViewedPage = Int16(viewModel.changePage(paginaAtual: historia.lastViewedPage, next: false))
                                }
                            }
                            toggleExplicacao = false
                        }.frame(width: 85.0, height:40.0).greenify()
                        Spacer()
                        Button((historia.lastViewedPage == 3 && section == .read ? "Finalizar" : "Próxima")) {
                            viewModel.saveContext(context: viewContext)
                            fimHistoria = historia.lastViewedPage == 3 && section == .read
                            if section.changeSection(prev: false, fase: Int(historia.lastViewedPage), showDescription: !toggleExplicacao) {
                                DispatchQueue.global(qos: .userInitiated).async {
                                    historia.lastViewedPage = Int16(viewModel.changePage(paginaAtual: historia.lastViewedPage, next: true))
                                }
                            }
                            toggleExplicacao = false
                            
                        }.frame(width: 85.0, height: 40.0).greenify()
                        
                        
                    }
                    //                .edgesIgnoringSafeArea(.all)
                }
                
                .frame(maxWidth: UIScreen.main.bounds.size.width, maxHeight: UIScreen.main.bounds.size.height)
                .navigationTitle("Fase \(historia.lastViewedPage)")
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarItems(trailing: Button("Sair"){
                                        viewModel.saveContext(context: viewContext)
                                        presentationMode.wrappedValue.dismiss() })
                .padding(20)
            } else {
                EditarHistorias(historia: historia, editando: false, function: { fimHistoria = false })
                    .navigationTitle("\(historia.title!)")
                    .navigationBarTitleDisplayMode(.inline)
                    .navigationBarItems(trailing: Button("Salvar"){
                                            viewModel.saveContext(context: viewContext)
                                            presentationMode.wrappedValue.dismiss() })
            }
        }
        .alert(isPresented: $mostrarDica) {
            //PopUp(mostrar: $mostrarDica, Titulo: tituloDica, Mensagem: mensagemDica)
            //                .edgesIgnoringSafeArea(.all)
            Alert(title: Text(tituloDica), message: Text(mensagemDica).font(.title), dismissButton: .default(Text("Fechar")))
        }
    }
}

struct CellView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var cell : TextCell
    private var mostrarDica: () -> Void
    // https://stackoverflow.com/questions/56691630/swiftui-state-var-initialization-issue
    init(cell: TextCell, _ dica: @escaping () -> Void) {
        _cell = State(initialValue: cell)
        mostrarDica = dica
    }
    
    var body : some View {
        VStack {
            HStack {
                Text(cell.label!)
                Spacer()
                Button(action: mostrarDica) {
                    Image(systemName: "questionmark.circle")
                        .renderingMode(.template)
                        .foregroundColor(.black)
                }
            }
            
            ZStack {
                RoundedRectangle(cornerRadius: 1.0).stroke(Color.black.opacity(0.2), lineWidth: 1.0)
                TextEditor(text: $cell.content ?? "default value")
                    .frame(height: 50)
                    .multilineTextAlignment(.leading)
            }
            
            HStack {
                Spacer()
                Toggle("Finalizado", isOn: $cell.isFinished).onChange(of: cell.isFinished, perform: {_ in
                    print("salvou no toggle")
                    try? viewContext.save()
                })
            }
            
        }.padding(.bottom)
        
        //        if mostrarDica{
        //            PopUp(mostrar: $mostrarDica, Titulo: "Ops :(", Mensagem: "Ainda estamos trabalhando nessa função.")
        //                .edgesIgnoringSafeArea(.all)
        //        }
        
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
