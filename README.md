<!-- Copyright 2019 The FlutterCandies author. All rights reserved.
Use of this source code is governed by an Apache license
that can be found in the LICENSE file. -->

# Flutter WeChat Camera Picker

[![pub package](https://img.shields.io/pub/v/wechat_camera_picker?logo=dart&label=stable&style=flat-square)](https://pub.dev/packages/wechat_camera_picker)
[![pub package](https://img.shields.io/pub/v/wechat_camera_picker?color=42a012&include_prereleases&label=dev&logo=dart&style=flat-square)](https://pub.dev/packages/wechat_camera_picker)
[![CodeFactor](https://img.shields.io/codefactor/grade/github/fluttercandies/flutter_wechat_camera_picker?logo=codefactor&logoColor=%23ffffff&style=flat-square)](https://www.codefactor.io/repository/github/fluttercandies/flutter_wechat_camera_picker)

[![Build status](https://img.shields.io/github/actions/workflow/status/fluttercandies/flutter_wechat_camera_picker/runnable.yml?branch=main&label=CI&logo=github&style=flat-square)](https://github.com/fluttercandies/flutter_wechat_camera_picker/actions/workflows/runnable.yml)
[![GitHub license](https://img.shields.io/github/license/fluttercandies/flutter_wechat_camera_picker?style=flat-square)](https://github.com/fluttercandies/flutter_wechat_camera_picker/blob/master/LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/fluttercandies/flutter_wechat_camera_picker?logo=github&style=flat-square)](https://github.com/fluttercandies/flutter_wechat_camera_picker/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/fluttercandies/flutter_wechat_camera_picker?logo=github&style=flat-square)](https://github.com/fluttercandies/flutter_wechat_camera_picker/network)

<a href="https://qm.qq.com/q/ZyJbSVjfSU"><img src="https://img.shields.io/badge/dynamic/yaml?url=https%3A%2F%2Fraw.githubusercontent.com%2Ffluttercandies%2F.github%2Frefs%2Fheads%2Fmain%2Fdata.yml&query=%24.qq_group_number&label=QQ%E7%BE%A4&logo=qq&style=flat&color=1DACE8" /></a>

Language: English | [中文](README-ZH.md)

A **camera picker** for Flutter projects based on WeChat's UI,
which is also a separate runnable extension to the
[wechat_assets_picker][wechat_assets_picker pub].

The current WeChat version that UI is based on: `8.0.49`.
UI designs will be updated at any time following the WeChat update.

See the [Migration Guide][] to learn how to migrate between breaking changes.

## Versions compatibility

The package only guarantees that it will work on **the stable version of Flutter**.
We won't update it in real-time to align with other channels of Flutter.

|        | 3.3.0 | 3.16.0 | 3.22.0 | 3.44.0 |
|--------|:-----:|:------:|:------:|:------:|
| 5.0.0+ |   ❌   |   ❌    |   ❌    |   ✅    |
| 4.4.0+ |   ❌   |   ✅    |   ✅    |   ❌    |
| 4.2.0+ |   ❌   |   ✅    |   ❌    |   ❌    |
| 4.0.0+ |   ✅   |   ❌    |   ❌    |   ❌    |

## Package credits

The package is built from these wonderful packages.

| Name                               | Features                                          |
|:-----------------------------------|:--------------------------------------------------|
| [photo_manager][photo_manager pub] | The basic abstractions and management for assets. |
| [camera][camera pub]               | Captures images and videos.                       |
| [video_player][video_player pub]   | Plays videos and audios correspondingly.          |

Their implementation should be relatively stable in the package.
If you've found any issues related to them when using the picker,
submit issues to our issue tracker first.

<details>
  <summary>Table of content</summary>

<!-- TOC -->
* [Flutter WeChat Camera Picker](#flutter-wechat-camera-picker)
  * [Versions compatibility](#versions-compatibility)
  * [Package credits](#package-credits)
  * [Features ✨](#features-)
  * [Screenshots 📸](#screenshots-)
  * [READ THIS FIRST ‼️](#read-this-first-)
  * [Preparing for use 🍭](#preparing-for-use-)
    * [Setup](#setup)
      * [Notes 📝](#notes-)
  * [Usage 📖](#usage-)
    * [Localizations](#localizations)
    * [Simple usage](#simple-usage)
    * [With configurations](#with-configurations)
    * [Using custom `State`s](#using-custom-states)
  * [Frequently asked question 💭](#frequently-asked-question-)
    * [Why the orientation behavior is strange on iOS?](#why-the-orientation-behavior-is-strange-on-ios)
  * [Contributors ✨](#contributors-)
<!-- TOC -->
</details>

## Features ✨

- ♿ Complete a11y support with _TalkBack_ and _VoiceOver_
- ♻️ Fully implementable with `State`s override
- 🎏 Fully customizable theme based on `ThemeData`
- 💚 Completely WeChat style (even more)
- ⚡️ Adjustable performance with different configurations
- 📷 Picture capturing support
- 🎥 Video recording support
  - ⏱ Duration limitation support
  - 🔍 Scale when recording support
- ☀️ Exposure adjust support
- 🔍️ Scale with pinch support
- 💱 i18n support
  - ⏪ RTL language support
- 🖾 Foreground custom widget builder support
- 🕹️ Intercept saving with a custom process

## Screenshots 📸

| ![1](screenshots/README_1.jpg) | ![2](screenshots/README_2.jpg) | ![3](screenshots/README_3.jpg) | ![4](screenshots/README_4.jpg) | ![5](screenshots/README_5.jpg) |
|--------------------------------|--------------------------------|--------------------------------|--------------------------------|--------------------------------|

## READ THIS FIRST ‼️

Be aware of the below notices before you start anything:
- Due to understanding the differences and limitations of a single document,
  documents will not cover all the contents.
  If you find nothing related to your expected features and cannot understand about concepts,
  run the example project and check every option first.
  It has covered 90% of regular requests with the package.
- The package deeply integrates with the [photo_manager][photo_manager pub] plugin,
  make sure you understand these two concepts as much as possible:
  - Asset (photos/videos/audio) - [`AssetEntity`](https://pub.dev/documentation/photo_manager/latest/photo_manager/AssetEntity-class.html)
  - Assets collection (albums/libraries) - [`AssetPathEntity`](https://pub.dev/documentation/photo_manager/latest/photo_manager/AssetPathEntity-class.html)

When you have questions about related APIs and behaviors,
check [photo_manager's API docs][] for more details.

Most usages are detailed and covered by the [example](example).
Please walk through the [example](example) carefully
before you have any questions.

## Preparing for use 🍭

If you got a `resolve conflict` error when running `flutter pub get`,
please use `dependency_overrides` to fix it.

### Setup

Run `flutter pub add wechat_camera_picker`,
or add `wechat_camera_picker` to `pubspec.yaml` dependencies manually.
```yaml
dependencies:
  wechat_camera_picker: ^latest_version
```

The latest **stable** version is:
[![pub package](https://img.shields.io/pub/v/wechat_camera_picker?logo=dart&label=stable&style=flat-square)](https://pub.dev/packages/wechat_camera_picker)

The latest **dev** version is:
[![pub package](https://img.shields.io/pub/v/wechat_camera_picker?color=9d00ff&include_prereleases&label=dev&logo=dart&style=flat-square)](https://pub.dev/packages/wechat_camera_picker)

Follow these detailed setup guide before runs:
- [wechat_assets_picker#preparing-for-use](https://github.com/fluttercandies/flutter_wechat_assets_picker#preparing-for-use-)
- [camera#setup](https://pub.dev/packages/camera#setup)

#### Notes 📝

1. When using `NSPhotoLibraryAddUsageDescription` on iOS,
   it requires using `onEntitySaving` or `onXFileCaptured` to handle the captured file,
   an `AssetEntity` is not available in this circumstance,
   obtaining that asset with its ID will lead to a crash.

Then import the package in your code:
```dart
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
```

## Usage 📖

### Localizations

When you're picking assets, the package will obtain the `Locale?`
from your `BuildContext`, and return the corresponding text delegate
of the current language.
Make sure you have a valid `Locale` in your widget tree that can be accessed
from the `BuildContext`. **Otherwise, the default Chinese delegate will be used.**

Embedded text delegates languages are:
* 简体中文 (default)
* English
* Tiếng Việt

If you want to use a custom/fixed text delegate, pass it through the
`CameraPickerConfig.textDelegate`.

### Simple usage

```dart
final AssetEntity? entity = await CameraPicker.pickFromCamera(context);
```

### With configurations

Use `CameraPickerConfig` for more picking behaviors.

```dart
final AssetEntity? entity = await CameraPicker.pickFromCamera(
  context,
  pickerConfig: const CameraPickerConfig(),
);
```

Fields in `CameraPickerConfig`:

| Name                          | Type                          | Description                                                                                           | Default Value                              |
|-------------------------------|-------------------------------|-------------------------------------------------------------------------------------------------------|--------------------------------------------|
| enableRecording               | `bool`                        | Whether the picker can record video.                                                                  | `false`                                    |
| onlyEnableRecording           | `bool`                        | Whether the picker can only record video. Only available when `enableRecording` is `true `.           | `false`                                    |
| enableTapRecording            | `bool`                        | Whether allow the record can start with single tap. Only available when `enableRecording` is `true `. | `false`                                    |
| enableAudio                   | `bool`                        | Whether Whether the picker should record audio. Only available with recording.                        | `true`                                     |
| enableSetExposure             | `bool`                        | Whether users can set the exposure point by tapping.                                                  | `true`                                     |
| enableExposureControlOnPoint  | `bool`                        | Whether users can adjust exposure according to the set point.                                         | `true`                                     |
| enablePinchToZoom             | `bool`                        | Whether users can zoom the camera by pinch.                                                           | `true`                                     |
| enablePullToZoomInRecord      | `bool`                        | Whether users can zoom by pulling up when recording video.                                            | `true`                                     |
| enableScaledPreview           | `bool`                        | Whether the camera preview should be scaled during captures.                                          | `false`                                    |
| shouldDeletePreviewFile       | `bool`                        | Whether the preview file will be delete when pop.                                                     | `false`                                    |
| shouldAutoPreviewVideo        | `bool`                        | Whether the video should be played instantly in the preview.                                          | `true`                                     |
| maximumRecordingDuration      | `Duration?`                   | The maximum duration of the video recording process.                                                  | `const Duration(seconds: 15)`              |
| minimumRecordingDuration      | `Duration`                    | The minimum duration of the video recording process.                                                  | `const Duration(seconds: 1)`               |
| theme                         | `ThemeData?`                  | Theme data for the picker.                                                                            | `CameraPicker.themeData(wechatThemeColor)` |
| textDelegate                  | `CameraPickerTextDelegate?`   | Text delegate that controls text in widgets.                                                          | `CameraPickerTextDelegate`                 |
| resolutionPreset              | `ResolutionPreset`            | Present resolution for the camera.                                                                    | `ResolutionPreset.ultraHigh`               |
| cameraQuarterTurns            | `int`                         | The number of clockwise quarter turns the camera view should be rotated.                              | `0`                                        |
| imageFormatGroup              | `ImageFormatGroup`            | Describes the output of the raw image format.                                                         | `ImageFormatGroup.unknown`                 |
| preferredLensDirection        | `CameraLensDirection`         | Which lens direction is preferred when first using the camera.                                        | `CameraLensDirection.back`                 |
| lockCaptureOrientation        | `DeviceOrientation?`          | Whether the camera should be locked to the specific orientation during captures.                      | null                                       |
| foregroundBuilder             | `ForegroundBuilder?`          | The foreground widget builder which will cover the whole camera preview.                              | null                                       |
| previewTransformBuilder       | `PreviewTransformBuilder?`    | The widget builder which will transform the camera preview.                                           | null                                       |
| previewVideoViewType          | `VideoViewType`               | The type of preview video view to be used.                                                            | `VideoViewType.texture`                    |
| onEntitySaving                | `EntitySaveCallback?`         | The callback type define for saving entity in the viewer.                                             | null                                       |
| onError                       | `CameraErrorHandler?`         | The error handler when any error occurred during the picking process.                                 | null                                       |
| onXFileCaptured               | `XFileCapturedCallback?`      | The callback type definition when the XFile is captured by the camera.                                | null                                       |
| onMinimumRecordDurationNotMet | `VoidCallback?`               | The callback when the recording is not met the minimum recording duration.                            | null                                       |
| onPickConfirmed               | `void Function(AssetEntity)?` | The callback when picture is taken or video is confirmed.                                             | null                                       |
| permissionRequestOption       | `PermissionRequestOption?`    | The permission request option when saving the captured file using the `photo_manager` package.        | null                                       |

### Using custom `State`s

All user interfaces can be customized through custom `State`s, including:
- `CameraPickerState`
- `CameraPickerViewerState`

After overriding `State`s, pass them through the picking method, more specifically:
- `CameraPicker.pickFromCamera(createPickerState: () => CustomCameraPickerState());`
- `CameraPickerViewer.pushToViewer(..., createViewerState: () => CustomCameraPickerViewerState());`

## Frequently asked question 💭

### Why the orientation behavior is strange on iOS?

Currently, the preview is not correctly synced on the iOS.
You can find more details in this issue:
https://github.com/flutter/flutter/issues/89216 .
Other than that, please submit issues to describe your question.

## Contributors ✨

Thanks goes to these wonderful people ([emoji key](https://allcontributors.org/docs/en/emoji-key)):
<!-- ALL-CONTRIBUTORS-LIST:START - Do not remove or modify this section -->
<!-- prettier-ignore-start -->
<!-- markdownlint-disable -->
<table>
  <tbody>
    <tr>
      <td align="center" valign="top" width="14.28%"><a href="https://blog.alexv525.com"><img src="https://avatars1.githubusercontent.com/u/15884415?v=4?s=50" width="50px;" alt="Alex Li"/><br /><sub><b>Alex Li</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=AlexV525" title="Code">💻</a> <a href="#design-AlexV525" title="Design">🎨</a> <a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=AlexV525" title="Documentation">📖</a> <a href="#example-AlexV525" title="Examples">💡</a> <a href="#ideas-AlexV525" title="Ideas, Planning, & Feedback">🤔</a> <a href="#maintenance-AlexV525" title="Maintenance">🚧</a> <a href="#question-AlexV525" title="Answering Questions">💬</a> <a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/pulls?q=is%3Apr+reviewed-by%3AAlexV525" title="Reviewed Pull Requests">👀</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://www.kikt.top"><img src="https://avatars0.githubusercontent.com/u/14145407?v=4?s=50" width="50px;" alt="Caijinglong"/><br /><sub><b>Caijinglong</b></sub></a><br /><a href="#example-CaiJingLong" title="Examples">💡</a> <a href="#ideas-CaiJingLong" title="Ideas, Planning, & Feedback">🤔</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/LaelLuo"><img src="https://avatars3.githubusercontent.com/u/26056971?v=4?s=50" width="50px;" alt="Lael"/><br /><sub><b>Lael</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=LaelLuo" title="Documentation">📖</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/mjl0602"><img src="https://avatars1.githubusercontent.com/u/32868496?v=4?s=50" width="50px;" alt="mjl0602"/><br /><sub><b>mjl0602</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=mjl0602" title="Code">💻</a> <a href="#ideas-mjl0602" title="Ideas, Planning, & Feedback">🤔</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/siyukok"><img src="https://avatars0.githubusercontent.com/u/21030561?v=4?s=50" width="50px;" alt="AliasWang"/><br /><sub><b>AliasWang</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=siyukok" title="Code">💻</a> <a href="#ideas-siyukok" title="Ideas, Planning, & Feedback">🤔</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/leftcoding"><img src="https://avatars.githubusercontent.com/u/7122926?v=4?s=50" width="50px;" alt="leftcoding"/><br /><sub><b>leftcoding</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/issues?q=author%3Aleftcoding" title="Bug reports">🐛</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/TheVinhLuong"><img src="https://avatars.githubusercontent.com/u/20371879?v=4?s=50" width="50px;" alt="Luong The Vinh"/><br /><sub><b>Luong The Vinh</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=TheVinhLuong" title="Code">💻</a></td>
    </tr>
    <tr>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/luomo-pro"><img src="https://avatars.githubusercontent.com/u/41097395?v=4?s=50" width="50px;" alt="luomo-pro"/><br /><sub><b>luomo-pro</b></sub></a><br /><a href="#a11y-luomo-pro" title="Accessibility">️️️️♿️</a> <a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/issues?q=author%3Aluomo-pro" title="Bug reports">🐛</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/ZhuBoao"><img src="https://avatars.githubusercontent.com/u/17305573?v=4?s=50" width="50px;" alt="LeonardoZhu"/><br /><sub><b>LeonardoZhu</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=ZhuBoao" title="Code">💻</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://www.linkedin.com/in/loinp"><img src="https://avatars.githubusercontent.com/u/34020090?v=4?s=50" width="50px;" alt="Nguyen Phuc Loi"/><br /><sub><b>Nguyen Phuc Loi</b></sub></a><br /><a href="#translation-nploi" title="Translation">🌍</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://amoshk.top"><img src="https://avatars.githubusercontent.com/u/32262985?v=4?s=50" width="50px;" alt="Amos"/><br /><sub><b>Amos</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/issues?q=author%3AAmosHuKe" title="Bug reports">🐛</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/yujune"><img src="https://avatars.githubusercontent.com/u/56582497?v=4?s=50" width="50px;" alt="Tee Yu June"/><br /><sub><b>Tee Yu June</b></sub></a><br /><a href="https://github.com/fluttercandies/flutter_wechat_camera_picker/commits?author=yujune" title="Code">💻</a></td>
    </tr>
  </tbody>
</table>

<!-- markdownlint-restore -->
<!-- prettier-ignore-end -->

<!-- ALL-CONTRIBUTORS-LIST:END -->
This project follows the [all-contributors](https://github.com/all-contributors/all-contributors) specification. Contributions of any kind are welcome!

[wechat_assets_picker pub]: https://pub.dev/packages/wechat_assets_picker
[photo_manager pub]: https://pub.dev/packages/photo_manager
[camera pub]: https://pub.dev/packages/camera
[video_player pub]: https://pub.dev/packages/video_player
[Migration Guide]: https://github.com/fluttercandies/flutter_wechat_camera_picker/blob/main/guides/migration_guide.md
[photo_manager's API docs]: https://pub.dev/documentation/photo_manager/latest/
