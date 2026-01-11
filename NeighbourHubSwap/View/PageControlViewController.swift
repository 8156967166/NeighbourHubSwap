
import UIKit

class PageControlViewController: UIViewController {
    
    @IBOutlet weak var title1Label: UILabel!
    @IBOutlet weak var title2Label: UILabel!
    @IBOutlet weak var images: UIImageView!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var NextButtonLabel: UILabel!
    
    var pages: [OnboardingPage] = [
        OnboardingPage(title1: "NEIGHBOROOD", title2: "EXCHANGE", image: UIImage(named: "Page1"), description: "Exchange items within your community easily."),
        OnboardingPage(title1: "FIND LOCAL", title2: "TREASURES", image: UIImage(named: "page2"), description: "Discover unique items offered by your neighbors."),
        OnboardingPage(title1: "SHARE &", title2: "CONNECT", image: UIImage(named: "page3"), description: "Join a trusted community to exchange goods.")
    ]
    
    var currentIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        NextButtonLabel.text = "NEXT"
        updateUI()
    }
    
    func updateUI() {
        let page = pages[currentIndex]
        
        title1Label.text = page.title1
        title2Label.text = page.title2
        images.image = page.image
        descriptionLabel.text = page.description
        
        if currentIndex == pages.count - 1 {
            NextButtonLabel.text = "GET STARTED"
        }else {
            NextButtonLabel.text = "NEXT"
        }
    }

    @IBAction func NextButtonPressed(_ sender: UIButton) {
        if currentIndex < pages.count - 1 {
            currentIndex += 1
            updateUI()
        }else {
            print("Navigate to Home/Login Screen")
        }
    }
}

