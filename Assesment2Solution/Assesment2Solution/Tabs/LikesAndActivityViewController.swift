

import UIKit
import SnapKit

class LikesAndActivityViewController: UIViewController {
    
    weak var delegate: ActivityTextDelegate?
    var receivedText: String?
    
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
        
        self.navigationItem.title = "Activity"
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: nil, image: UIImage(systemName: "plus.app"), target: self, action: #selector(didTapNext))
        
        textField.text = receivedText
        setupLayout()
    }
    
    override func viewWillDisappear(_ animated: Bool){
        super.viewWillDisappear(animated)
        
        if isMovingFromParent {
            let updatedText = textField.text ?? ""
            delegate?.didUpdateHomeText(updatedText)
        }
    }
    
    private func setupLayout() {
        view.addSubview(textField)
        
        textField.snp.makeConstraints { (make) in
            make.center.equalToSuperview()
            make.width.equalTo(250)
            make.height.equalTo(50)
        }
    }
    
    @objc private func didTapNext() {
        self.tabBarController?.selectedIndex = 2
    }
}
