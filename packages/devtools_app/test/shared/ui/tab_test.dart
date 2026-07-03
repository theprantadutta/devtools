// Copyright 2026 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file or at https://developers.google.com/open-source/licenses/bsd.

import 'package:devtools_app/devtools_app.dart';
import 'package:devtools_app/src/shared/ui/tab.dart';
import 'package:devtools_app_shared/ui.dart';
import 'package:devtools_app_shared/utils.dart';
import 'package:devtools_test/devtools_test.dart';
import 'package:devtools_test/helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    setGlobal(ServiceConnectionManager, FakeServiceConnectionManager());
    setGlobal(IdeTheme, IdeTheme());
    setGlobal(NotificationService, NotificationService());
    setGlobal(BannerMessagesController, BannerMessagesController());
  });

  group('$AnalyticsTabbedView', () {
    testWidgets('tab ink effects paint inside the rounded border clip', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          AnalyticsTabbedView(
            gaScreen: 'test',
            sendAnalytics: false,
            tabs: [
              (
                tab: DevToolsTab.create(tabName: 'Tab 1', gaPrefix: 'test'),
                tabView: const Text('view 1'),
              ),
              (
                tab: DevToolsTab.create(tabName: 'Tab 2', gaPrefix: 'test'),
                tabView: const Text('view 2'),
              ),
            ],
          ),
        ),
      );

      // Ink effects (e.g. the tab hover highlight) paint on the nearest
      // ancestor [Material]. That [Material] must live inside the
      // [RoundedOutlinedBorder]'s [ClipRRect], otherwise the highlight paints
      // above the clip and extends past the rounded corners.
      // Regression test for https://github.com/flutter/devtools/issues/8936.
      expect(
        find.descendant(
          of: find.byType(ClipRRect),
          matching: find.ancestor(
            of: find.byType(TabBar),
            matching: find.byType(Material),
          ),
        ),
        findsOneWidget,
      );
    });
  });
}
