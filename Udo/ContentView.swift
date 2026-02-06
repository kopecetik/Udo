//
//  ContentView.swift
//  Udo
//
//  Created by KB on 7/23/25.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        
        ZStack{
            
            
            VStack {
                Spacer()
           
                MapView()
                    .padding(.vertical)
            }
            VStack{
                //Header
                
                //Player Tray?
            }
            
        }
    }
}

#Preview {
    ContentView()
}
