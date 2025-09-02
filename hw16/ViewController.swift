//
//  ViewController.swift
//  hw16
//
//  Created by Виктория  on 2.09.25.
//Появление разноцветного кружочка, который по тапу исчезает и появляется
//в новом месте.

import UIKit

class ViewController: UIViewController {
    
    private let colorArray: [UIColor] = [.green, .blue, .purple, .orange, .yellow, .black, .brown, .cyan]

    private let centerArray: [CGPoint] = [CGPoint(x: 34, y: 56),
                                          CGPoint(x: 56, y: 78),
                                          CGPoint(x: 98, y: 367),
                                          CGPoint(x: 145, y: 67),
                                          CGPoint(x: 234, y: 678),
                                          CGPoint(x: 54, y: 876),
                                          CGPoint(x: 456, y: 576),
    ]
    
    private let firstCircl = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        circlView()
        addActions()
    }
    
    private func circlView() {
        firstCircl.backgroundColor = .red
        firstCircl.layer.cornerRadius = 100
        firstCircl.frame = CGRect(x: 50, y: 60, width: 200, height: 200)
        view.addSubview(firstCircl)
    }
    
    private func addActions() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tap(_:)))
        tapGesture.numberOfTapsRequired = 1
        firstCircl.addGestureRecognizer(tapGesture)
    }
    
    @objc private func tap(_ gesture: UITapGestureRecognizer) {
        let colorCircl = colorArray.randomElement()
        firstCircl.backgroundColor = colorCircl
        
        let centerCircl = centerArray.randomElement() ?? firstCircl.center
        firstCircl.center = centerCircl
        
        print("Color: \(colorCircl!). Point: \(centerCircl)")
    }

}

