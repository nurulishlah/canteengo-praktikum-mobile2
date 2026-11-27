import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geocamera_app/main.dart';

void main() {
  testWidgets('Rapid taps start only one camera request', (tester) async {
    const channel = MethodChannel('plugins.flutter.io/image_picker');
    final pending = Completer<Object?>();
    var requests = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) {
      requests++;
      return pending.future;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Ambil Foto & Lokasi'));
    await tester.tap(find.text('Ambil Foto & Lokasi'));
    await tester.pump(const Duration(milliseconds: 110));
    expect(requests, 1);
    pending.complete(null);
    await tester.pumpAndSettle();
  });

  testWidgets('GPS failure preserves newly captured photo', (tester) async {
    final photo = File('.dart_tool/test-photo.png');
    photo.writeAsBytesSync(
      base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/a3sAAAAASUVORK5CYII=',
      ),
    );
    addTearDown(() => photo.deleteSync());
    const camera = MethodChannel('plugins.flutter.io/image_picker');
    const gps = MethodChannel('flutter.baseflow.com/geolocator');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(camera, (call) async => photo.path);
    messenger.setMockMethodCallHandler(gps, (call) async => false);
    addTearDown(() {
      messenger.setMockMethodCallHandler(camera, null);
      messenger.setMockMethodCallHandler(gps, null);
    });
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Ambil Foto & Lokasi'));
    await tester.pump(const Duration(milliseconds: 110));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gagal mengambil data:'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is FileImage &&
            (widget.image as FileImage).file.path == photo.path,
      ),
      findsOneWidget,
    );
  });

  testWidgets('Tampilan awal GeoCamera', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('GeoCamera Praktikum'), findsOneWidget);
    expect(find.text('Lokasi belum diambil'), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt), findsOneWidget);
    expect(find.text('Belum ada foto'), findsOneWidget);
    expect(find.byType(AnimatedOpacity), findsWidgets);
    expect(find.byType(AnimatedScale), findsOneWidget);
  });
}
