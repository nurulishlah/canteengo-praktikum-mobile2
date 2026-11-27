# GeoCamera — Praktikum 7–9

A separate teaching app based on the ingested Notion exports `07-extracted.md`, `08-extracted.md`, and `09-extracted.md` (Praktikum 7, 8 and 9). These are source excerpts in the session cache, not bundled course materials. Git history has a generated baseline and one commit per lesson.

## Run and verify

With Flutter 3.50.1 and Dart 3.14.0:

```sh
flutter pub get
flutter analyze
flutter test
flutter run                 # Android/iOS device
flutter build apk --debug
flutter build appbundle
```

On a real device, allow camera and while-in-use location, capture a photo, verify coordinates, tap the image and return from Hero preview. Also check cancellation, GPS disabled, denied/permanently denied permission, and retry after a successful capture. No device was available for these native checks; the widget test checks initial UI only. The built web target is a compile check, not a supported end-to-end target: the course uses `dart:io`/`Image.file`, which does not render picker images on web. The web build's Wasm dry run reports legacy `dart:html` in the pinned geolocator plugin.

## Release signing (not configured)

No key or credentials are included. `android/key.properties`, `*.jks`, and `*.keystore` are ignored. The Kotlin Gradle configuration reads the four properties `storeFile`, `storePassword`, `keyAlias`, and `keyPassword` from a locally supplied `android/key.properties`; use an absolute keystore path. Protect both files outside version control, choose a unique application ID, and configure your own upload key before distribution. Missing properties do not fall back to a debug signing key: a bundle built without the file is **unsigned**, not Play-ready. Signing, install, Play upload, and real-device integration remain unverified. An AAB cannot be directly installed like an APK; use a signed release APK or bundletool for device testing.

## Source fidelity and deviations

- Lesson 7 camera/GPS flow, quality 50, location errors, preview and initial labels follow the material. Android coarse/fine location and iOS camera/photo/while-in-use descriptions are set. Android CAMERA is deliberately not declared: image_picker invokes an external camera activity, and declaring CAMERA without requesting runtime permission can break that flow. Actual device permission behavior is unverified.
- Lesson 8 uses AnimatedOpacity, AnimatedScale and matching `foto_hasil` Hero tags. Unlike the material's literal snippet, the placeholder remains visible and a previous successful photo is restored if a new capture is cancelled or fails; async callbacks check `mounted`. Concurrent capture is disabled during loading. The location error replaces the old coordinates on a failed attempt, as in lesson 7.
- Lesson 9 adds the module's initial widget test, Geo Cam Android label, launcher-icons setup, and an original simple camera icon because no logo was supplied. Gradle is Kotlin DSL, not the module's Groovy snippet. Optional challenge features (Maps/date, slide-up location and SpinKit) are not implemented.
- Android debug APK and unsigned release bundle built locally; native camera, GPS, signing, iOS build, and real-device interaction have not been verified. Generated app ID `com.example.geocamera_app` is for practice only.
