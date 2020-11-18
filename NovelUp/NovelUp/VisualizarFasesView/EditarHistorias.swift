//
//  EditarHistorias.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 10/11/20.
//

import SwiftUI

struct EditarHistorias: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @ObservedObject var historia : History
    @ObservedObject var viewModel : HistoriaViewModel = HistoriaViewModel()
    
    
    let generos = ["Ação", "Aventura", "Comédia", "Drama", "Fantasia", "Ficção", "Ficção Científica", "Mistério", "Poesia", "Policial", "Romance", "Suspense", "Terror", "Tragédia"]
    
    @State private var generosIndex = 0
    @State private var adicionarImagem:Bool = false
    @State private var inputImage: UIImage?
    @State private var image: Image?
    @State private var imagem: Data = .init(count: 0)
    @State var editando:Bool
    
    @State private var titulo : String = ""
    @State private var sinopse : String = ""
    @State private var tags : [String] = [""]
    
    var body: some View {
        
        ZStack {
            
            VStack {
                //Spacer()
                VStack(alignment: .center) {
                    
                    VStack {
                        
                        if image != nil{
                            image?
                                .resizable()
                                .scaledToFit()
                                .frame(width: 175, height: 175, alignment: .center)
                                .padding(8)
                        } else {
                            Image(uiImage: UIImage(data: historia.image!)!)
                                .resizable()
                                .frame(width: 175, height: 175, alignment: .center)
                                .padding(8)
                        }
                        Button(action: {
                            adicionarImagem.toggle()
                        },
                        label: {
                            Image(systemName: "plus.circle")
                            Text("Alterar Imagem")
                        })
                    }
                }
                
                VStack(alignment: .leading){
                    
                    Text("Título")
                        .multilineTextAlignment(.center)
                        .padding(.bottom,5)
                    
                    TextField(historia.title!, text: $titulo)
                        .padding(.leading, 8)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Text("Sinopse")
                    TextEditor(text: $sinopse)
                        .frame(height: 60.0)
                        .multilineTextAlignment(.leading)
                        .padding(.bottom, 6)
                        .padding(.leading, 8)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Text("Gênero")
                        .padding(.bottom, 8)
                    Picker(selection: $generosIndex, label: Text("Gênero")) {
                        ForEach(0 ..< generos.count) {
                            Text(self.generos[$0])
                        }
                    }
                    .frame(width: 100, height: 100)
                    .padding(.leading, 8)
                    .padding(.bottom, 6)
                    
                    Text("Tags")
                        .padding(.bottom, 8)
                    TextField("Tags", text: $tags[tags.endIndex - 1])
                        .padding(.leading, 8)
                        .multilineTextAlignment(.leading)
                        .padding(.bottom, 6)
                    
                }.padding(20)
                
                HStack{
                    if !editando{
                        ZStack{
                            RoundedRectangle(cornerRadius: 5.0)
                                .frame(width: 75.0, height: 35.0)
                                .foregroundColor(Color("Background"))
                            Button("Anterior"){
                                //Voltar para a fase anterior, seja lá como.
                            }
                            .foregroundColor(.white)
                        }
                        .padding(.leading, 25.0)
                        
                        Spacer()
                    }
                    
                    
                    
                    ZStack{
                        RoundedRectangle(cornerRadius: 5.0)
                            .frame(width: 135.0, height: 35.0)
                            .foregroundColor(Color("Background"))
                        Button("Finalizar história"){
                            viewModel.updateTitle(historia: historia, title: titulo)
                            viewModel.updateSinopse(historia: historia, sinopse: sinopse)
                            viewModel.updateGenre(historia: historia, genero: generos[generosIndex])
                            viewModel.saveContext(context: viewContext)
                        }
                        .foregroundColor(.white)
                    }
                    .padding(.trailing, 25.0)
                }
                
                .sheet(isPresented: $adicionarImagem, onDismiss: loadImage) {
                    ImagePicker(image: self.$inputImage)
                }
            }
        }
    }
    
    func loadImage() {
        guard let inputImage = inputImage else { return }
        viewModel.updateImage(historia: historia, imagem: inputImage)
        image = Image(uiImage: inputImage)
    }
    
}

/*
 struct EditarHistorias_Previews: PreviewProvider {
 static var previews: some View {
 EditarHistorias(historia: History,editando: true)
 }
 }
 */
