//
//  ScanDocumentView.swift
//  Text Recognition Sample
//
//  Created by Stefan Blos on 25.05.20.
//  Copyright © 2020 Stefan Blos. All rights reserved.
//

import SwiftUI
import VisionKit
import Vision

struct ScanDocumentView: UIViewControllerRepresentable {
    
    @Environment(\.presentationMode) var presentationMode
    @Binding var recognizedText: String
    @Binding var type: String
    @Binding var dateTill: String
    @Binding var date: Date

    
    func makeCoordinator() -> Coordinator {
        Coordinator(recognizedText: $recognizedText, parent: self, type: $type, dateTill: $dateTill, date: $date)
    }
    
    func makeUIViewController(context: Context) -> VNDocumentCameraViewController {
        let documentViewController = VNDocumentCameraViewController()
        documentViewController.delegate = context.coordinator
        return documentViewController
    }
    
    func updateUIViewController(_ uiViewController: VNDocumentCameraViewController, context: Context) {
        // nothing to do here
    }
    
    class Coordinator: NSObject, VNDocumentCameraViewControllerDelegate {
        var recognizedText: Binding<String>
        var type: Binding<String>
        var dateTill: Binding<String>
        var date: Binding<Date>
        var parent: ScanDocumentView
        
        init(recognizedText: Binding<String>, parent: ScanDocumentView, type: Binding<String>, dateTill: Binding<String>, date: Binding<Date>) {
            self.recognizedText = recognizedText
            self.type = type
            self.dateTill = dateTill
            self.date = date
            self.parent = parent
        }
        
        func documentCameraViewController(_ controller: VNDocumentCameraViewController, didFinishWith scan: VNDocumentCameraScan) {
            let extractedImages = extractImages(from: scan)
            let processedText = recognizeText(from: extractedImages)
            recognizedText.wrappedValue = processedText
            
            let result = self.recognize(recognizedText: recognizedText.wrappedValue.uppercased().applyingTransform(.stripDiacritics, reverse: false)!)
            print("***" + result[0] + " " + result[1])
            print(recognizedText)
            type.wrappedValue = result[0]
            dateTill.wrappedValue = result[1]

            switch(result[0]){
            case "ISIC": date.wrappedValue = MyFormatter().isicFormatter.date(from:"01/" + result[1]) ?? Date.now
            case "OBCANSKY PRUKAZ": date.wrappedValue =  MyFormatter().itemFormatter.date(from: result[1]) ?? Date.now
            case "RIDICSKY PRUKAZ": date.wrappedValue =  MyFormatter().itemFormatter.date(from: result[1]) ?? Date.now
            case "PLATEBNI KARTA": date.wrappedValue =  MyFormatter().payCardFormatter.date(from: result[1]) ?? Date.now
            default: date.wrappedValue =  MyFormatter().itemFormatter.date(from: result[1]) ?? Date.now
            }
            
            parent.presentationMode.wrappedValue.dismiss()
        }
        
        fileprivate func extractImages(from scan: VNDocumentCameraScan) -> [CGImage] {
            var extractedImages = [CGImage]()
            for index in 0..<scan.pageCount {
                let extractedImage = scan.imageOfPage(at: index)
                guard let cgImage = extractedImage.cgImage else { continue }
                
                extractedImages.append(cgImage)
            }
            return extractedImages
        }
        
