# Changelog

## 1.0.2 - 16 Dec 2026

- Captured photos and videos now carry the selected Mappls PIN, the correct camera (front or rear), address fields and the capture time.
- `filePath` in `MapplsCameraResult` points to a file that still exists after the callback. With `saveToDeviceGallery` off, the file is still written, with its metadata.
- `tamperHash` is the SHA-256 of the saved file.
- The address and PIN update as the device moves, and a failed lookup no longer blocks capture permanently.
- New error cases: `cameraUnavailable`. Camera and location permission denials are now reported.
- `didUpdateLocation`, `didLoadNearbyPINs` and `didSnapImage` are optional delegate methods.
- `qrCodeContent`, `captureCountLimit`, `minimumAccuracyMetres` and `blockCaptureOnPoorAccuracy` now work.
- Photos are encoded once, with EXIF, IPTC and `mappls:` XMP written in a single pass. PNG output now includes the XMP.
- Video recording composites the overlay on a background queue, and pausing removes the paused time from the file.
- The package declares its Mappls dependencies (MapplsAPICore, MapplsAPIKit, MapplsMap), so apps no longer need to add them separately.

## 1.0.0 - 2025-06-06

- Initial release with geotagged photo and video capture.
