//
//  TileView.swift
//  Udo
//
//  Created by KB on 7/23/25.
//

import SwiftUI

//Tile action/behavior stuff
// Maybe each tile has like a note card for the description of what each player described
//How to make certain colors change? like water = blue
//Do certain tiles have space for 3 cards to affect them?


struct TileView: View {
#warning("Need to change from parameter to new Tile")
    let tile: Tile = Tile()
    // @State var currentTileProjects = tile.projects.count
    var newProject: Bool = false
    @State private var showInfoSheet: Bool = false
    
    var body: some View {
        
        
        
        ZStack{
            Button{
                //If player is just selecting the tile, show tile information && they are within crosshair tiles or on their own map
                showInfoSheet.toggle()
                
                //else if player has moved onto tile show the Seasons Card -> MenuView() after prompt is selected
                //()
            }label: {
               
                ZStack{
                    
                    Rectangle()
                        .fill()
                        .foregroundStyle(Color.yellow)
                        .overlay {
                            Rectangle()
                                .stroke(Color.brown, lineWidth: 2)
                        }
                        .frame(width: 50, height: 50)
                    
                    VStack{
                        //Will need other pieces here for like images of resources
                        
                        
                        Spacer()
                        
                        ProjectCircleView(tile: tile)
                            .padding(.horizontal,10)
                            .padding(5)
                        
                        
                        
                        
                    }
                    
                }
                .frame(width: 50, height: 50)
                
            }
            //https://www.kodeco.com/books/swiftui-cookbook/v1.0/chapters/5-create-a-popover-in-swiftui -> To get the actual popover visual
            .popover(isPresented: $showInfoSheet,
                     attachmentAnchor: .point(.center),
                     content: {
                VStack{
                    TileInfoView(tile: tile)
                        .frame(width: 300, height: 400)
                        .presentationCompactAdaptation(.popover)
                }
            })
            
            
            //for tile.count?
            
            
        }
        
    }
}


#Preview {
    TileView()
}
