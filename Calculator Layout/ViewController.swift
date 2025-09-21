import UIKit

class ViewController: UIViewController {
    
    var array = [String]()
    var num1 : Double = 0
    var num2 : Double = 0
    var ChangeToSecondNumber : Bool = false
    var order : String = ""
    var isTheLastOperationIsEqual : Bool = false
    var counterDec : Int = 0
    
    
    
    @IBOutlet weak var disPlayLabel: UILabel!
    
    // عند الضغط على زر العملية الحسابية (+ - × ÷)
    @IBAction func calcBotton(_ sender: UIButton) {
        guard let op = sender.currentTitle else { return }
        
        if op == "=" {
            let result = calc()
            disPlayLabel.text = String(result)
            num1 = result
            order = ""
            ChangeToSecondNumber = false
            isTheLastOperationIsEqual = true   // ✅ آخر عملية كانت "="
            array.removeAll()
        }
        else if op == "AC" {
            array.removeAll()
            disPlayLabel.text = "0"
            num1 = 0
            num2 = 0
            ChangeToSecondNumber = false
            isTheLastOperationIsEqual = false  // ✅ رجع للوضع العادي
        }
        else if op == "%" {
            disPlayLabel.text = String(num1 / 100.0)
            isTheLastOperationIsEqual = true   // ✅ اعتبرها عملية نهائية
        }
        else {
            // لو ضغط عملية بعد "=" → امسح وابدأ من جديد
            if isTheLastOperationIsEqual {
                array.removeAll()
                disPlayLabel.text = ""
                isTheLastOperationIsEqual = false // ✅ نرجع للوضع العادي بعد المسح
                ChangeToSecondNumber = false
            }
            order = op
            ChangeToSecondNumber = true
            array.append(op)
            disPlayLabel.text = array.joined()
        }
    }
    
    @IBAction func numButton(_ sender: UIButton) {
        guard let value = sender.currentTitle else { return }
        
        // لو آخر عملية كانت "=" → امسح كل حاجة وابدأ من جديد
        if isTheLastOperationIsEqual {
            array.removeAll()
            disPlayLabel.text = ""
            isTheLastOperationIsEqual = false  // ✅ أوقف وضع "=" بعد المسح
            ChangeToSecondNumber = false
            counterDec = 0
        }
        
        // منع النقطة المتكررة
        if value == "." {
            if counterDec >= 1 { return }
            counterDec += 1
        }
        
        array.append(value)
        disPlayLabel.text = array.joined()
        
        if !ChangeToSecondNumber {
            num1 = Double(array.joined()) ?? 0
        } else if let opIndex = array.firstIndex(of: order) {
            let secondPart = array[(opIndex+1)...].joined()
            num2 = Double(secondPart) ?? 0
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        disPlayLabel.text = "0" // بدء العرض فارغ
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        disPlayLabel.text = array.joined()
    }
    var num : Double = 0

    func calc() -> Double {
        switch order {
        case "+":
            return num1 + num2
        case "-":
            return num1 - num2
        case "×":
            return num1 * num2
        case "÷":
            return num2 != 0 ? num1 / num2 : 0
        default:
            return 0
        }
    }
}
