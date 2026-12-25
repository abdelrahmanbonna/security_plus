import Flutter
import UIKit

public class SecurityPlusPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "security_plus", binaryMessenger: registrar.messenger())
    let instance = SecurityPlusPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "isJailBroken":
        result(isJailBroken())
    case "isEmulator":
        result(isEmulator())
    default:
        // Always reply so the Dart Future completes (throws MissingPluginException).
        result(FlutterMethodNotImplemented)
    }
  }

    /// Returns true when the app is running in the iOS Simulator.
    /// Simulator builds are compiled against the simulator SDK, so this
    /// compile-time check is exact and uses no private API.
    func isEmulator() -> Bool {
        #if targetEnvironment(simulator)
        return true
        #else
        return false
        #endif
    }

    func isJailBroken() -> Bool {
        return openURL() || written()
    }

    /// Returns true if Frida or BusyBox is detected on iOS.
    func isFridaBusyBox() -> Bool {
        // Layer 1: Check for Frida agent libraries
        if checkFridaAgentLibraries() { return true }
        // Layer 2: Check for common jailbreak package managers
        if checkJailbreakPackageManagers() { return true }
        // Layer 3: Check for common jailbreak installation paths
        if checkJailbreakInstallationPaths() { return true }
        // Layer 4: Check for common hooking frameworks
        if checkHookingFrameworks() { return true }
        return false
    }

    /// Checks for Frida agent libraries at common installation paths.
    /// Returns true if any Frida library is found at the specified paths.
    fileprivate func checkFridaAgentLibraries() -> Bool {
        let fridaLibPaths: [String] = [
            "/var/lib/frida/frida-gadget.dylib",
            "/var/lib/frida/frida-agent-arm64.dylib",
            "/var/lib/frida/frida-agent-arm64e.dylib",
            "/var/lib/frida/frida-agent-ios64.dylib",
            "/var/frida/frida-gadget.dylib",
            "/var/frida/frida-agent-arm64.dylib",
            "/var/frida/frida-agent-arm64e.dylib",
            "/var/frida/frida-agent-ios64.dylib",
            "/Library/frida/frida-gadget.dylib",
            "/Library/frida/frida-agent-arm64.dylib",
        ]
        
        for path in fridaLibPaths {
            if FileManager.default.fileExists(atPath: path) {
                print("[SecurityPlus] Frida agent found at: \(path)")
                return true
            }
        }
        return false
    }

    /// Checks for common jailbreak package managers.
    /// Returns true if any package manager is found at the specified paths.
    fileprivate func checkJailbreakPackageManagers() -> Bool {
        let jbPaths: [String] = [
            "/var/lib/cydia",
            "/var/lib/apt",
            "/var/lib/sileo",
            "/var/lib/zebra",
            "/var/lib/ileo",
            "/var/lib/substrate",
            "/var/lib/depot",
            "/var/lib/roothide",
        ]
        
        for path in jbPaths {
            if FileManager.default.fileExists(atPath: path) {
                print("[SecurityPlus] Jailbreak package manager found at: \(path)")
                return true
            }
        }
        return false
    }

    /// Checks for common jailbreak installation paths.
    /// Returns true if any installation path is found at the specified paths.
    fileprivate func checkJailbreakInstallationPaths() -> Bool {
        let jbPaths: [String] = [
            "/var/Mobilefile",
            "/var/Mobilefile/Installer",
            "/var/Mobilefile/Installer/Root",
            "/var/Mobilefile/Installer/Root/Library",
            "/var/Mobilefile/Installer/Root/Library/Preferences",
            "/var/Mobilefile/Installer/Root/Library/LaunchDaemons",
        ]
        
        for path in jbPaths {
            if FileManager.default.fileExists(atPath: path) {
                print("[SecurityPlus] Jailbreak installer found at: \(path)")
                return true
            }
        }
        return false
    }

    /// Checks for common hooking frameworks.
    /// Returns true if any hooking framework is found at the specified paths.
    fileprivate func checkHookingFrameworks() -> Bool {
        let hookPaths: [String] = [
            "/var/lib/frida/frida-agent-arm64.dylib",
            "/var/lib/frida/frida-agent-arm64e.dylib",
            "/var/lib/frida/frida-agent-ios64.dylib",
            "/Library/DynamicLibs/libFrida.dylib",
            "/Library/DynamicLibs/libFrida.dylib.2",
            "/Library/DynamicLibs/libFrida.dylib.3",
            "/Library/DynamicLibs/libFrida.dylib.4",
        ]
        
        for path in hookPaths {
            if FileManager.default.fileExists(atPath: path) {
                print("[SecurityPlus] Hooking framework found at: \(path)")
                return true
            }
        }
        return false
    }

   fileprivate func openURL() -> Bool {
        if let url = URL(string: "cydia://package/com.example.package") {
            if UIApplication.shared.canOpenURL(url) {
                return true
            }
        }
    return false
    }

   fileprivate func written() -> Bool {
        var erro: Error? = nil
        let stringToBeWritten = "This is a JB test."
        do {
            try stringToBeWritten.write(toFile: "/private/jailbreak.txt", atomically: true, encoding: .utf8)
        } catch {
            erro = error
        }
        if erro == nil {
            return true
        } else {
            let fileManager = FileManager.default
            do {
                try fileManager.removeItem(atPath: "/private/jailbreak.txt")
            } catch {
            }
        }
        return false
    }
}
