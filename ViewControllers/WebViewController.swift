import UIKit
import WebKit

class WebViewController: UIViewController, WKScriptMessageHandler {

    var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()

        let config = WKWebViewConfiguration()
        config.userContentController.add(self, name: "scanBarcode")

        webView = WKWebView(frame: view.bounds, configuration: config)
        view.addSubview(webView)

        let url = URL(string: "https://thongtin.bachdangcinema.com:8443")!
        webView.load(URLRequest(url: url))
    }

    func userContentController(_ userContentController: WKUserContentController,
                               didReceive message: WKScriptMessage) {
        if message.name == "scanBarcode" {
            openScanner()
        }
    }

    func openScanner() {
        let scannerVC = ScannerViewController()
        scannerVC.onScan = { code in
            self.webView.evaluateJavaScript("onBarcodeScanned('\(code)')")
        }
        present(scannerVC, animated: true)
    }
}
