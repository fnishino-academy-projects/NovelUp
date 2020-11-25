//
//  VisualizacaoHistorias.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 29/10/20.
//

import SwiftUI
import CoreData

struct VisualizacaoHistoria : View {
    
    @State var editarTela = false
    var historia : History
    var viewModel : HistoriaViewModel
    
    var fases: [Fase] = [.init(id: 1, etapas: 7, etapasCompletas: 7), .init(id: 2, etapas: 9, etapasCompletas: 9), .init(id: 3, etapas: 13, etapasCompletas: 13)]

    var body: some View {
        
        ZStack{
            VStack{
                Spacer()
                VStack(alignment: .center){
                    Text(historia.title ?? "Sem título")

                        .font(.title2)
                        .fontWeight(.regular)
                        .multilineTextAlignment(.center)
                    Image.init(data: historia.image, placeholder: "Teste")
                        .resizable()
                        .frame(width: 100, height: 175, alignment: .center)
                        .padding(8)
                }
        
                VStack(alignment: .leading){
                    Text("Sinopse")
                    
                    Text(historia.synopsis ?? "A sinopse ainda não foi escrita")
                        .frame(height: 80.0)
                        .multilineTextAlignment(.leading)
                        .padding(.leading, 8)
                        .padding(.bottom, 6)
                    
                    Text("Gênero").padding(.bottom, 8)
                    Text(historia.genre ?? "Gênero ainda não definido")
                        .multilineTextAlignment(.leading)
                        .padding(.leading, 8)
                        .padding(.bottom, 6)
                    
                    Text("Tags").padding(.bottom, 8)
                    Text(historia.tags ?? "Nenhuma tag definida")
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
                NavigationLink(destination: HistoriaView(viewModel: viewModel, historia: historia)) {
                Text("Teste")
                }
            }
            .fullScreenCover(isPresented: $editarTela, content:{
                EditarHistorias(historia: historia, editando: true)
            })
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing:
                                    HStack{
                                        Button(action: {
                                            //TODO: Colocar a fase três da *história* aqui
                                            var compartilhaHistoria:[Any] = []
                                            compartilhaHistoria.removeAll()
                                            compartilhaHistoria.append(historia.title ?? "Sem título :(")
                                            compartilhaHistoria.append(UIImage(named: "Teste")!)
                                            NovelUp.compartilharHistoria(compartilhaHistoria)
                                            
                                        }, label: {
                                            Image(systemName: "square.and.arrow.up")
                                                .renderingMode(.template)
                                                .foregroundColor(.gray)
                                        })
                                        .padding(12)
                                        Button(action: {
                                            editarTela.toggle()
                                            
                                        }, label: {
                                            Image(systemName: "square.and.pencil")
                                                .renderingMode(.template)
                                                .foregroundColor(.gray)
                                        })
                                        

                                    })
            
        }
    }
}

struct Fase: Identifiable {
    var id: Int
    var etapas:Int
    var etapasCompletas: Int
    // Colocar a fase do banco de dados salva aqui
}

struct teste:View {
    @Environment(\.presentationMode) var presentationMode
    var body: some View{
        Text("Oi")
            .onTapGesture {
                presentationMode.wrappedValue.dismiss()
            }
    }
}
/*
struct VisualizacaoHistoria_Previews: PreviewProvider {
    static var previews: some View {
        VisualizacaoHistoria(historia: History).environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
*/
