
import UIKit

class MainTabBarController: UITabBarController, UITabBarControllerDelegate {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.delegate = self
        setupTabs()
        setupGestures()
    }
    
    private func setupTabs() {
        
        let homeVC = HomeFeedViewController()
        let searchAndExploreVC = SearchAndExploreViewController()
        let addPostVC = AddPostViewController()
        let likesAndActivityVC = LikesAndActivityViewController()
        let profileVC = ProfileViewController()
        
        let homeNav = UINavigationController(rootViewController: homeVC)
        let searchAndExploreNav = UINavigationController(rootViewController: searchAndExploreVC)
        let addPostNav = UINavigationController(rootViewController: addPostVC)
        let likesAndActivityNav = UINavigationController(rootViewController: likesAndActivityVC)
        let profileNav = UINavigationController(rootViewController: profileVC)
        
        homeNav.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: "house"), tag: 0)
        searchAndExploreNav.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: "magnifyingglass"), tag: 1)
        addPostNav.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: "plus.app"), tag: 2)
        likesAndActivityNav.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: "heart"), tag: 3)
        profileNav.tabBarItem = UITabBarItem(title: nil, image: UIImage(systemName: "person"), tag: 4)
        
        self.setViewControllers([homeNav, searchAndExploreNav, addPostNav, likesAndActivityNav, profileNav], animated: true)
        
        tabBar.tintColor = .black
        tabBar.unselectedItemTintColor = .gray
    }
    private func setupGestures() {
            let swipeLeft = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
            swipeLeft.direction = .left
            view.addGestureRecognizer(swipeLeft)
        }
    
    @objc func handleSwipe(_ gesture: UISwipeGestureRecognizer) {
        if gesture.direction == .left {
            selectedIndex = 1
        }
    }
    
}
