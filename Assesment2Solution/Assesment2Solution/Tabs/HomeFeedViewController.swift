

import UIKit
import SnapKit

class HomeFeedViewController: UIViewController {
    
    private let textField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Type something"
        textField.textColor = .black
        textField.borderStyle = .roundedRect
        return textField
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        self.navigationItem.title = "Home"
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(image: UIImage(systemName: "heart"), style: .plain, target: self, action: #selector(didTapActivityButton))
        
        setupLayout()
    }
    
    private func setupLayout(){
        view.addSubview(textField)
        
        textField.snp.makeConstraints { (make) in
                make.center.equalToSuperview()
                make.width.equalTo(250)
                make.height.equalTo(50)
            }
    }
    
    @objc func didTapActivityButton() {
        let activityVC = LikesAndActivityViewController()
        activityVC.receivedText = textField.text ?? ""
        
        activityVC.delegate = self
        
        activityVC.navigationItem.hidesBackButton = true
        self.navigationController?.pushViewController(activityVC, animated: true)
        
    }
}

extension HomeFeedViewController: ActivityTextDelegate {
    func didUpdateHomeText(_ text: String) {
        textField.text = text
    }
}
