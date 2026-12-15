/// 星辰语音 · keepalive 与语音顺序专项回归测试
///
/// 为什么单独开一份：原有 198 个测试覆盖了「间隔 / 互斥 / 游标恢复 / 权限向导」，
/// 但下面这几条恰好是用户最关心的两条主线上的**盲区**：
///   · 语音顺序：插播优先级、插播不占台本序号、台本走到末尾回绕
///   · keepalive：应用级监督者跨进程恢复 / 终态收口、真实 MethodChannel 桥
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:starvoice_app/core/network/api_client.dart';
import 'package:starvoice_app/core/platform/keep_alive_bridge.dart';
import 'package:starvoice_app/features/assistant_speaker/application/assistant_speaker_controller.dart';
import 'package:starvoice_app/features/assistant_speaker/application/speaker_supervisor.dart';
import 'package:starvoice_app/providers.dart';

import 'fake_backend.dart';
import 'support/speaker_test_doubles.dart';

Map<String, dynamic> _live(String id, String status) => <String, dynamic>{
      'id': id,
      'title': '保活测试场次',
      'videoSourceUrl': '',
      'status': status,
      'aiBadgeShown': true,
    };

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  // ==================== 语音顺序 ====================

  test('顺序①：插播排在台本前面，且不占用台本序号', () async {
    final backend = FakeBackend(
      speechOut: <Uint8List>[speakerTestWav(1), speakerTestWav(2), speakerTestWav(3)],
    );
    // speechInsertions 是实例字段（不是构造参数）—— 构造后直接塞
    backend.speechInsertions.add(<String, dynamic>{
      'kind': 'reply',
      'text': '插播优先',
      'bytes': speakerTestWav(9),
    });
    final player = RecordingSpeechOutPlayer();
    final controller = AssistantSpeakerController(
      ApiClient(buildMockDio(backend)),
      player,
      const Duration(milliseconds: 20),
    );

    controller.start(liveId: 'live-order');
    await waitUntilCondition(
      () => player.urls.length >= 3,
      reason: '插播 + 两条台本应当依次播出',
    );

    // 插播在最前；台本仍从第 1 条开始（插播没有推进游标）
    expect(player.urls[0], contains('speech-ins-001'), reason: '插播必须插队首');
    expect(player.urls[1], contains('speech-mock-001'), reason: '插播不能吃掉台本序号');
    expect(player.urls[2], contains('speech-mock-002'));
    expect(player.overlapDetected, isFalse, reason: '顺序链路不允许串话');
    controller.dispose();
  });

  test('顺序②：台本走到末尾回绕到第 1 条，序号连续不跳条', () async {
    final backend = FakeBackend(
      speechOut: <Uint8List>[speakerTestWav(1), speakerTestWav(2), speakerTestWav(3)],
    );
    final player = RecordingSpeechOutPlayer();
    final controller = AssistantSpeakerController(
      ApiClient(buildMockDio(backend)),
      player,
      const Duration(milliseconds: 20),
    );

    controller.start(liveId: 'live-order');
    await waitUntilCondition(
      () => player.urls.length >= 4,
      reason: '三条台本 + 一次回绕应至少播出四条',
    );

    expect(player.urls[0], contains('speech-mock-001'));
    expect(player.urls[1], contains('speech-mock-002'));
    expect(player.urls[2], contains('speech-mock-003'));
    expect(player.urls[3], contains('speech-mock-001'), reason: '末尾之后应回到第 1 条');
    expect(player.overlapDetected, isFalse);
    controller.dispose();
  });

  test('顺序③：上一场残句不会插到本场队首（开播从第 1 条起）', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'assistant_speaker_pending_urls': jsonEncode(<String, Object?>{
        'liveId': 'live-OLD',
        'seq': 7,
      }),
    });
    final backend = FakeBackend(
      speechOut: <Uint8List>[speakerTestWav(1), speakerTestWav(2)],
    );
    final player = RecordingSpeechOutPlayer();
    final controller = AssistantSpeakerController(
      ApiClient(buildMockDio(backend)),
      player,
      const Duration(milliseconds: 20),
    );

    controller.start(liveId: 'live-NEW');
    await waitUntilCondition(() => player.urls.isNotEmpty);

    expect(player.urls.first, contains('speech-mock-001'), reason: '不能播上一场的残句');
    expect(player.overlapDetected, isFalse);
    controller.dispose();
  });

  // ==================== keepalive 应用级监督者 ====================

  test('保活①：App 重启后凭本地场次线索自动恢复出声（并从游标续播）', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      speakerLiveIdKey: 'live-restore',
      'assistant_speaker_pending_urls': jsonEncode(<String, Object?>{
        'liveId': 'live-restore',
        'seq': 2,
      }),
    });
    final backend = FakeBackend(
      lives: <Map<String, dynamic>>[_live('live-restore', 'live')],
      speechOut: <Uint8List>[speakerTestWav(1), speakerTestWav(2), speakerTestWav(3)],
    );
    final player = RecordingSpeechOutPlayer();
    final keepAlive = RecordingKeepAliveBridge();
    final container = ProviderContainer(
      overrides: <Override>[
        dioProvider.overrideWithValue(buildMockDio(backend)),
        speechOutPlayerProvider.overrideWithValue(player),
        keepAliveBridgeProvider.overrideWithValue(keepAlive),
      ],
    );
    addTearDown(container.dispose);

    container.read(speakerSupervisorProvider).start();

    await waitUntilCondition(
      () => container.read(assistantSpeakerControllerProvider).enabled,
      reason: '监督者应把出声拉起来',
    );
    await waitUntilCondition(() => player.urls.isNotEmpty);

    expect(player.urls.first, contains('speech-mock-002'), reason: '从持久化的游标续播');
    expect(keepAlive.startCalls, 1, reason: '恢复出声必须同时拉起前台服务');
    expect(keepAlive.stopCalls, 0);

    // 重复 start 必须幂等，不能拉起第二个前台服务
    container.read(speakerSupervisorProvider).start();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(keepAlive.startCalls, 1);
  });

  test('保活②：场次进入终态 → 停出声、释放前台服务、忘掉线索', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      speakerLiveIdKey: 'live-ended',
    });
    final backend = FakeBackend(
      lives: <Map<String, dynamic>>[_live('live-ended', 'ended')],
      speechOut: <Uint8List>[speakerTestWav(1)],
    );
    final player = RecordingSpeechOutPlayer();
    final keepAlive = RecordingKeepAliveBridge();
    final container = ProviderContainer(
      overrides: <Override>[
        dioProvider.overrideWithValue(buildMockDio(backend)),
        speechOutPlayerProvider.overrideWithValue(player),
        keepAliveBridgeProvider.overrideWithValue(keepAlive),
      ],
    );
    addTearDown(container.dispose);

    // 先让出声真正启用（保活前台服务已拉起）—— 模拟上一场还在播
    container.read(assistantSpeakerControllerProvider.notifier).start(
          liveId: 'live-ended',
        );
    await waitUntilCondition(
      () => keepAlive.startCalls == 1,
      reason: '出声启用应先拉起前台服务',
    );

    // 监督者复查：场次已进终态 → 停出声 + 释放保活 + 忘掉线索
    container.read(speakerSupervisorProvider).start();

    final prefs = await SharedPreferences.getInstance();
    await waitUntilCondition(
      () => prefs.getString(speakerLiveIdKey) == null,
      reason: '终态场次不应再被监督者反复拉起',
    );
    expect(container.read(assistantSpeakerControllerProvider).enabled, isFalse);
    expect(keepAlive.stopCalls, greaterThanOrEqualTo(1));
  });

  test('保活③：本地没有场次线索时监督者不擅自出声', () async {
    final backend = FakeBackend(
      lives: <Map<String, dynamic>>[_live('live-any', 'live')],
    );
    final player = RecordingSpeechOutPlayer();
    final keepAlive = RecordingKeepAliveBridge();
    final container = ProviderContainer(
      overrides: <Override>[
        dioProvider.overrideWithValue(buildMockDio(backend)),
        speechOutPlayerProvider.overrideWithValue(player),
        keepAliveBridgeProvider.overrideWithValue(keepAlive),
      ],
    );
    addTearDown(container.dispose);

    container.read(speakerSupervisorProvider).start();
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(container.read(assistantSpeakerControllerProvider).enabled, isFalse);
    expect(player.urls, isEmpty);
    expect(keepAlive.calls, isEmpty);
  });

  // ==================== 真实 MethodChannel 桥 ====================

  test('保活④：原生桥的 start/stop 走 starvoice/keep_alive 且参数正确', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    const channel = MethodChannel('starvoice/keep_alive');
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      calls.add(call);
      return null;
    });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    final bridge = MethodChannelKeepAliveBridge();
    await bridge.start(title: 'AI 语音助播运行中', content: '请勿清理后台');
    await bridge.stop();

    expect(calls.map((c) => c.method), <String>['start', 'stop']);
    // MethodChannel 传过来的参数是 _Map<Object?, Object?>，不能直接 cast 成 Map<String, String?>
    final args = (calls.first.arguments as Map).cast<Object?, Object?>();
    expect(args['title'], 'AI 语音助播运行中');
    expect(args['content'], '请勿清理后台');
  });
}
