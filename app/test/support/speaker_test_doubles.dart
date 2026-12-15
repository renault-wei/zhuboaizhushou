/// 助播出声 / 保活专项测试共用的替身。
///
/// 单元测试与 Android 模拟器上的集成测试共用同一套实现 ——
/// 保证「顺序」与「保活启停」在两个层级上的判据完全一致。
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:starvoice_app/core/platform/keep_alive_bridge.dart';
import 'package:starvoice_app/features/assistant_speaker/application/speech_out_player.dart';

Uint8List speakerTestWav(int seed) =>
    Uint8List.fromList(List<int>.generate(16, (i) => (seed + i) & 0xff));

Future<void> waitUntilCondition(
  bool Function() condition, {
  String? reason,
  Duration timeout = const Duration(seconds: 3),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      throw StateError(reason ?? '等待条件超时');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

/// 只记 URL 与调用次数的播放器：播放「瞬时完成」，把顺序完整暴露出来。
/// 真正的重叠（上一条还没记完就又来一条）会打标，专测串话。
class RecordingSpeechOutPlayer implements SpeechOutPlayer {
  final List<String> urls = <String>[];
  int stopCount = 0;
  bool overlapDetected = false;
  int _inFlight = 0;

  final StreamController<void> _complete =
      StreamController<void>.broadcast(sync: true);

  @override
  Stream<void> get onComplete => _complete.stream;

  @override
  Future<void> play(Uint8List wavBytes) async {
    await playUrl('bytes:${wavBytes.length}');
  }

  @override
  Future<void> playUrl(String url) async {
    urls.add(url);
    _inFlight += 1;
    if (_inFlight > 1) {
      overlapDetected = true;
    }
    try {
      // 让出事件循环，模拟异步播放；不触碰真实音频设备。
      await Future<void>.delayed(const Duration(milliseconds: 1));
    } finally {
      _inFlight -= 1;
    }
    if (!_complete.isClosed) {
      _complete.add(null);
    }
  }

  @override
  Future<void> stop() async {
    stopCount += 1;
  }

  @override
  Future<void> dispose() async {
    await _complete.close();
  }
}

/// 记录保活启停的桥：验证「出声 ⇄ 前台服务」是否成对发生。
class RecordingKeepAliveBridge implements KeepAliveBridge {
  final List<String> calls = <String>[];

  int get startCalls => calls.where((c) => c.startsWith('start:')).length;
  int get stopCalls => calls.where((c) => c == 'stop').length;

  @override
  Future<void> start({String? title, String? content}) async {
    calls.add('start:$title');
  }

  @override
  Future<void> stop() async {
    calls.add('stop');
  }

  @override
  Future<bool> isIgnoringBatteryOptimizations() async => true;

  @override
  Future<void> openBatteryOptimizationSettings() async {}

  @override
  Future<bool> requestIgnoreBatteryOptimizations() async => true;

  @override
  Future<bool> checkNotificationPermission() async => true;

  @override
  Future<bool> checkOverlayPermission() async => true;

  @override
  Future<void> openOverlaySettings() async {}

  @override
  Future<void> openNotificationSettings() async {}

  @override
  Future<bool> openAutoStartSettings() async => true;
}
