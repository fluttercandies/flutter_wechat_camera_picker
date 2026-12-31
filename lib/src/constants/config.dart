// Copyright 2019 The FlutterCandies author. All rights reserved.
// Use of this source code is governed by an Apache license that can be found
// in the LICENSE file.

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:video_player/video_player.dart' show VideoViewType;

import '../delegates/camera_picker_text_delegate.dart';
import 'type_defs.dart';

/// {@template wechat_camera_picker.CameraPickerConfig}
/// Configurations for the [CameraPicker].
/// [CameraPicker] 的配置项
/// {@endtemplate}
final class CameraPickerConfig {
  const CameraPickerConfig({
    this.enableRecording = false,
    this.onlyEnableRecording = false,
    this.enableTapRecording = false,
    this.enableAudio = true,
    this.enableSetExposure = true,
    this.enableExposureControlOnPoint = true,
    this.enablePinchToZoom = true,
    this.enablePullToZoomInRecord = true,
    this.enableScaledPreview = false,
    this.shouldDeletePreviewFile = false,
    this.shouldAutoPreviewVideo = true,
    this.maximumRecordingDuration = const Duration(seconds: 15),
    this.minimumRecordingDuration = const Duration(seconds: 1),
    this.theme,
    this.textDelegate,
    this.cameraQuarterTurns = 0,
    this.resolutionPreset = ResolutionPreset.ultraHigh,
    this.imageFormatGroup = ImageFormatGroup.unknown,
    this.preferredLensDirection = CameraLensDirection.back,
    this.preferredFlashMode = FlashMode.off,
    this.lockCaptureOrientation,
    this.foregroundBuilder,
    this.previewTransformBuilder,
    this.previewVideoViewType = VideoViewType.textureView,
    this.onEntitySaving,
    this.onError,
    this.onXFileCaptured,
    this.onMinimumRecordDurationNotMet,
    this.onPickConfirmed,
    this.permissionRequestOption,
    this.systemOverlayStyle,
  }) : assert(
          enableRecording == true || onlyEnableRecording != true,
          'Recording mode error.',
        );

  /// Whether the picker can record video.
  /// 选择器是否可以录像
  final bool enableRecording;

  /// Whether the picker can record video only.
  /// 选择器是否只可以录像
  final bool onlyEnableRecording;

  /// Whether allow the record can start with single tap.
  /// 选择器是否可以单击录像
  ///
  /// It only works when [onlyEnableRecording] is true.
  /// 仅在 [onlyEnableRecording] 为 true 时生效。
  final bool enableTapRecording;

  /// Whether the picker should record audio.
  /// 选择器录像时是否需要录制声音
  final bool enableAudio;

  /// Whether users can set the exposure point by tapping.
  /// 用户是否可以在界面上通过点击设定曝光点
  final bool enableSetExposure;

  /// Whether users can adjust exposure according to the set point.
  /// 用户是否可以根据已经设置的曝光点调节曝光度
  final bool enableExposureControlOnPoint;

  /// Whether users can zoom the camera by pinch.
  /// 用户是否可以在界面上双指缩放相机对焦
  final bool enablePinchToZoom;

  /// Whether users can zoom by pulling up when recording video.
  /// 用户是否可以在录制视频时上拉缩放
  final bool enablePullToZoomInRecord;

  /// Whether the camera preview should be scaled during captures.
  /// 拍摄过程中相机预览是否需要缩放
  final bool enableScaledPreview;

  /// {@template wechat_camera_picker.shouldDeletePreviewFile}
  /// Whether the preview file will be delete when pop.
  /// 返回页面时是否删除预览文件
  /// {@endtemplate}
  final bool shouldDeletePreviewFile;

  /// {@template wechat_camera_picker.shouldAutoPreviewVideo}
  /// Whether the video should be played instantly in the preview.
  /// 在预览时是否直接播放视频
  /// {@endtemplate}
  final bool shouldAutoPreviewVideo;

  /// The maximum duration of the video recording process.
  /// 录制视频最长时长
  ///
  /// Defaults to 15 seconds, allow `null` for unrestricted video recording.
  /// 默认为 15 秒，可以使用 `null` 来设置无限制的视频录制
  final Duration? maximumRecordingDuration;

