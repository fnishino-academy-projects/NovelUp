//
//  EditarHistorias.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 10/11/20.
//

import SwiftUI

struct EditarHistorias: View {
    
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.managedObjectContext) private var viewContext
    
    
    var historia : History
    //var viewModel : HistoriaViewModel
    
    let generos = ["Tragédia", "Terror", "Suspense", "Romance", "Policial", "Poesia", "Mistério", "Ficção Científica", "Ficção", "Fantasia", "Drama", "Comédia", "Aventura", "Ação"]
    
    @State private var generosIndex = 0
    @State private var adicionarImagem:Bool = false
    @State private var inputImage: UIImage?
    @State private var image: Image?
    @State private var imagem: Data = .init(count: 0)
    @State var editando:Bool
    
    @State private var titulo : String = ""
    @State private var sinopse : String = ""
    @State private var tags : String = ""
    
    var body: some View {
        
        VStack {
            
            VStack {
                
                if image != nil{
                    image?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 175, height: 175, alignment: .center)
                        .padding(.bottom ,3)
                } else {
                    Image(uiImage: UIImage(data: historia.image!)!)
                        .resizable()
                        .frame(width: 175, height: 175, alignment: .center)
                        .padding(.bottom ,3)
                }
                Button(action: {
                    adicionarImagem.toggle()
                },
                label: {
                    Image(systemName: "plus.circle")
                    Text("Alterar Imagem")
                })
            }
            
            VStack(alignment: .leading){
                
                Text("Título")
                    .multilineTextAlignment(.center)
                    .padding(.bottom,5)
                
                TextField(historia.title!, text: $titulo)
                    .frame(width: 400, height: 30)
                    .padding(.leading, 8)
                    .border(Color.gray)
                Text("Sinopse")
                TextEditor(text: $sinopse)
                    .frame(height: 60.0)
                    .multilineTextAlignment(.leading)
                    .padding(.bottom, 5)
                    .padding(.leading, 8)
                    .border(Color.gray)
                
                Text("Gênero:")
                
                Picker(selection: $generosIndex, label: Text("Selecionar gênero")) {
                    ForEach(0 ..< generos.count) {
                        Text(self.generos[$0])
                    }
                }
                .frame(width: 400, height: 50, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                .pickerStyle(MenuPickerStyle())
                
                Text("Tags")
                    .padding(.bottom, 5)
                TextField("Tag1, Tag2, Tag3, ...", text: $tags)
                    .padding(.leading, 8)
                    .multilineTextAlignment(.leading)
                    .padding(.bottom, 5)
                    .border(Color.gray)
                
            }
                .padding(20)
            
            HStack{
                if !editando {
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
                } else{
                    Button("Salvar Alterações"){
                        /*
                        viewModel.updateTitle(historia: historia, title: titulo)
                        viewModel.updateSinopse(historia: historia, sinopse: sinopse)
                        viewModel.updateGenre(historia: historia, genero: generos[generosIndex])
                        viewModel.updateTags(historia: historia, tags: tags)
                        viewModel.saveContext(context: viewContext)
                        */
                        historia.title = titulo
                        try? viewContext.save()
                        self.presentationMode.wrappedValue.dismiss()
                    }
                    .frame(width: 200, height: 40)
                    .buttonStyle(PlainButtonStyle())
                    .foregroundColor(.white)
                    .background(Color("Background"))
                    .cornerRadius(5)
                }
            }
            
            .sheet(isPresented: $adicionarImagem, onDismiss: loadImage) {
                ImagePicker(image: self.$inputImage)
            }
            Spacer()
        }

        .navigationTitle("Editar História")
    }
    
    func loadImage() {
        guard let inputImage = inputImage else { return }
        //viewModel.updateImage(historia: historia, imagem: inputImage)
        image = Image(uiImage: inputImage)
    }
    
}

/*
struct EditarHistorias_Previews: PreviewProvider {
    static var previews: some View {
        let historia : History()
        historia.title = "Teste"
        historia.synopsis = "Teste Teste"
        
        EditarHistorias(historia: historia,editando: true)
    }
}
*/
