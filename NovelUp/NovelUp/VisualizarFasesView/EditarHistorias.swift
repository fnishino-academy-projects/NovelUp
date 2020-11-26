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
    
    let generos = ["",
                   NSLocalizedString("Ação", comment: ""),
                   NSLocalizedString("Aventura", comment: ""),
                   NSLocalizedString("Comédia", comment: ""),
                   NSLocalizedString("Drama", comment: ""),
                   NSLocalizedString("Fantasia", comment: ""),
                   NSLocalizedString("Ficção", comment: ""),
                   NSLocalizedString("Ficção Científica", comment: ""),
                   NSLocalizedString("Mistério", comment: ""),
                   NSLocalizedString("Poesia", comment: ""),
                   NSLocalizedString("Policial", comment: ""),
                   NSLocalizedString("Romance", comment: ""),
                   NSLocalizedString("Suspense", comment: ""),
                   NSLocalizedString("Terror", comment: ""),
                   NSLocalizedString("Tragédia", comment: "")]
    
    @State private var generosIndex = 0
    @State private var adicionarImagem:Bool = false
    @State private var inputImage: UIImage?
    @State private var image: Image?
    @State var editando:Bool
    @State private var titulo : String = ""
    @State private var sinopse : String = ""
    @State private var tags : String = ""
    
    var body: some View {
        NavigationView{
            VStack {
                
                VStack {
                    
                    if image != nil {
                        image?
                            .resizable()
                            .scaledToFit()
                            .frame(width: 175, height: 175, alignment: .center)
                            .padding(.bottom ,3)
                    } else {
                        Image.init(data: historia.image, placeholder: "NVerde")
                            .resizable()
                            .frame(width: 175, height: 175, alignment: .center)
                            .padding(.bottom ,3)
                    }
                    Button(action: {
                        adicionarImagem.toggle()
                    },
                    label: {
                        Image(systemName: "plus.circle")
                        Text(LocalizedStringKey("Alterar Imagem"))
                    })
                }//Vstack da imagem acaba aqui
                
                VStack(alignment: .leading){
                    //Título comça aqui
                    Text(LocalizedStringKey("Título:"))
                        .multilineTextAlignment(.center)
                        .padding(.bottom,5)
                    
                    TextField(historia.title ?? "Escreva um título", text: $titulo)
                        .frame(width: 400, height: 30)
                        .padding(.leading, 8)
                        .border(Color.gray)//Termina aqui o título
                    
                    //Começa aqui a sinopse
                    Text(LocalizedStringKey("Sinopse:"))
                    TextEditor(text: $sinopse)
                        .frame(height: 60.0)
                        .multilineTextAlignment(.leading)
                        .padding(.bottom, 5)
                        .padding(.leading, 8)
                        .border(Color.gray)
                    //Sinopse acaba aqui
                    Text(LocalizedStringKey("Gênero:"))//Genero começa aqui
                    
                    Picker(selection: $generosIndex, label: Text("Selecionar gênero")) {
                        ForEach(0 ..< generos.count) {
                            Text(self.generos[$0])
                        }
                    }
                    .frame(width: 400, height: 150, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                    //Picker termina aqui
                    //TagLocalizada começa aqui
                    Text(LocalizedStringKey("Tags:"))
                        .padding(.bottom, 5)
                    TextField("Tag1, Tag2, Tag3, ...", text: $tags)
                        .padding(.leading, 8)
                        .multilineTextAlignment(.leading)
                        .padding(.bottom, 5)
                        .border(Color.gray)
                    //Termina aqui a tag
                }// VStack das infos acaba aqui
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
                        Button(LocalizedStringKey("Salvar Alterações")){
                            historia.updateTitle(title: titulo)
                            historia.updateSinopse(sinopse: sinopse)
                            historia.updateGenre(genero: generos[generosIndex])
                            historia.updateTags(tags: tags)
                            historia.updateImage(imagem: inputImage)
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
                //Spacer()
            }
            
            //.navigationTitle("Editar História")
            .navigationBarItems(trailing:
                                    Button("Cancelar"){
                                        presentationMode.wrappedValue.dismiss()
                                    })
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .edgesIgnoringSafeArea(.all)
        
    }
    
    func loadImage() {
        guard let inputImage = inputImage else { return }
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
