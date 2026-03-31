//
//  ViewController.swift
//  M4lotto_Jackson
//
//  Created by Jackson, Hunter B. on 2/10/26.
//

import UIKit

class ViewController: UIViewController {
    
    override func viewDidAppear(_ animated: Bool) {
        let labels = [numLabel1!,numLabel2!,numLabel3!, numLabel4!, numLabel5!, numLabel6!, numLabel7!]
        let nums = Int.uniqueRandomNumber(in: 1...45, count: 7)
        //let sortedNums = nums.sorted()
        
        for (index, label) in labels.enumerated(){
            if label == labels.last{
                label.setLottoNumber(nums[index], with: .purple, textColor: .white)
            }else{
                label.setLottoNumber(nums[index])
                
            }
            
        }
        
        
    }

    @IBOutlet var labels: [UILabel]!
    @IBOutlet weak var numLabel1: UILabel!
    @IBOutlet weak var numLabel2: UILabel!
    @IBOutlet weak var numLabel3: UILabel!
    @IBOutlet weak var numLabel4: UILabel!
    @IBOutlet weak var numLabel5: UILabel!
    @IBOutlet weak var numLabel6: UILabel!
    @IBOutlet weak var numLabel7: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
      
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
    }

//    func getColors(from number: Int?) -> (backgroundColor: UIColor,textColor: UIColor)
//    {
//        guard let number else{
//            return (UIColor.purple, UIColor.purple)
//        }
//        switch number{
//        case 1...10:
//            return(UIColor.red,UIColor.white)
//        case 11...20:
//            return(UIColor.green,UIColor.white)
//        case 21...30:
//            return(UIColor.blue,UIColor.white)
//        case 31...40:
//            return(UIColor.yellow,UIColor.black)
//        case 41...45:
//            return(UIColor.green,UIColor.white)
//        default:
//            return(UIColor.purple,UIColor.white)
//            
//        }
//    
//    }
    override func viewWillTransition(to size: CGSize, with coordinator: any UIViewControllerTransitionCoordinator) {
        coordinator.animate { _ in
            for label in self.labels {
                label.layer.cornerRadius = label.bounds.width/2
                label.clipsToBounds = true
            }
        }

    }

}

//extension Int{
//    static func uniqueRandomNumber(in range: ClosedRange<Int>, count: Int)-> [Int]{
//        var nums = [Int]()
//        while nums.count < count{
//            let rnd = Int.random(in: range)
//            if !nums.contains(rnd){
//                nums.append(rnd)
//            }
//        }
//        nums.sort()
//        return nums
//    }
//}
