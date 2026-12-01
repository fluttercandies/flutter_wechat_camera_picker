// Copyright 2019 The FlutterCandies author. All rights reserved.
// Use of this source code is governed by an Apache license that can be
// found in the LICENSE file.

import 'dart:io';

import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

/// Reports a single fake camera so that the picker can be mounted in a test
/// without a real camera. Every other platform call throws
/// [UnimplementedError], which the picker treats as a failed initialization.
class _FakeCameraPlatform extends CameraPlatform {
  @override
  Future<List<CameraDescription>> availableCameras() async {
    return const <CameraDescription>[
      CameraDescription(
        name: 'fake-camera',
        lensDirection: CameraLensDirection.back,
        sensorOrientation: 0,
      ),
    ];
  }
}

void main() {
  late Directory tempDir;

  /// Silences the camera initialization failure, which is expected in tests.
  void ignoreError(Object error, StackTrace? stackTrace) {}

  setUp(() async {
    CameraPlatform.instance = _FakeCameraPlatform();
    // The picker subscribes to the accelerometer on init. Without handlers the
    // platform channels report a MissingPluginException, which the test
    // framework treats as an unexpected exception.
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockStreamHandler(
      const EventChannel('dev.fluttercommunity.plus/sensors/accelerometer'),
      MockStreamHandler.inline(
        onListen: (Object? arguments, MockStreamHandlerEventSink events) {},
      ),
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      (MethodCall call) async => null,
    );
    tempDir = await Directory.systemTemp.createTemp('camera_picker_test');
  });

  tearDown(() async {
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockStreamHandler(
      const EventChannel('dev.fluttercommunity.plus/sensors/accelerometer'),
      null,
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      null,
    );
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  /// Mounts a [CameraPicker], then replaces the tree with an empty widget so
  /// that the picker state is no longer mounted.
  Future<CameraPickerState> pumpAndUnmount(
    WidgetTester tester,
    CameraPickerConfig config,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: CameraPicker(pickerConfig: config)),
    );
    // The picker keeps a progress indicator running while it waits for the
    // camera, so the tree never settles. Elapsing a little time drains the
    // initialization and its single retry.
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump(const Duration(milliseconds: 1));
    final CameraPickerState state =
        tester.state<CameraPickerState>(find.byType(CameraPicker));

    // The caller leaves the picker while the preview is being prepared.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 1));
    expect(state.mounted, isFalse);
    return state;
  }

  /// Runs [CameraPickerState.pushToViewer] on an unmounted state.
  ///
  /// The call is wrapped in [WidgetTester.runAsync] because deleting the
  /// preview file performs real file I/O.
  Future<AssetEntity?> pushWhenUnmounted(
    WidgetTester tester,
    CameraPickerState state,
    XFile file,
    CameraPickerViewType viewType,
  ) {
    return tester.runAsync<AssetEntity?>(
      () => state.pushToViewer(file: file, viewType: viewType),
    );
  }

  File createPreviewFile(String name) {
    return File('${tempDir.path}/$name')
      ..writeAsBytesSync(<int>[0xFF, 0xD8, 0xFF, 0xE0]);
  }

  group('CameraPickerState.pushToViewer on an unmounted state', () {
    testWidgets('returns null and keeps the preview file', (tester) async {
      final File preview = createPreviewFile('preview.jpg');
      final CameraPickerState state = await pumpAndUnmount(
        tester,
        CameraPickerConfig(
          shouldDeletePreviewFile: false,
          onError: ignoreError,
        ),
      );

      final AssetEntity? entity = await pushWhenUnmounted(
        tester,
        state,
        XFile(preview.path),
        CameraPickerViewType.image,
      );

      expect(entity, isNull);
      expect(preview.existsSync(), isTrue);
    });

    testWidgets('deletes the preview file when shouldDeletePreviewFile is set',
        (tester) async {
      final File preview = createPreviewFile('preview.jpg');
      final CameraPickerState state = await pumpAndUnmount(
        tester,
        CameraPickerConfig(
          shouldDeletePreviewFile: true,
          onError: ignoreError,
        ),
      );

      final AssetEntity? entity = await pushWhenUnmounted(
        tester,
        state,
        XFile(preview.path),
        CameraPickerViewType.image,
      );

      expect(entity, isNull);
      expect(preview.existsSync(), isFalse);
    });

    testWidgets('keeps the preview file when onEntitySaving is provided',
        (tester) async {
      final File preview = createPreviewFile('preview.jpg');
      final CameraPickerState state = await pumpAndUnmount(
        tester,
        CameraPickerConfig(
          shouldDeletePreviewFile: true,
          onEntitySaving: (
            BuildContext context,
            CameraPickerViewType viewType,
            File file,
          ) {},
          onError: ignoreError,
        ),
      );

      final AssetEntity? entity = await pushWhenUnmounted(
        tester,
        state,
        XFile(preview.path),
        CameraPickerViewType.image,
      );

      expect(entity, isNull);
      expect(preview.existsSync(), isTrue);
    });

    testWidgets('deletes a video preview file', (tester) async {
      final File preview = createPreviewFile('preview.mp4');
      final CameraPickerState state = await pumpAndUnmount(
        tester,
        CameraPickerConfig(
          shouldDeletePreviewFile: true,
          onError: ignoreError,
        ),
      );

      final AssetEntity? entity = await pushWhenUnmounted(
        tester,
        state,
        XFile(preview.path),
        CameraPickerViewType.video,
      );

      expect(entity, isNull);
      expect(preview.existsSync(), isFalse);
    });
  });
}
