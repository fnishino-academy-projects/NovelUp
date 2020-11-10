//
//  VisualizacaoHistorias.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 29/10/20.
//

import SwiftUI

struct VisualizacaoHistoria : View {
    
    @State var historia : [Any] = [] //Colocar o tipo para o referente a histórias posteriormente
    @State var editarHistoria:Bool = false
    @State var compartilharHistoria:Bool = false
    
    private var fases: [Fase] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]
    
    var body: some View {
        
        ZStack{
            VStack{
                Spacer()
                VStack(alignment: .center){
                    Text("Título da História - Teste")
                        .font(.title2)
                        .fontWeight(.regular)
                        .multilineTextAlignment(.center)
                    Image("Teste")
                        .resizable()
                        .frame(width: 100, height: 175, alignment: .center)
                        .padding(8)
                }
                
                VStack(alignment: .leading){
                    Text("Sinopse")
                    
                    Text("Aqui haverá um texto relativamente grande e tals e coisas mais apenas testando por momento para ver como ficará.")
                        .frame(height: 80.0)
                        .multilineTextAlignment(.leading)
                        .padding(.leading, 8)
                        .padding(.bottom, 6)
                    
                    
                    Text("Gênero").padding(.bottom, 8)
                    Text("Aqui haverá um texto relativamente pequeno.")
                        .multilineTextAlignment(.leading)
                        .padding(.leading, 8)
                        .padding(.bottom, 6)
                    
                    Text("Tags").padding(.bottom, 8)
                    Text("Aqui haverá um texto relativamente pequeno.")
                        .multilineTextAlignment(.leading)
                        .lineLimit(1)
                        .padding(.leading, 8)
                        .padding(.bottom, 6)
                    
                }.padding(20)
                
                List{
                    ForEach(fases){ fase in
                        NavigationLink(destination: Text("Fase \(fase.id)")){
                            HStack{
                                Text("Fase \(fase.id)")
                                Spacer()
                                Text("\(fase.etapas) / \(fase.etapasCompletas)")
                                
                            }
                        }
                    }
                }
                
                
            }
            
            .navigationBarItems(trailing:
                                    HStack{
                                        Button(action: {
                                            compartilharHistoria.toggle()
                                            //TODO: Colocar a fase três da *história* aqui
                                            historia.removeAll()
                                            historia.append("Historia 1 - Teste")
                                            historia.append(UIImage(named: "Teste")!)
                                            NovelUp.compartilharHistoria(historia)
                                            
                                        }, label: {
                                            Image(systemName: "square.and.arrow.up")
                                                .renderingMode(.template)
                                                .foregroundColor(.gray)
                                        })
                                        .padding(12)
                                        
                                        Button(action: {
                                            editarHistoria.toggle()
                                        }, label: {
                                            Image(systemName: "square.and.pencil")
                                                .renderingMode(.template)
                                                .foregroundColor(.gray)
                                        })
                                        
                                        .padding(12)
                                    }
            )
          
            if editarHistoria{
                EditarHistorias()
                /*PopUp(mostrar: $editarHistoria, Titulo: "Ops :(", Mensagem: "Ainda estamos trabalhando nessa função.")
                    .edgesIgnoringSafeArea(.all)*/
            }
            
        }
    }
    func getDocumentsDirectory() -> URL {
        // find all possible documents directories for this user
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)

        // just send back the first one, which ought to be the only one
        return paths[0]
    }
}

struct Fase: Identifiable {
    var id: Int
    var etapas:Int
    var etapasCompletas: Int
    // Colocar a fase do banco de dados salva aqui
}

struct VisualizacaoHistoria_Previews: PreviewProvider {
    static var previews: some View {
        VisualizacaoHistoria().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
