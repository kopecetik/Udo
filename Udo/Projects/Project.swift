//
//  Project.swift
//  Udo
//
//  Created by KB on 7/30/25.
//

import Foundation
/*
 * This needs to take the
 * id
 *
 */
/*
 * https://www.swiftyplace.com/blog/swiftui-list-view-a-deep-dive-into-one-of-the-most-important-components-of-swiftui
 "In our example, each food item should only appear once. Because you never know how you change your data model, it is safer to add unique identifier like UUID type."
 Therefore, Identifiable does not make sense for Tile, because we are making multiple already, but projects need to be ID in order to access them correctly?
 */
struct Project: Identifiable,Hashable {
    //Is the uuid worthwile?
    let id = UUID()
    var name: String = ""
    var pType: ProjectType = .Natural
    var description: String = ""
    var length: ProjectLength = .one
    var pDice: String {
        switch length {
        case .one:
            return "die.face.1"
        case .two:
            return "die.face.2"
        case .three:
            return "die.face.3"
        case .four:
            return "die.face.4"
        case .five:
            return "die.face.5"
        case .six:
            return "die.face.6"
            
        }
    }
    // https://omidioraemmanuel.medium.com/static-what-and-how-to-use-them-in-swift-d4923347293b
    static var sampleP: Project{
        var project = Project()
        project.name = "Sample Project"
        project.description = "This is a description for the sample project that might be multiple lines"
        project.pType = .Culture
        project.length = .one
        return project
    }
    
    
    
    
    
    // some kind of icon
    // some kind of "type"
    // Drawn, written
}


enum ProjectLength {
    case one, two, three, four, five, six
}



let projectInfo: [ProjectType : (cost:(rss: ResourceType, amt: Double), benefit: (rss: ResourceType, amt: Double))] = [
    .Housing : (cost: (.Land, 5), benefit: (.People, 10)),
    
]
