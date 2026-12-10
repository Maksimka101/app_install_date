import FlutterMacOS
import Foundation

public class AppInstallDatePlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "app_install_date",
            binaryMessenger: registrar.messenger
        )
        let instance = AppInstallDatePlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getInstallDate":
            do {
                let bundleURL = Bundle.main.bundleURL
                let attributes = try FileManager.default.attributesOfItem(atPath: bundleURL.path)
                guard let creationDate = attributes[.creationDate] as? Date else {
                    result(FlutterError(
                        code: "UNAVAILABLE",
                        message: "Could not read bundle creation date",
                        details: nil
                    ))
                    return
                }
                let milliseconds = Int64(creationDate.timeIntervalSince1970 * 1000)
                result(milliseconds)
            } catch {
                result(FlutterError(
                    code: "FAILED",
                    message: error.localizedDescription,
                    details: nil
                ))
            }
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
