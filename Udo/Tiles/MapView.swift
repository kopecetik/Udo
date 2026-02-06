//
//  MapView.swift
//  Udo
//
//  Created by KB on 7/30/25.
//

import SwiftUI

struct MapView: View {
    
    @State private var showCard: Bool = false
    let data = Array(1...25)
    //https://rohit-13.medium.com/exploring-the-swiftuis-grid-view-lazyvgrid-griditem-and-grid-gridrow-888fca958b0f
    
    var columns: [GridItem] = [
        GridItem(.fixed(50), spacing: 3),
        GridItem(.fixed(50), spacing: 3),
        GridItem(.fixed(50), spacing: 3),
        GridItem(.fixed(50), spacing: 3),
        GridItem(.fixed(50), spacing: 3)
    ]
  
    var body: some View {
        /*
         * Grid: A container that organizes its child views into rows and columns.
         * GridRow: Defines a single row within the grid. Child views in a row are laid out horizontally.
         */
        ScrollView{
            LazyVGrid(columns: self.columns){
                ForEach(data, id: \.self){ num in
                    //Need to figure out the spacing situation here. Maybe it is in Tile View and not here
                    #warning("Need to change from sample")
                    TileView()
                        
                        .padding(.vertical, -2)
                       
                }
                
                
            }
            .frame(width: 400)
            
        }
      
        }
       
    }




#Preview {
    MapView()
}
