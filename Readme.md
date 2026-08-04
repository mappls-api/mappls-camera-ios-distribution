[<img src="https://about.mappls.com/images/mappls-b-logo.svg" height="80"/> </p>](https://www.mapmyindia.com/api)

# MapplsCamera SDK for iOS

## [Introduction](#Introduction)

MapplsCamera SDK is a powerful, ready-to-use camera unit for iOS that automatically captures and embeds rich geospatial metadata into photos and videos. It handles complex tasks like reverse geocoding, GPS overlay rendering, and EXIF/XMP metadata management, allowing you to integrate high-quality, geotagged media capture with minimal effort.

## [Features](#Features)

- **Rich Geotagged Photos**: Captures images with configurable GPS/Address/Timestamp overlays
- **Geotagged Video Recording**: Records video with real-time location metadata updates
- **QR Code Scanning**: Built-in QR mode for asset identification or URL scanning
- **Mappls PIN Integration**: Automatically retrieves Mappls PINs (eLocs) for capture locations
- **Advanced Metadata**: Embeds metadata into EXIF, XMP (custom namespace), and IPTC headers
- **Deeply Customizable**: Extensive UI configuration options for overlays, branding, and camera controls
- **Developer Friendly**: Robust delegate-based event handling and error reporting

## [Dependencies](#Dependencies)

This library depends upon several Mappls's own libraries. All dependent libraries will be automatically installed using Swift Package Manager.

Below are list of dependencies which are required to run this SDK:
- [MapplsAPICore](https://github.com/mappls-api/mappls-ios-sdk) - Authorization and Authentcation
- [MapplsAPIKit](https://github.com/mappls-api/mappls-ios-sdk) - Core API functionality
- [MapplsMap](https://github.com/mappls-api/mappls-map-ios) - Map display and location services

## [Installation](#Installation)

### [Swift Package Manager](#Swift-Package-Manager)

To add a package dependency to your Xcode project, select File > Swift Packages > Add Package Dependency and enter repository URL. See [Adding Package Dependencies to Your App](https://developer.apple.com/documentation/xcode/adding-package-dependencies-to-your-app).

```
https://github.com/mappls-api/mappls-camera-ios-distribution.git
```

### [Version History](#Version-History)

| Version | Dated | Description |
| :---- | :---- | :---- |
| `1.0.1`| 05 Jun 2026 | Initial release with geotagged photo and video capture capabilities |

## [Requirements](#Requirements)

- **iOS**: 13.0 or higher
- **Xcode**: 14.0 or higher
- **Mappls API Keys**: You must have a valid Mappls API key to use the location and mapping features

## [Authorization](#Authorization)

### [MapplsAPICore](#MapplsAPICore)

It is required to set Mappls authentication information to use any Mappls SDK. Please refer the documentation [here](https://github.com/mappls-api/mappls-ios-sdk/blob/main/docs/v2.0.1/MapplsAPICore.md)


## [Configuration & Permissions](#Configuration-&-Permissions)

### [Required Permissions](#Required-Permissions)

Ensure you add the following keys to your app's `Info.plist` to request necessary permissions:

| Key | Description |
| :--- | :--- |
| `NSCameraUsageDescription` | Required for taking photos and recording videos |
| `NSMicrophoneUsageDescription` | Required for recording audio in videos |
| `NSLocationWhenInUseUsageDescription` | Required to geotag your media and show your location on the map |
| `NSPhotoLibraryUsageDescription` | Required if `saveToDeviceGallery` is enabled |
| `NSPhotoLibraryAddUsageDescription` | Required to save captured media to the user's gallery |

## [Quick Start](#Quick-Start)


### [Basic Implementation](#Basic-Implementation)

#### [1. Import the SDK](#1-Import-the-SDK)

```swift
import MapplsCamera
```

#### [2. Initialize and Present](#2-Initialize-and-Present)

```swift
let cameraVC = MapplsCameraViewController()
cameraVC.cameraDelegate = self
cameraVC.modalPresentationStyle = .fullScreen
self.present(cameraVC, animated: true)
```

#### [3. Implement the Delegate](#3-Implement-the-Delegate)

```swift
extension YourViewController: MapplsCameraDelegate {
    func mapplsCamera(_ controller: MapplsCameraViewController, didCaptureImage result: MapplsCameraResult) {
        print("Captured image at: \(result.filePath)")
        print("Location: \(result.latitude), \(result.longitude)")
        controller.dismiss(animated: true)
    }

    func mapplsCamera(_ controller: MapplsCameraViewController, didRecordVideo result: MapplsCameraResult) {
        print("Recorded video at: \(result.filePath)")
        controller.dismiss(animated: true)
    }

    func mapplsCameraDidCancel(_ controller: MapplsCameraViewController) {
        controller.dismiss(animated: true)
    }

    func mapplsCamera(_ controller: MapplsCameraViewController, didUpdateLocation latitude: Double, longitude: Double, accuracy: Float) {
        // Handle real-time location updates
    }

    func mapplsCamera(_ controller: MapplsCameraViewController, didFailWithError error: MapplsCameraError) {
        print("SDK Error: \(error.localizedDescription)")
    }

    func mapplsCamera(_ controller: MapplsCameraViewController, didLoadNearbyPINs pins: [MapplsNearbyPIN]) {
        // Handle nearby places/PINs
    }


}
```

## [Sample Code](#Sample-Code)

The package includes multiple ways to test and use the SDK:

### [Option 1: Use Sample Library](#Option-1-Use-Sample-Library)

Sample code is available as a library for integration:

```swift
import MapplsCamera
import MapplsCameraSample

// Use the sample view controller
let sampleVC = SampleCameraViewController()
present(sampleVC, animated: true)

// Or use configuration presets
let cameraVC = CameraConfigurations.photoOnly()
cameraVC.cameraDelegate = self
present(cameraVC, animated: true)
```

### [Option 2: Configuration Presets](#Option-2-Configuration-Presets)

Pre-built configurations for common use cases:

| Method | Description | Use Case |
|--------|-------------|----------|
| `basic()` | Default settings | Quick start |
| `photoOnly()` | Photo mode only | Image documentation |
| `videoOnly()` | Video mode only | Video surveys |
| `highAccuracy()` | Requires GPS ≤10m | Precision mapping |
| `fieldSurvey()` | All metadata + grid | Field work |
| `qrScanner()` | QR code mode | Asset tracking |
| `highQuality()` | 4K, max quality | Professional use |
| `minimalUI()` | Hidden controls | Embedded use |
| `privacyFocused()` | Minimal metadata | Privacy apps |

### [Sample Resources](#Sample-Resources)

| Guide | Time | Best For |
|-------|------|----------|
| **[RUN_EXECUTABLE_SAMPLE.md](./RUN_EXECUTABLE_SAMPLE.md)** | 5 min | See all features immediately |
| **[QUICK_START_SAMPLE.md](./QUICK_START_SAMPLE.md)** | 5 min | First-time integration |
| **[HOW_TO_RUN_SAMPLE.md](./HOW_TO_RUN_SAMPLE.md)** | 10 min | Complete integration guide |
| **[SAMPLE_USAGE.md](./SAMPLE_USAGE.md)** | 15 min | Detailed usage examples |

## [Configuration API Reference](#Configuration-API-Reference)

`MapplsCameraViewController` provides a wide range of properties to customize the capture experience.

### [General Configuration](#General-Configuration)

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `minimumAccuracyMetres` | `Float` | `50.0` | Minimum GPS accuracy required to allow capture |
| `blockCaptureOnPoorAccuracy` | `Bool` | `false` | If true, prevents capture when accuracy is worse than threshold |
| `saveToDeviceGallery` | `Bool` | `true` | Automatically save captured media to the iOS Photo Library |
| `enablePinchToZoom` | `Bool` | `true` | Enable or disable the pinch-to-zoom gesture |
| `maxZoomFactor` | `Float` | `8.0` | Maximum zoom level allowed |

### [Button Visibility](#Button-Visibility)

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `isFlashButtonHidden` | `Bool` | `false` | Hide the flash toggle button |
| `isLocationPickerButtonHidden` | `Bool` | `false` | Hide the nearby places / location picker button |
| `isMuteButtonHidden` | `Bool` | `false` | Hide the audio mute button in video mode |
| `isGalleryButtonHidden` | `Bool` | `false` | Hide the gallery / album shortcut button |
| `isSwitchCameraButtonHidden` | `Bool` | `false` | Hide the front/rear camera switch button |
| `isQRScanModeHidden` | `Bool` | `false` | Hide the QR scan mode toggle |
| `isVideoModeEnable` | `Bool` | `false` | Disable video recording mode |
| `isPhotoModeEnable` | `Bool` | `false` | Disable photo capture mode |
| `allowModeSwitching` | `Bool` | `true` | Show/hide the mode selector (Photo/Video/QR) |

### [Overlay Content](#Overlay-Content)

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `showAddressOverlay` | `Bool` | `true` | Display reverse geocoded address on media |
| `showCoordinatesOverlay` | `Bool` | `true` | Display Latitude/Longitude on media |
| `showDateTimeOverlay` | `Bool` | `true` | Display capture timestamp on media |
| `showMapThumbnail` | `Bool` | `true` | Display a map preview of the location |
| `showElocationOverlay` | `Bool` | `true` | Display the Mappls PIN (eLoc) on media |
| `showQRCodeOverlay` | `Bool` | `true` | Display a QR code containing location info |
| `showAccuracyIndicator` | `Bool` | `true` | Show GPS accuracy value on the overlay |
| `showAltitudeOverlay` | `Bool` | `false` | Show altitude (elevation) on the overlay |
| `showCompassBearingOverlay` | `Bool` | `false` | Show compass heading on the overlay |
| `showMapplsLogo` | `Bool` | `true` | Show the Mappls watermark logo |
| `showGridLines` | `Bool` | `false` | Display 3x3 grid lines for composition |

### [UI Styling](#UI-Styling)

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `overlayPosition` | `Enum` | `.bottom` | Position of the metadata view (`.top` or `.bottom`) |
| `overlayOpacity` | `Float` | `0.8` | Background opacity of the metadata overlay (0.0 to 1.0) |
| `overlayBackgroundColour` | `UIColor`| `.white` | Background color of the metadata overlay |
| `overlayTextColour` | `UIColor`| `.black` | Color of the text in the metadata overlay |
| `overlayCornerRadius` | `Float` | `8.0` | Corner radius for the metadata overlay background |
| `mapThumbnailStyle` | `Enum` | `.standard` | Style of the map thumbnail (`.standard`, `.satellite`, `.hybrid`) |
| `brandingLogo` | `UIImage?` | `nil` | Custom logo image to display on the metadata overlay |

### [Media Settings](#Media-Settings)

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `cameraFacing` | `Enum` | `.rear` | Initial camera to use (`.front` or `.rear`) |
| `defaultMediaMode` | `Enum` | `.photo` | Initial capture mode (`.photo`, `.video`, `.qr`) |
| `imageOutputFormat` | `Enum` | `.jpeg` | Format for saved photos (`.jpeg` or `.png`) |
| `imageCompressionQuality`| `Float` | `0.92` | Compression quality for JPEG (0.0 to 1.0) |
| `videoResolution` | `Enum` | `.hd1080p` | Quality for video (`.hd720p`, `.hd1080p`, `.uhd4k`) |
| `timerDelay` | `Enum` | `.none` | Countdown delay (`.none`, `.threeSeconds`, `.tenSeconds`) |
| `maxVideoDuration` | `Int` | `0` | Maximum recording time in seconds (0 = unlimited) |
| `videoOverlayRefreshInterval`| `Int` | `5` | How often (in seconds) to update GPS info during video |

### [Advanced Settings](#Advanced-Settings)

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `addressLanguage` | `String` | `"en"` | Language for reverse geocoded addresses (e.g., "en", "hi") |

## [Data Models](#Data-Models)

### [MapplsCameraResult](#MapplsCameraResult)

The result object passed to delegate methods contains comprehensive metadata:

| Property | Type | Description |
| :--- | :--- | :--- |
| `mediaType` | `Enum` | `.image` or `.video` |
| `filePath` | `String` | Local path to the captured file |
| `latitude` | `Double` | Decimal latitude coordinate |
| `longitude` | `Double` | Decimal longitude coordinate |
| `formattedAddress` | `String` | Human-readable reverse geocoded address |
| `eloc` | `String` | Mappls unique identifier for the location |
| `timestampFormatted` | `String` | Formatted date and time string |
| `accuracyMetres` | `Float` | GPS horizontal accuracy at time of capture |
| `cameraFacing` | `Enum` | `.front` or `.rear` |
| `tamperHash` | `String` | A digital signature to verify media integrity |

## [Error Handling](#Error-Handling)

Implement the delegate method to handle potential issues:

```swift
func mapplsCamera(_ controller: MapplsCameraViewController, didFailWithError error: MapplsCameraError) {
    switch error {
    case .cameraPermissionDenied:
        // Handle no camera access
    case .locationPermissionDenied:
        // Handle no location access
    case .poorAccuracy:
        // GPS accuracy was below minimumAccuracyMetres threshold
    default:
        print("SDK Error: \(error.localizedDescription)")
    }
}
```

## [Additional Resources](#Additional-Resources)

- **API Configuration Guide:** [API_CONFIGURATION.md](./API_CONFIGURATION.md)
- **Dependencies Information:** [DEPENDENCIES.md](./DEPENDENCIES.md)
- **Integration Guide:** [INTEGRATION_GUIDE.md](./INTEGRATION_GUIDE.md)
- **Mappls API Console:** [https://auth.mappls.com/console/](https://auth.mappls.com/console/)

<br><br>

## Our many happy customers:

![](https://www.mapmyindia.com/api/img/logos1/PhonePe.png)![](https://www.mapmyindia.com/api/img/logos1/Arya-Omnitalk.png)![](https://www.mapmyindia.com/api/img/logos1/delhivery.png)![](https://www.mapmyindia.com/api/img/logos1/hdfc.png)![](https://www.mapmyindia.com/api/img/logos1/TVS.png)![](https://www.mapmyindia.com/api/img/logos1/Paytm.png)![](https://www.mapmyindia.com/api/img/logos1/FastTrackz.png)![](https://www.mapmyindia.com/api/img/logos1/ICICI-Pru.png)![](https://www.mapmyindia.com/api/img/logos1/LeanBox.png)![](https://www.mapmyindia.com/api/img/logos1/MFS.png)![](https://www.mapmyindia.com/api/img/logos1/TTSL.png)![](https://www.mapmyindia.com/api/img/logos1/Novire.png)![](https://www.mapmyindia.com/api/img/logos1/OLX.png)![](https://www.mapmyindia.com/api/img/logos1/sun-telematics.png)![](https://www.mapmyindia.com/api/img/logos1/Sensel.png)![](https://www.mapmyindia.com/api/img/logos1/TATA-MOTORS.png)![](https://www.mapmyindia.com/api/img/logos1/Wipro.png)![](https://www.mapmyindia.com/api/img/logos1/Xamarin.png)

<br>

For any queries and support, please contact:

[<img src="https://about.mappls.com/images/mappls-b-logo.svg" height="40"/> </p>](https://about.mappls.com/api/)

Email us at [apisupport@mappls.com](mailto:apisupport@mappls.com)

![](https://www.mapmyindia.com/api/img/icons/support.png)
[Support](https://about.mappls.com/contact/)
Need support? contact us!

<br></br>

[<p align="center"> <img src="https://www.mapmyindia.com/api/img/icons/stack-overflow.png"/> ](https://stackoverflow.com/questions/tagged/mappls-api)[![](https://www.mapmyindia.com/api/img/icons/blog.png)](https://about.mappls.com/blog/)[![](https://www.mapmyindia.com/api/img/icons/gethub.png)](https://github.com/mappls-api)[<img src="https://mmi-api-team.s3.ap-south-1.amazonaws.com/API-Team/npm-logo.one-third%5B1%5D.png" height="40"/> </p>](https://www.npmjs.com/org/mapmyindia) 

[<p align="center"> <img src="https://www.mapmyindia.com/june-newsletter/icon4.png"/> ](https://www.facebook.com/Mapplsofficial)[![](https://www.mapmyindia.com/june-newsletter/icon2.png)](https://twitter.com/mappls)[![](https://www.mapmyindia.com/newsletter/2017/aug/llinkedin.png)](https://www.linkedin.com/company/mappls/)[![](https://www.mapmyindia.com/june-newsletter/icon3.png)](https://www.youtube.com/channel/UCAWvWsh-dZLLeUU7_J9HiOA)

<div align="center">@ Copyright 2025 CE Info Systems Pvt. Ltd. All Rights Reserved.</div>

<div align="center"> <a href="https://about.mappls.com/api/terms-&-conditions">Terms & Conditions</a> | <a href="https://www.mappls.com/about/privacy-policy">Privacy Policy</a> | <a href="https://www.mappls.com/pdf/mappls-sustainability-policy-healt-labour-rules-supplir-sustainability.pdf">Supplier Sustainability Policy</a> | <a href="https://www.mappls.com/pdf/Health-Safety-Management.pdf">Health & Safety Policy</a> | <a href="https://www.mappls.com/pdf/Environment-Sustainability-Policy-CSR-Report.pdf">Environmental Policy & CSR Report</a>

<div align="center">Customer Care: +91-9999333223</div>
