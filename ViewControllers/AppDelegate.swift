import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    // Hàm này chạy khi app khởi động
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        // Tạo cửa sổ chính
        window = UIWindow(frame: UIScreen.main.bounds)

        // Đặt WebViewController làm màn hình gốc
        let rootVC = WebViewController()
        window?.rootViewController = rootVC
        window?.makeKeyAndVisible()

        return true
    }
}