import AppKit
import WebKit
// swift snap.swift in.html out.png width height
let a = CommandLine.arguments
let w = Double(a[3])!, h = Double(a[4])!
class D: NSObject, WKNavigationDelegate {
  func webView(_ v: WKWebView, didFinish n: WKNavigation!) {
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
      let c = WKSnapshotConfiguration(); c.rect = CGRect(x: 0, y: 0, width: w, height: h); c.snapshotWidth = NSNumber(value: w)
      v.takeSnapshot(with: c) { img, err in
        guard let img = img else { print("err \(String(describing: err))"); exit(1) }
        let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
        try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: a[2]))
        print("ok \(rep.pixelsWide)x\(rep.pixelsHigh)"); exit(0)
      }
    }
  }
}
let app = NSApplication.shared; app.setActivationPolicy(.prohibited)
let r = NSRect(x: 0, y: 0, width: w, height: h)
let win = NSWindow(contentRect: r, styleMask: [.borderless], backing: .buffered, defer: false)
let v = WKWebView(frame: r); v.setValue(false, forKey: "drawsBackground"); win.contentView = v
let d = D(); v.navigationDelegate = d
let u = URL(fileURLWithPath: a[1]); v.loadFileURL(u, allowingReadAccessTo: u.deletingLastPathComponent())
app.run()
