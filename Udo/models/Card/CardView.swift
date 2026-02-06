//
//  CardView.swift
//  Udo
//
//  Created by KB on 7/23/25.
//


/*
 Need to add season to view? or maybe play around with some kind of border?
 */

import SwiftUI




struct CardView: View {
    let card: Card
    @State var showFirstPActionMenu = false
    @State var showSecondPActionMenu = false
    var body: some View {
        
        ZStack{
            RoundedRectangle(cornerRadius: 10)
                .fill(.white)
                .stroke(.gray)
                .shadow(radius: 5)
           
                
            //Make the borders of the colors different based on seasons
                .foregroundStyle(Color.gray)
            VStack{
                HStack(){
                    Text("\(card.suit.simpleDescription())")
                    Image(systemName: "\(card.suit.simpleImage())")
                }
                .padding(.trailing, 200)
            
                VStack{
                //Make into buttons with MenuView?
                    Button {
                        showFirstPActionMenu = true
                    }label: {
                        Text(card.prompt.promptA)
                            .font(.title)
                            .foregroundStyle(.black)
                            
                    }.sheet(isPresented: $showFirstPActionMenu) {
                        //this would be something the happens on dismiss of the menuview
                        //MAybe using the confirmation of data similar to the coffee app to push any new project thing through
                    } content: {
                        MenuView()
                    }
                   
                    Text("OR")
                        .font(.largeTitle)
                        .bold()
                    
                    Button {
                        showSecondPActionMenu = true
                    }label: {
                        Text(card.prompt.promptB)
                            .font(.title)
                            .foregroundStyle(.black)
                            
                    }
                    .sheet(isPresented: $showSecondPActionMenu) {
                        //this would be something the happens on dismiss of the menuview
                        //MAybe using the confirmation of data similar to the coffee app to push any new project thing through
                    } content: {
                        //MenuView needs to take in specific card paramenters that are linked to the prompts at hand. Maybe another switch case
                        MenuView()
                    }
                    
                    
                }
                .padding(20)
                .multilineTextAlignment(.center)
                
                HStack{
                    Text("\(card.suit.simpleDescription())")
                    Image(systemName: "\(card.suit.simpleImage())")
                }
                .padding(.leading, 200)
            }
        }
        .frame(width: 300, height: 450)
        .padding(10)
    }
}



#Preview {
    CardView(card: .example)
}
