import UIKit
import Flutter
import AVFoundation
import AudioToolbox

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
    let channel = FlutterMethodChannel(name: "samples.flutter.dev/device", binaryMessenger: controller.binaryMessenger)

    channel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      switch call.method {
        case "getVolumeLevel":
          let volume = self.getVolumeLevel()
          result(volume)
        case "vibrate":
          self.vibrateDevice()
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
      }
    })

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func getVolumeLevel() -> Int {
    let audioSession = AVAudioSession.sharedInstance()
    try? audioSession.setActive(true)
    let volume = audioSession.outputVolume
    return Int(volume * 100)
  }

  private func vibrateDevice() {
    AudioServicesPlaySystemSound(kSystemSoundID_Vibrate)
  }
}
