# MapplsCamera iOS SDK: What It Does

This describes the SDK as the code actually behaves (commit `8c176fd`). Where the README and the code disagree, this document follows the code. The disagreements are listed in `CODE_REVIEW.md`.

## Purpose

MapplsCamera is a drop-in `UIViewController` (`MapplsCameraViewController`). It captures photos and videos with a live location overlay burned into the pixels (address, coordinates, timestamp, map thumbnail, Mappls PIN or "eLoc", QR code, accuracy, altitude, bearing). It also writes the same location data into the file metadata. A host app presents the controller and receives results through a delegate.

It also provides a QR scanner mode and an in-app gallery of the media it captured.

## Platform and dependencies

| Item | Value |
| :-- | :-- |
| Language | Swift, UIKit |
| Mappls packages | `MapplsAPICore` 2.1.6, `MapplsAPIKit` 3.0.10, `MapplsMap` 7.0.1 (from `Package.resolved`) |
| Apple frameworks | AVFoundation, Photos, ImageIO, CoreLocation, CoreImage, Vision, CallKit |
| Deployment target | Framework target: iOS 13.0. Sample app and project settings: 15.6 and 26.1. |
| Version | 1.0.3. `MARKETING_VERSION` and `MapplsMetadataWriter.sdkVersion` must match; the release build checks this |

The host app must configure Mappls credentials through `MapplsAPICore`. The SDK has no initialisation call of its own.

## Source layout (`MapplsCamera/MapplsCamera/GPSMapCamera/`)

| File | Lines | Role |
| :-- | --: | :-- |
| `MapplsCameraViewController.swift` | 3164 | Public entry point. Holds the config properties, camera UI, capture logic, location and geocoding, delegate callbacks. Does most of the work. |
| `GPSView.swift` | 954 | `GPSView` (the overlay card), `BottomView` (shutter, mode tabs, gallery thumbnail, timer), `QRView` (scanner frame). |
| `MapplsMetadataWriter.swift` | 723 | `MapplsCameraResult` model and the writer for EXIF, XMP, IPTC (images) and QuickTime metadata (video). |
| `GalleryViewController.swift` | 462 | Pager over the SDK's photo album. Share button runs OCR on the image to find the Mappls URL. |
| `MapplsCameraSessionCoordinator.swift` | 303 | Builds and runs the `AVCaptureSession`: inputs, outputs, preview layer, camera switch, format selection. |
| `CustomVideoCapture.swift` | 284 | `AVAssetWriter` pipeline that composites the overlay onto each video frame and writes HEVC/AAC to MP4. |
| `MapplsQRModeController.swift` | 284 | QR mode UI and layout, plus "upload a QR image" from the photo library. |
| `NearbyPlacesVC.swift` | 192 | Bottom sheet listing nearby Mappls PINs for manual selection. |
| `MapplsAlbumStore.swift` | 133 | PhotoKit wrapper for the "Mappls Camera" album. |
| `MapplsCameraDelegate.swift` | 92 | `MapplsCameraDelegate` protocol, `MapplsCameraError`, `MapplsNearbyPIN`. |
| `HelperFunctions.swift`, `Enums.swift`, `Extensions.swift`, `MapplsPinAPIModels.swift` | small | Helpers, public enums, UIKit extensions, an unused Codable model. |

`MapplsCameraSample/` is a sample host app. It also contains two Mappls license files (`*.conf`, `*.olf`).

## How a capture works

**Location and address**
1. A hidden `MapplsMapView` (the thumbnail in the overlay) tracks the user location. Its `didUpdate userLocation` callback is the SDK's only location source. The SDK does not use `CLLocationManager` itself.
2. On the first fix, and again when the user moves more than 15 m, the SDK calls Mappls `MapplsRevgeocodeNearbyManager` (radius `nearbyPINSearchRadius`, count `maxNearbyPINResults`).
3. The first result becomes `placeMark`: the Mappls PIN, address and place name. The overlay, the QR code and the result metadata all read from it. The shutter stays disabled until this call succeeds.

**Photo**
1. `AVCapturePhotoOutput` captures a JPEG, with flash set to off or auto. "On" is done by briefly turning the torch on.
2. The overlay is a screenshot of `GPSView` (`drawHierarchy`). It is drawn on the photo along with `headerText`.
3. The image is re-encoded as JPEG or PNG. `MapplsMetadataWriter.embedImageMetadata` adds:
   - EXIF GPS: lat, lon, altitude, UTC date and time, bearing, horizontal error.
   - TIFF make and model, and EXIF original date.
   - IPTC city, state, country, sub-location, caption (the address) and creation date.
   - An XMP packet in the `mappls:` namespace (`https://mappls.com/xmp/1.0/`) with the PIN, URL, address, accuracy and SDK version.
