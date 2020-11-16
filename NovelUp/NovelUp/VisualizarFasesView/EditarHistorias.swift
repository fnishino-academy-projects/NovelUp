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
        
        
    private let generos = ["Ação", "Romance", "Terror", "Suspense"]
    
    @State private var adicionarImagem:Bool = false
    @State private var inputImage: UIImage?
    @State private var image: Image?
    @State private var corRetangulo: Color = Color.secondary
    @State var editando:Bool
    
    @State private var titulo:String = ""
    @State private var sinopse:String = "Uma breve descrição da História"
    @State private var genero:String = ""
    @State private var tags:[String] = [""]
    
    var body: some View {
        
        ZStack{
            VStack{
                //Spacer()
                VStack(alignment: .center){
                    ZStack{
                        Rectangle()
                            .fill(corRetangulo)
                            .frame(width: 175, height: 175, alignment: .center)
                            .padding(8)
                        if image != nil{
                            image?
                                .resizable()
                                .scaledToFit()
                                .frame(width: 175, height: 175, alignment: .center)
                                .padding(8)
                        }else{
                            HStack{
                                Image(systemName: "plus.circle.fill")
                                Text("Adicionar imagem")
                                
                            }
                            .frame(width: 175, height: 175, alignment: .center)
                            .padding(8)
                            .foregroundColor(.white)
                        }
                        
                    }
                    .onTapGesture{
                        adicionarImagem = true
                        corRetangulo = Color.white
                    }
                    
                }
                
                VStack(alignment: .leading){
                    
                    Text("Título")
                        .multilineTextAlignment(.center)
                        .padding(.bottom,5)
                    
                    TextField("Pegar o OUaT", text: $titulo)
                        .padding(.leading, 8)
                    
                    Text("Sinopse")
                    TextEditor(text: $sinopse)
                        .frame(height: 80.0)
                        .multilineTextAlignment(.leading)
                        .padding(.bottom, 6)
                        .padding(.leading, 8)
                        .onTapGesture {
                            sinopse = ""
                        }
                    
                    
                    Text("Gênero")
                        padding(.bottom, 8)
                    
                    Picker(selection: <#T##Binding<_>#>, label: <#T##_#>, content: <#T##() -> _#>)
                    
                        .padding(.leading, 8)
                        .multilineTextAlignment(.leading)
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
                            //TODO: Adicionar o viewModel para poder salvar a história
                            //ViewModel.salvarhistória()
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
        image = Image(uiImage: inputImage)
    }

}


struct EditarHistorias_Previews: PreviewProvider {
    static var previews: some View {
        EditarHistorias(editando: true)
    }
}
