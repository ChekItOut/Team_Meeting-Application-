// GuideUs 앱 기본 위젯 테스트

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ui_test/main.dart';

void main() {
  testWidgets('GuideUs 앱 시작 테스트', (WidgetTester tester) async {
    // 앱 빌드 및 프레임 트리거
    await tester.pumpWidget(const GuideUsApp());

    // Landing 화면이 로드되는지 확인
    // (실제 테스트는 화면이 렌더링된 후 추가 가능)
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