        fileprivate func recognizeText(from images: [CGImage]) -> String {
            var entireRecognizedText = ""
            let recognizeTextRequest = VNRecognizeTextRequest { (request, error) in
                guard error == nil else { return }
                
                guard let observations = request.results as? [VNRecognizedTextObservation] else { return }
                
                let maximumRecognitionCandidates = 1
                for observation in observations {
                    guard let candidate = observation.topCandidates(maximumRecognitionCandidates).first else { continue }
                    
                    entireRecognizedText += "\(candidate.string)\n"
                    
                }
            }
            recognizeTextRequest.recognitionLevel = .accurate
            
            for image in images {
                let requestHandler = VNImageRequestHandler(cgImage: image, options: [:])
                
                try? requestHandler.perform([recognizeTextRequest])
            }
            
            return entireRecognizedText
        }
        
        
        func recognize(recognizedText: String) -> [String] {
            print(recognizedText)
            if let isic = recognizedText.range(of: "ISIC", options: .regularExpression){
                print("***ISIC")
                //            Text(recognizedText[isic.lowerBound..<isic.upperBound])
                if let date = recognizedText.range(of: "(TO|-) [0-9]{2}/[0-9]{4}", options: .regularExpression) {
                    //                type = String(recognizedText[date.lowerBound..<date.upperBound])
                    let dateNew = recognizedText[date.lowerBound..<date.upperBound].range(of: "[0-9]{2}/[0-9]{4}", options: .regularExpression)
                    print("*** date isic")
                    return [String(recognizedText[isic.lowerBound..<isic.upperBound]), String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])]
                    //                Text("Date: " + $type)
                    
                }
                if let date = recognizedText.range(of: "[0-9]{2}/[0-9]{4}", options: .regularExpression) {
                    
                    return [
                        "ISIC",
                        String(recognizedText[date.lowerBound..<date.upperBound])
                    ]
                } else {
                    print("ISIC date not found")
                }
            } else {
                //            Text("No ISIC")
            }
            
            if let prukaz = recognizedText.range(of: "[A-Z]* PRUKAZ", options: .regularExpression){
                print("***PRUKAZ")
                //            Text(recognizedText[prukaz.lowerBound..<prukaz.upperBound])
                if let date = recognizedText.range(of:  "(PLATNOST DO|EXPIRY) *\n *[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression){
                    let dateNew = recognizedText[date.lowerBound..<date.upperBound].range(of: "[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression)
                    
                    return [
                        String(recognizedText[prukaz.lowerBound..<prukaz.upperBound]),
                        String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
                    ]
                    //                Text("Date: " + recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
                } else {
                    print("neni obcanka")
                }
                
                if let date = recognizedText.range(of: "[A4][B6]\\. [0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression){
                    //                } else if let firstDate = recognizedText.range(of:  "[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression){
                    //                    let secondDate = recognizedText[firstDate.lowerBound..<recognizedText.endIndex]
                    //                    let thirdDate = recognizedText[secondDate.lowerBound..<recognizedText.endIndex]
                    //                    print(recognizedText[firstDate.lowerBound..<firstDate.upperBound])
                    let dateNew = recognizedText[date.lowerBound..<date.upperBound].range(of: "[0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", options: .regularExpression)
                    print(String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound]))
                    
                    //                    return [
                    //                        String(recognizedText[prukaz.lowerBound..<prukaz.upperBound]),
                    //                        String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
                    //                    ]
                    
                    
                    print(recognizedText[date.lowerBound..<date.upperBound])
                    print(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
                    
                    return [
                        String(recognizedText[prukaz.lowerBound..<prukaz.upperBound]),
                        String(recognizedText[dateNew!.lowerBound..<dateNew!.upperBound])
                    ]
                } else {
                    return [
                        String(recognizedText[prukaz.lowerBound..<prukaz.upperBound]),
                        ""
                    ]
                }
            } else {
                //            Text("No ID card")
            }
            
            
            if recognizedText.range(of: "K.D [Z2]P", options: .regularExpression) != nil{
                print("*** ZP")
                if let date = recognizedText.range(of: "[0-9]{2}/[0-9]{2}/[0-9]{4}", options: .regularExpression){
                    print(String(recognizedText[date.lowerBound..<date.upperBound]))
                    
                    return [
                        String("KARTA ZP"),
                        String(recognizedText[date.lowerBound..<date.upperBound])
                    ]
                }
            } else {
                print("Not recognized as zp")
            }
            
            if let paycard = recognizedText.range(of: "[0-9]{4}(.|\n)*[0-9]{4}(.|\n)*[0-9]{4}(.|\n)*[0-9]{4}", options: .regularExpression) {
                print("*** PAY CARD")
                if let date = recognizedText.range(of: "[0-9]{2)/[0-9]{2}", options: .regularExpression){
                    print("** pay card date")
                    print(recognizedText[date.lowerBound..<date.upperBound])
                    return [
                        "PLATEBNI KARTA",
                        String(recognizedText[date.lowerBound..<date.upperBound])
                    ]
                }
            }
            //[paycard.lowerBound..<paycard.upperBound]

            
            return ["Not recognized", ""]
            
        }
    }
}
