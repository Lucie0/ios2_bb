//
//  CustomSceneExample.swift
//  SampleARApp
//
//  Created by Tony Ngo on 14.10.2022.
//

import Foundation
import ARKit

final class SceneKitModelExample: ARViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        initSceneKitModel()
    }
}

private extension SceneKitModelExample {
    // TODO: 2 DONE
    // init scene kit model
    // change scene / add just node
    func initSceneKitModel() {
        // anchors, nodes
        // letadlo
        let shipScene = SCNScene(named: "art.scnassets/ship.scn")!
        sceneView.scene = shipScene
        
//        scene.rootNode.addChildNode(shipScene.rootNode)
    }
}
