//
//  Tile.swift
//  Udo
//
//  Created by KB on 8/20/25.
//

import Foundation

@Observable
class Tile {
    var projects: [Project] = []
    var vortex: Bool = false
    static var sample: Tile{
        let tile = Tile()
        tile.projects = [Project.sampleP,Project.sampleP]
        tile.vortex = false
        return tile
    }
    
    
    
    
//Projects
func addProject(project: Project){
      
            self.projects.append(project)
        
    }
    
func removeProject(project: Project){
    //project id is the same
    //projects.removeAll(where: project == projects[project])
        
    }
    
    
    
    //Vortexes
    
    func addVortex(){
        // Toggle the boolean
        // link the vortex to a tile?
    }
    
    func usedVortex(){
        //Somehow make it be where there is a random time the vortex can not be "traveled"
        //Maybe making the vortex false for a said time
        //triggers user to a different coordinate on a different map based on a random generator
        //Easter Egg: Rare chance they make it to the Vortex map
    }
    
    
    
    
}

