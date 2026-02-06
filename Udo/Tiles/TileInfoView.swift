//
//  TileInfoView.swift
//  Udo
//
//  Created by KB on 10/3/25.
//

/*
 
 This will be an information view that allows a player to see what is on a tile
 https://www.swiftyplace.com/blog/swiftui-popovers-and-popups
 */

import SwiftUI

struct TileInfoView: View {
    let tile: Tile
    @State private var disableButton = false
    
    var body: some View {
        
        VStack{
            
            HStack(spacing: 50){
                Text("Current Projects")
                    .bold()
                    .font(.title2)
                   //If tile occupied is true then pull a seasons card, toggle the info view && show this button
                
                //https://sarunw.com/posts/swiftui-button-disable/
                Button{
                    if tile.projects.count == 3{
                        disableButton.toggle()
                    }else{
                        tile.addProject(project: Project.sampleP)
                    }
                } label:{
                    Image(systemName: "plus.app")
                        .resizable()
                        .frame(width: 25,height: 25)
                }
                .disabled(disableButton)
                
                
            }
            .padding(.top,20)
            ScrollView{
                ForEach(tile.projects, id: \.self){ anElm in
                    //Need to figure out the spacing situation here. Maybe it is in Tile View and not here
                    ProjectCompactView(elm: anElm)
                    
                }
                
            }
        }
        }
    
}

#Preview {
    TileInfoView(tile: Tile.sample)
}
