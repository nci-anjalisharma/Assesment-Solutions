
import UIKit

class AddPostViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        self.navigationItem.title = "Post"
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Profile", image: UIImage(systemName: "person"), target: self, action: #selector(didTapProfile))
    }

    @objc private func didTapProfile() {
        self.tabBarController?.selectedIndex = 4
    }
}
