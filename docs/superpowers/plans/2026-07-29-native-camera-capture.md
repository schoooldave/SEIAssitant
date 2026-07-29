# Native Camera Capture Implementation Plan

**Goal:** Replace the administrator demo's simulated capture button with a native iPhone camera flow and local sample persistence.

**Architecture:** `CaptureTrainingView` owns the capture task state. A small `CameraCaptureView` wraps `UIImagePickerController` for the MVP. Captured images are written to the app Documents directory and the task counter is incremented only after a successful save.

**Tech Stack:** SwiftUI, UIKit bridge, AVFoundation camera permission, iOS 17.

### Task 1: Camera permission and picker bridge

**Files:**
- Modify: `SEIAdminDemo/Features/Admin/CreateCollectionTaskView.swift`
- Modify: `SEIAdminDemo.xcodeproj/project.pbxproj`

- [ ] Add a SwiftUI camera sheet backed by `UIImagePickerController`.
- [ ] Add the camera usage description to the app build settings.

### Task 2: Local sample persistence

**Files:**
- Create: `SEIAdminDemo/Core/TrainingSampleStore.swift`
- Modify: `SEIAdminDemo/Features/Admin/CreateCollectionTaskView.swift`

- [ ] Save each captured image as a timestamped JPEG in Documents/TrainingSamples.
- [ ] Show a user-facing error when saving fails.
- [ ] Increment progress only after the file write succeeds.

### Task 3: Verification

- [ ] Build the Xcode project for the iOS Simulator SDK with signing disabled.
- [ ] Run the existing Swift package tests.
- [ ] Commit the camera implementation and push it to the configured GitHub remote when network access permits.
