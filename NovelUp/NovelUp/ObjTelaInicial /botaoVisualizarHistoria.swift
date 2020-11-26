//
//  botaoVisualizarHistoria.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 05/11/20.
//

import SwiftUI

//MARK:#Passar um History para fazer um init com os dados da história#


struct botaoVisualizarHistoria: View {
    var image:Image
    let titulo:String
    let temFoto:Bool
    let numeroPalavras = "??" //Adicionar um atributo a History informado a quantidade de palavras, sendo inicializado como um opcional
    let progresso = ["Fase1":7.0, "Fase2":9.0, "Fase3": 4.0]
    let dataCriacao: String //mudou aqui
    let progress:String = "Blá"
    let id: UUID = UUID()
    
    init(_ hist: History) {
        titulo = hist.title ?? "Sem título"
        dataCriacao = hist.creationDate!.formatoData() // MUDOU
        //progresso = hist.historyProgress  Verificar pq Progress é do tipo String
        temFoto = true //Adicionar um atributo a History informando se tem ou não foto. default: false.
        image = Image.init(data: hist.image, placeholder: "NVerde")
    }
    
    var body: some View {
        HStack{
            Group{
                if temFoto{
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 45, height: 50, alignment: .center)
                        .foregroundColor(.black)
                        .padding(.horizontal,10)
                        .padding(.vertical,20)
                        .border(Color("BorderPhoto"), width: 1)
                }else{
                    Text("1") //Formatar a String do título para informar o número correto.
                        .font(.title)
                        .fontWeight(.bold)
                        .frame(width: 45, height: 50, alignment: .center)
                        .foregroundColor(.black)
                        .padding(.horizontal,10)
                        .padding(.vertical,20)
                        .border(Color("BorderPhoto"), width: 1)
                }
            }
            .background(Color("BackgroundPhoto"))
            .padding(.leading, 5)
            //Acaba o grupo
            
            VStack(alignment: .leading){
                Text(titulo)
                    .font(.system(size: 20, weight: .bold, design: .default))
                    .foregroundColor(Color("TextColor"))
                    .padding(.bottom, 0.05)
                    .padding(.leading, 15)
                //acaba o título
                Text(LocalizedStringKey("Nº Palavras: ")/*+String(numeroPalavras)*/)
                    .font(.system(size: 12, design: .default))
                    .foregroundColor(Color("TextColor"))
                    .padding(.bottom, 0.05)
                    .padding(.leading, 15)
                //acabar o n de palavrar
                Text(NSLocalizedString("Data de criação: ", comment: "") + dataCriacao)
                    .font(.system(size: 12, design: .default))
                    .foregroundColor(Color("TextColor"))
                    .padding(.bottom, 4)
                    .padding(.leading, 15)
                //acaba a data de criação
                HStack{
                    ProgressView(value: progresso["Fase1"], total: 7.0)
                        .padding(.leading)
                        .accentColor(Color("Background"))
                    ProgressView(value: progresso["Fase2"], total: 9.0)
                        .accentColor(Color("Background"))
                    ProgressView(value: progresso["Fase3"], total: 13.0)
                        .padding(.trailing)
                        .accentColor(Color("Background"))
                } //Hstack de fase
            }//Vstack das infos
        }// acaba a Hstack e seus modifiers em baixo
        .padding(5)
        .frame(width: 345)
        .background(Color("BackgroundView"))
        .border(Color("BorderButton"), width: 1)
    } // acaba o body
}


/*
 struct botaoVisualizarHistoria_Previews: PreviewProvider {
 static var previews: some View {
 botaoVisualizarHistoria(titulo: "Minha história", temFoto: true)
 }
 }
 */