4. If `saveToDeviceGallery` is true, the file goes to the "Mappls Camera" album through PhotoKit with metadata intact. Then `didCaptureImage` fires.

**Video**
1. A countdown runs first if `timerDelay` is set.
2. Frames from `AVCaptureVideoDataOutput` go to `CustomVideoCapture.appendWithEdit`. For each frame it renders a `UIImageView` containing the camera frame, the latest map and overlay snapshot, the Mappls logo and the header text. It then writes that image into an `AVAssetWriter` (HEVC video, mono AAC audio, MP4).
3. The overlay text is refreshed every `videoOverlayRefreshInterval` seconds (minimum 2). Recording stops at `maxVideoDuration`, on backgrounding, or on a call or audio interruption.
4. Container metadata is written once, at the start: ISO 6709 location, creation date, make, model and a JSON blob (`mappls` key) in the QuickTime description item.
5. On stop, the file is saved to the album (if enabled) and `didRecordVideo` fires.

**QR mode**
- Rear camera only, using `AVCaptureMetadataOutput`.
- Scans live or from a photo-library image (`CIDetector`).
- URLs that contain "mappls" or "mapmyindia" stop the capture session. Other URLs are shown in a pill that opens the URL when tapped.

## Public API

Create `MapplsCameraViewController`, set `cameraDelegate` and the config properties, then present it. The properties are read when the view loads. Changing them later has an effect only where `applyUIConfigurations()` is called again.

**Delegate (`MapplsCameraDelegate`, @objc, all methods required):**
`didCaptureImage`, `didRecordVideo`, `mapplsCameraDidCancel`, `didFailWithError`, `didUpdateLocation`, `didLoadNearbyPINs`, `didSnapImage(_viewController:image:)`.

**Result (`MapplsCameraResult`):** media type, `filePath`, lat, lon, altitude, accuracy, location source, eloc, address, address components, epoch ms and formatted timestamp, bearing, camera facing, SDK version, device make and model, video duration, speed, `tamperHash`.

**Configuration properties.** Defaults below come from the code, not the README.

| Group | Properties (default) |
| :-- | :-- |
| Accuracy | `minimumAccuracyMetres` (50), `blockCaptureOnPoorAccuracy` (false) |
| Buttons and modes | `isFlashButtonHidden`, `isLocationPickerButtonHidden`, `isMuteButtonHidden`, `isGalleryButtonHidden`, `isSwitchCameraButtonHidden`, `isQRScanModeHidden` (all false), `isVideoModeEnable` (true), `isPhotoModeEnable` (true), `allowModeSwitching` (true) |
| Overlay content | `showAddressOverlay`, `showCoordinatesOverlay`, `showDateTimeOverlay`, `showMapThumbnail`, `showElocationOverlay`, `showBearingOverlay`, `showQRCodeOverlay`, `showMapplsLogo`, `showAccuracyIndicator` (all true), `showAltitudeOverlay` (false), `showGridLines` (false) |
| Overlay style | `overlayPosition` (.bottom), `overlayOpacity` (0.8), `overlayBackgroundColour` (white), `overlayTextColour` (black), `overlayCornerRadius` (8), `overlayFont`, `brandingLogo`, `mapStyle` ("standard_day"), `compassBackgroundOpacity` (0.7), `headerText` |
| Capture | `cameraFacing` (.rear), `defaultMediaMode` (.photo), `imageOutputFormat` (.jpeg), `imageCompressionQuality` (0.92), `videoResolution` (.hd1080p), `timerDelay` (.none), `maxVideoDuration` (0 = unlimited), `videoOverlayRefreshInterval` (5), `saveToDeviceGallery` (true) |
| Zoom | `enablePinchToZoom` (true), `maxZoomFactor` (5.0), `defaultZoomFactor` (1.0) |
| Nearby PINs | `enableNearbyPINSelection` (false), `nearbyPINSearchRadius` (1000 m), `maxNearbyPINResults` (10), `addressLanguage` ("en") |
| Declared but not implemented | `enableWatermarkProtection`, `qrCodeContent`, `allowCameraRollImport`, `enableSilentCapture`, `captureCountLimit`, `customWatermarkText`. See the review. |

**Read-only state:** `lastCapturedResult`, `lastLocation`, `lastEloc`, `lastFormattedAddress`.

## Permissions the host app needs

`NSCameraUsageDescription`, `NSMicrophoneUsageDescription`, `NSLocationWhenInUseUsageDescription`, `NSPhotoLibraryUsageDescription`, `NSPhotoLibraryAddUsageDescription`. The SDK does not request camera or location permission itself, and it does not report denials. See the review.

## Network use

Each reverse-geocode call goes to Mappls through `MapplsAPIKit`. The SDK needs a network connection to enable the shutter, plus Mappls credentials. The map thumbnail also loads map tiles from Mappls.
