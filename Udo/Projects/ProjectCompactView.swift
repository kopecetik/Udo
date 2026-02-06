//
//  ProjectCompactView.swift
//  Udo
//
//  Created by KB on 1/22/26.
//

import SwiftUI

struct ProjectCompactView: View {
    
    let elm: Project
    
    
    var body: some View {
        Button{
    // maybe this can be for disruptions of projects? -> Come back to whether this needs to be a button
        } label: {
            
            ZStack{
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 250, height: 100)
                    .foregroundStyle(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 2)
                    )
                HStack(spacing: 40){
                    VStack(alignment: .leading, spacing: 5){
                        VStack(alignment: .leading){
                            Text("Project Name")
                                .bold()
                            
                            Text("\(elm.name)")
                        }
                        
                        VStack(alignment: .leading){
                            Text("Type")
                                .bold()
                            Text("\(elm.pType)")
                        }
                        
                    }
                    
                    VStack(alignment: .trailing, spacing: 5){
                        
                        VStack(alignment:.trailing){
                            Text("Duration")
                                .bold()
                            Image(systemName: "\(elm.pDice)")
                        }
                        VStack(alignment: .trailing){
                            Text("Benefits")
                                .bold()
                            HStack{
                                Text("\(elm.pType)")
                            }
                        }
                        
                    }
                    
                }
                
                
            }
            
            .padding(.vertical)
            
        }
        

    }
}

#Preview {
    ProjectCompactView(elm: Project.sampleP)
}
