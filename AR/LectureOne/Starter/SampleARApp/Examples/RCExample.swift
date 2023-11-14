//
//  RCExample.swift
//  SampleARApp
//
//  Created by Tomas Cejka on 06.11.2023.
//

import RealityKit
import UIKit

// reality composer

final class RCExample: UIViewController {
    
    let sceneView = ARView()
    
    override func viewDidLoad() {
        initialSetup()
        super.viewDidLoad()
        
        createUIProgrammatically()
        createUIFromModel()
    }
}

// MARK: - Setup RC model
private extension RCExample {
    func createUIFromModel() {
        // TODO: 3 DONE
        // load RC model
        // namalovana zelena krychle, nacteni ze souboru
        let cubeAnchor = try! Experience.loadScene()
        sceneView.scene.addAnchor(cubeAnchor)
    }
    
    func createUIProgrammatically() {
        // TODO: 4 DONE
        // create rc model programmatically
        
        let mesh = MeshResource.generateBox(size: 0.1)
        let material = SimpleMaterial(color: .purple, isMetallic: true)
        let model = ModelEntity(mesh: mesh, materials: [material])
        
        let anchor = AnchorEntity(.plane(.horizontal, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
        anchor.children.append(model)
        
        sceneView.scene.addAnchor(anchor)
    }
}


private extension RCExample {
    func initialSetup() {

        view.addSubview(sceneView)
        sceneView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            sceneView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            sceneView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            sceneView.topAnchor.constraint(equalTo: view.topAnchor),
            sceneView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}
