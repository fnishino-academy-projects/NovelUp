//
//  botaoVisualizarHistoria.swift
//  NovelUp
//
//  Created by Gustavo Rigor on 05/11/20.
//

import SwiftUI

struct botaoVisualizarHistoria: View {
    let image:UIImage = UIImage(named: "Teste")!
    let titulo:String
    let temFoto:Bool
    let numeroPalavras:Int = 33
    let progresso = ["Fase1":7.0, "Fase2":9.0, "Fase3": 4.0]
    let dataCriacao: Date = Date()
    let progress:String = "Blá"
    let id: UUID = UUID()
    var body: some View {
        HStack{
            Group{
                if temFoto{
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 45, height: 50, alignment: .center)
                        .foregroundColor(.black)
                        .padding(.horizontal,10)
                        .padding(.vertical,20)
                        .border(Color.gray, width: 1)
                }else{
                    Text("1")
                        .font(.title)
                        .fontWeight(.bold)
                        .frame(width: 45, height: 50, alignment: .center)
                        .foregroundColor(.black)
                        .padding(.horizontal,10)
                        .padding(.vertical,20)
                        .border(Color.gray, width: 1)
                }
                
                
            }
            .background(Color(red: 0.765, green: 0.812, blue: 0.851))
            .padding(.leading, 5)
            VStack(alignment: .leading){
                Text(titulo)
                    .font(.system(size: 20, weight: .bold, design: .default))
                    .foregroundColor(.black)
                    .padding(.bottom, 0.05)
                    .padding(.leading, 15)
                Text("Nº Palavras: "+String(numeroPalavras))
                    .font(.system(size: 12, design: .default))
                    .foregroundColor(.black)
                    .padding(.bottom, 0.05)
                    .padding(.leading, 15)
                Text("Data de criação \(dataCriacao, formatter: itemFormatter)")
                    .font(.system(size: 12, design: .default))
                    .foregroundColor(.black)
                    .padding(.bottom, 4)
                    .padding(.leading, 15)
                HStack{
                    ProgressView(value: progresso["Fase1"], total: 7.0)
                        .padding(.leading)
                        .accentColor(Color("Background"))
                    ProgressView(value: progresso["Fase2"], total: 9.0)
                        .accentColor(Color("Background"))
                    ProgressView(value: progresso["Fase3"], total: 13.0)
                        .padding(.trailing)
                        .accentColor(Color("Background"))
                }
            }
        }
        .padding(5)
        .frame(width: 345)
        .background(Color(red: 0.875, green: 0.902, blue: 0.929))
        .border(Color.gray, width: 1)
    }
}

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .none
    return formatter
}()

struct botaoVisualizarHistoria_Previews: PreviewProvider {
    static var previews: some View {
        botaoVisualizarHistoria(titulo: "Minha história", temFoto: true)
    }
}
