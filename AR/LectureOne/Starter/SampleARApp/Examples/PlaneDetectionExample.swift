//
//  PlaneDetectionExample.swift
//  SampleARApp
//
//  Created by Tony Ngo on 06.09.2022.
//

import Foundation
import ARKit

final class PlaneDetectionExample: ARViewController {
    private var isDetecting: Bool = false

    private lazy var detectButton: UIButton = {
        let button = UIButton()
        button.layer.cornerRadius = 50
        button.clipsToBounds = true
        button.backgroundColor = .red.withAlphaComponent(0.7)
        return button
    }()

    override func viewDidLoad() {
        setupPlaneDetection()
        super.viewDidLoad()
        setupDetectButton()
        setupTapGesture()
    }
}

// MARK: - ARSCNViewDelegate

extension PlaneDetectionExample: ARSCNViewDelegate {
    func renderer(_ renderer: SCNSceneRenderer, didAdd node: SCNNode, for anchor: ARAnchor) {
        // Create a mesh to visualize detected plane
        // TODO: 6 DONE
        // add an SCNNode with custom plane
        
        guard 
            // opravdu je to plocha?
            let planeAnchor = anchor as? ARPlaneAnchor,
            let device = sceneView.device,
            let planeGeometry = ARSCNPlaneGeometry(device: device)
        else {
            fatalError()
        }
        
        let planeNode =  SCNNode(geometry: planeGeometry)
        planeNode.opacity = 0.7
        planeNode.name = "Plane"
        
        let color: UIColor = planeAnchor.alignment == .horizontal ? .cyan : .red
        planeNode.geometry?.firstMaterial?.diffuse.contents = color
        
        node.addChildNode(planeNode)
        planeGeometry.update(from: planeAnchor.geometry)
    }

    func renderer(_ renderer: SCNSceneRenderer, didUpdate node: SCNNode, for anchor: ARAnchor) {
        guard
            let planeAnchor = anchor as? ARPlaneAnchor,
            let planeNode = node.childNode(withName: "Plane", recursively: false),
            let planeGeometry = planeNode.geometry as? ARSCNPlaneGeometry
        else {
            return
        }

        // Update ARSCNPlaneGeometry to the anchor's new estimated shape.
        planeGeometry.update(from: planeAnchor.geometry)
    }
}

private extension PlaneDetectionExample {
    func setupPlaneDetection() {
        // TODO: 5 DONE
        // setup configuration for plane detection
        
        configuration = ARWorldTrackingConfiguration()
        sceneView.delegate = self
        sceneView.debugOptions = [.showFeaturePoints]
        
    }
    
    // TODO: 7 DONE
    // create a SCNode
    
    func makeCustomNode() -> SCNNode{
        let geometry = SCNBox(width: 0.1, height: 0.1, length: 0.1, chamferRadius: 0.01)
//            let geometry = SCNSphere(radius: 0.1)
        
        geometry.firstMaterial?.diffuse.contents = UIColor.blue
        return SCNNode(geometry: geometry)
    }
    

    @objc func handleTapGesture(_ gesture: UITapGestureRecognizer) {
        let location = gesture.location(in: sceneView)

        guard
            let query = sceneView.raycastQuery(from: location, allowing: .estimatedPlane, alignment: .horizontal),
            let result = sceneView.session.raycast(query).first
        else {
            return
        }
        // TODO: 7a DONE
        // add newly created SCNod
        
        let box = makeCustomNode()
        box.simdWorldTransform = result.worldTransform
        box.simdWorldPosition.y += 0.05
        // pridani nodu do kontejneru
        scene.rootNode.addChildNode(box)
    }
    
    
    
    
    
    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTapGesture))
        sceneView.addGestureRecognizer(tapGesture)
    }
    
    func setupDetectButton() {
        detectButton.addTarget(self, action: #selector(togglePlaneDetection), for: .touchUpInside)
        view.addSubview(detectButton)
        detectButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            detectButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            detectButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            detectButton.widthAnchor.constraint(equalToConstant: 100),
            detectButton.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
    
    
    @objc func togglePlaneDetection() {
        // Reset the session when turning the detection on
        let options: ARSession.RunOptions = isDetecting ? [] : [.removeExistingAnchors, .resetSceneReconstruction, .resetTracking]

        isDetecting.toggle()

        // Create new configuration for new detecting state
        let newConfiguration = ARWorldTrackingConfiguration()
        newConfiguration.planeDetection = isDetecting ? [.horizontal, .vertical] : []

        self.configuration = newConfiguration
        session.run(newConfiguration, options: options)

        let impact = UIImpactFeedbackGenerator(style: .heavy)
        impact.impactOccurred()
    }
}
