/// 星辰语音 · Android 模拟器集成测试（伪真机）
///
/// 重点不在「又跑一遍登录」，而在两条真机主线的**应用级**行为：
///   ① 语音顺序：编译进 APK 的控制器在真实进程里按「插播 → 台本 1 → 台本 2」出声
///   ② keepalive：出声启停与保活桥成对联动，跨启动的会话恢复不会误拉保活
///
/// 后端仍由 FakeBackend 提供（CI 里没有真实抖音直播间 / 语音合成服务），
/// 但 App 进程、渲染管线、shared_preferences、provider 图都是真的。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:starvoice_app/app.dart';
import 'package:starvoice_app/features/assistant_speaker/application/assistant_speaker_controller.dart';
import 'package:starvoice_app/providers.dart';

import '../test/fake_backend.dart';
import '../test/support/speaker_test_doubles.dart';

ProviderContainer _buildContainer({
  required FakeBackend backend,
  required RecordingSpeechOutPlayer player,
  required RecordingKeepAliveBridge keepAlive,
}) {
  return ProviderContainer(
    overrides: <Override>[
      dioProvider.overrideWithValue(buildMockDio(backend)),
      speechOutPlayerProvider.overrideWithValue(player),
      keepAliveBridgeProvider.overrideWithValue(keepAlive),
    ],
  );
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('集成①：真实进程里插播优先、台本按序，保活成对启停', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final backend = FakeBackend(
      speechOut: <Uint8List>[
        speakerTestWav(1),
        speakerTestWav(2),
        speakerTestWav(3),
      ],
      speechInsertions: <Map<String, dynamic>>[
        <String, dynamic>{
          'kind': 'reply',
          'text': '插播优先',
          'bytes': speakerTestWav(9),
        },
      ],
    );
    final player = RecordingSpeechOutPlayer();
    final keepAlive = RecordingKeepAliveBridge();
    final container = _buildContainer(
      backend: backend,
      player: player,
      keepAlive: keepAlive,
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const StarVoiceApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 200));

    // 真渲染：冷启动无会话 → 登录页
    expect(find.byKey(const Key('phoneField')), findsOneWidget);

    container.read(assistantSpeakerControllerProvider.notifier).start(
          liveId: 'live-integration',
        );

    await waitUntilCondition(
      () => player.urls.length >= 3,
      reason: '模拟器里应播出插播 + 两条台本',
      timeout: const Duration(seconds: 15),
    );

    expect(player.urls[0], contains('speech-ins-001'), reason: '插播必须在最前');
    expect(player.urls[1], contains('speech-mock-001'));
    expect(player.urls[2], contains('speech-mock-002'));
    expect(player.overlapDetected, isFalse, reason: '真实进程里也不能串话');
    expect(keepAlive.startCalls, 1, reason: '出声必须拉起前台服务');

    container.read(assistantSpeakerControllerProvider.notifier).stop();
    await waitUntilCondition(
      () => keepAlive.stopCalls == 1,
      reason: '停用必须释放前台服务',
      timeout: const Duration(seconds: 10),
    );
    expect(player.stopCount, greaterThanOrEqualTo(1));
  });

  testWidgets('集成②：已登录用户冷启动直达首页，且保活不会被误拉起', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'auth_token': 'mock-jwt-token',
      'auth_user': jsonEncode(<String, Object>{
        'id': 'user-001',
        'phone': '13800138000',
        'createdAt': '2026-09-01T00:00:00Z',
      }),
      'auth_login_at': DateTime.now().millisecondsSinceEpoch,
    });
    final backend = FakeBackend();
    final player = RecordingSpeechOutPlayer();
    final keepAlive = RecordingKeepAliveBridge();
    final container = _buildContainer(
      backend: backend,
      player: player,
      keepAlive: keepAlive,
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const StarVoiceApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 300));

    expect(
      find.byKey(const Key('liveStartHeroCard')),
      findsOneWidget,
      reason: '三个会话 key 齐全时应直达首页而非登录页',
    );
    expect(keepAlive.calls, isEmpty, reason: '没有在播场次就不该拉前台服务');
    expect(player.urls, isEmpty);
  });
}
