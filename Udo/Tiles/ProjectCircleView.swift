//
//  ProjectCircleView.swift
//  Udo
//
//  Created by KB on 10/16/25.
//

import SwiftUI

struct ProjectCircleView: View {
    let tile: Tile
   // @State var newProject: NumOfProjects = .one
    var body: some View {
        HStack{
            if tile.projects.count == 0{
                Circle()
                    .stroke(Color.black,lineWidth: 1)
                    .frame(width: 10, height: 10)
                Circle()
                    .stroke(Color.black,lineWidth: 1)
                    .frame(width: 10, height: 10)
                Circle()
                    .stroke(Color.black,lineWidth: 1)
                    .frame(width: 10, height: 10)
            }else{
                //based on the enum fill the circles from that point
                if tile.projects.count == 1{
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color.black)
                    Circle()
                        .stroke(Color.black,lineWidth: 1)
                        .frame(width: 10, height: 10)
                    Circle()
                        .stroke(Color.black,lineWidth: 1)
                        .frame(width: 10, height: 10)
                    
                }else if tile.projects.count == 2{
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color.black)
                    Circle()
                    
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color.black)
                    Circle()
                        .stroke(Color.black,lineWidth: 1)
                        .frame(width: 10, height: 10)
                }else{
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color.black)
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color.black)
                    Circle()
                        .frame(width: 10, height: 10)
                        .foregroundStyle(Color.black)
                }
            }
        }
        
    }
}

#Preview {
    ProjectCircleView(tile: Tile.sample)
}
