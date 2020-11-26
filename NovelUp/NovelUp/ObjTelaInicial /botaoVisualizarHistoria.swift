//
//  botaoVisualizarHistoria.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 05/11/20.
//

import SwiftUI

//MARK:#Passar um History para fazer um init com os dados da história#


struct botaoVisualizarHistoria: View {
    var image:Image = Image("teste")
    let titulo:String
    let temFoto:Bool
    //let numeroPalavras = "??" //Adicionar um atributo a History informado a quantidade de palavras, sendo inicializado como um opcional
    let progresso = ["Fase1":7.0, "Fase2":9.0, "Fase3": 4.0]
    let dataCriacao: String //mudou aqui
    let progress:String = "Blá"
    let numPalavras:Int
    let id: UUID = UUID()
    

    init(_ hist: History) {
        titulo = hist.title ?? "Sem título"
        dataCriacao = hist.creationDate!.formatoData() // MUDOU
        //progresso = hist.historyProgress  Verificar pq Progress é do tipo String
        temFoto = false //Adicionar um atributo a History informando se tem ou não foto. default: false.
        image = Image.init(data: hist.image, placeholder: "NVerde")
        numPalavras = botaoVisualizarHistoria.contarPalavras(hist)
    }
    
    var body: some View {
        HStack{
            
            image
                .resizable()
                .frame(width: 60, height: 60, alignment: .center)
                .foregroundColor(Color("TextColor"))
                .padding(5)
                .background(Color("BackgroundPhoto"))
                //.border(Color("BorderPhoto"), width: 1)
                
            VStack(alignment: .leading){
                Text(titulo)
                    .font(.system(size: 20, weight: .bold, design: .default))
                    .foregroundColor(Color("TextColor"))
                Text(LocalizedStringKey("Nº Palavras: ")/*+String(numeroPalavras)*/)
                    .font(.system(size: 12, design: .default))
                    .foregroundColor(Color("TextColor"))
                Text(NSLocalizedString("Data de criação: ", comment: "") + dataCriacao)
                    .font(.system(size: 12, design: .default))
                    .foregroundColor(Color("TextColor"))
                HStack{
                    ProgressView(value: progresso["Fase1"], total: 7.0)
                        .accentColor(Color("Background"))
                    ProgressView(value: progresso["Fase2"], total: 9.0)
                        .accentColor(Color("Background"))
                    ProgressView(value: progresso["Fase3"], total: 13.0)
                        .padding(.trailing)
                        .accentColor(Color("Background"))
                }
                
            }
            .padding(15)
        }
        .padding(15)
        .frame(width: 350, height: 100)
        .background(Color("BackgroundView"))
        //.border(Color("BorderButton"), width: 1)
    }
    
    static private func contarPalavras(_ historia:History)->Int{
        var temp = ""
        var qtd:Int = 0
        
        for n in 1...3{
            for cell in ((historia.pages?.filter({($0 as! Page).id == n}).first as! Page).cells!.sortedArray(using: [NSSortDescriptor(key: "id", ascending: true)]) as! [TextCell]) {
                temp = cell.content!
                qtd = qtd + temp.split(separator: " ").count
            }
        }
        
        return qtd
    }

}


/*
struct botaoVisualizarHistoria_Previews: PreviewProvider {
    
    static var previews: some View {
        botaoVisualizarHistoria(titulo: "Oi", temFoto: true, dataCriacao: Date())
        
    }
}
*/