  /// The minimum duration of the video recording process.
  /// 录制视频最短时长。
  ///
  /// Defaults to and cannot be lower than 1 second.
  /// 默认且不能少于 1 秒。
  final Duration minimumRecordingDuration;

  /// Theme data for the picker.
  /// 选择器的主题
  final ThemeData? theme;

  /// The number of clockwise quarter turns the camera view should be rotated.
  /// 摄像机视图顺时针旋转次数，每次90度
  final int cameraQuarterTurns;

  /// Text delegate that controls text in widgets.
  /// 控制部件中的文字实现
  final CameraPickerTextDelegate? textDelegate;

  /// Present resolution for the camera.
  /// 相机的分辨率预设
  final ResolutionPreset resolutionPreset;

  /// The [ImageFormatGroup] describes the output of the raw image format.
  /// 输出图像的格式描述
  final ImageFormatGroup imageFormatGroup;

  /// Which lens direction is preferred when first using the camera,
  /// typically with the front or the back direction.
  /// 首次使用相机时首选的镜头方向，通常是前置或后置。
  final CameraLensDirection preferredLensDirection;

  /// {@macro wechat_camera_picker.ForegroundBuilder}
  final ForegroundBuilder? foregroundBuilder;

  /// {@macro wechat_camera_picker.PreviewTransformBuilder}
  final PreviewTransformBuilder? previewTransformBuilder;

  /// The type of preview video view to be used.
  /// 视频预览的类型
  final VideoViewType previewVideoViewType;

  /// Whether the camera should be locked to the specific orientation
  /// during captures.
  /// 摄像机在拍摄时锁定的旋转角度
  final DeviceOrientation? lockCaptureOrientation;

  /// Which flash mode is preferred when first using the camera,
  /// typically with the auto mode.
  /// 首次使用相机时首选的闪光灯，通常是自动模式。
  final FlashMode preferredFlashMode;

  /// {@macro wechat_camera_picker.EntitySaveCallback}
  final EntitySaveCallback? onEntitySaving;

  /// {@macro wechat_camera_picker.CameraErrorHandler}
  final CameraErrorHandler? onError;

  /// {@macro wechat_camera_picker.XFileCapturedCallback}
  final XFileCapturedCallback? onXFileCaptured;

  /// The callback when the recording is not met the minimum recording duration.
  /// 录制时长未达到最小时长时的回调方法。
  final VoidCallback? onMinimumRecordDurationNotMet;

  /// The callback when the picture or the video is confirmed as picked.
  /// 拍照或录像确认时的回调方法。
  final void Function(AssetEntity)? onPickConfirmed;

  /// The permission request option when saving the captured file using
  /// the `photo_manager` package.
  /// 使用 `photo_manager` 保存拍摄的文件的权限请求配置。
  final PermissionRequestOption? permissionRequestOption;

  /// Overrides the [SystemUiOverlayStyle] applied while the picker (and the
  /// viewer it pushes) is on screen.
  /// 选择器（及其推入的预览页）在屏幕上时应用的 [SystemUiOverlayStyle] 覆盖值。
  ///
  /// Since the picker itself is dark, the default value adopts light icons
  /// on both the status bar and the system navigation bar, keeps both bars
  /// transparent, and disables Android's automatic contrast scrim so that the
  /// picker's black background shows through the navigation bar. Provide a
  /// value to fully replace this default (e.g. use [Colors.black] for the
  /// navigation bar on devices where transparency is not honored).
  /// 由于选择器本身为深色主题，默认值使用浅色的状态栏与系统导航栏图标，
  /// 保持两者透明，并关闭 Android 的自动对比度遮罩，让选择器的黑色背景
  /// 能透过导航栏显示。传入非空值可完全替换该默认（例如在不支持透明导航栏
  /// 的设备上，把导航栏颜色改为 [Colors.black]）。
  final SystemUiOverlayStyle? systemOverlayStyle;

  /// The default overlay style used when [systemOverlayStyle] is not provided.
  /// [systemOverlayStyle] 为空时使用的默认覆盖样式。
  static const defaultSystemOverlayStyle = SystemUiOverlayStyle(
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarContrastEnforced: false,
    systemNavigationBarIconBrightness: Brightness.light,
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  );
}
