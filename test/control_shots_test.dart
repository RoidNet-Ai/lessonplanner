@Tags(['shots'])
// ignore_for_file: unused_element, unused_import
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lessonplanner/app.dart';
import 'package:lessonplanner/core/theme.dart';
import 'package:lessonplanner/data/store.dart';
import 'package:lessonplanner/ui/settings_page.dart';
import 'package:lessonplanner/ui/tools_page.dart';
import 'package:lessonplanner/ui/record_editor.dart';

Future<void> _loadFonts() async {
  final en = FontLoader('Noto Sans')
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Bold.ttf'));
  await en.load();
  final ar = FontLoader('Almarai')
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Bold.ttf'));
  await ar.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

const _seed = [
  {
    "id": "1",
    "topic": "Fractions on a number line",
    "klass": "Grade 5A",
    "subject": "Maths",
    "unit": "Unit 3: Fractions",
    "objective": "Place fractions on a number line and compare them",
    "standard": "5.NF.A.2",
    "minutes": 45,
    "date": "2026-12-19",
    "resources": "Fraction strips, whiteboards",
    "homework": "Worksheet 3.4, questions 1 to 6",
    "taught": true,
    "notes": "Needs a slower start"
  },
  {
    "id": "2",
    "topic": "Photosynthesis",
    "klass": "Grade 8B",
    "subject": "Biology",
    "unit": "Unit 5: Plants",
    "objective": "Explain the inputs and outputs of photosynthesis",
    "standard": "MS-LS1-6",
    "minutes": 50,
    "date": "2026-12-19",
    "resources": "Leaf samples, lamp",
    "homework": "Read pages 88 to 92",
    "taught": false,
    "notes": ""
  },
  {
    "id": "3",
    "topic": "Persuasive writing openings",
    "klass": "Grade 7C",
    "subject": "English",
    "unit": "Unit 4: Persuasion",
    "objective": "Write three kinds of opening paragraph",
    "standard": "W.7.1",
    "minutes": 45,
    "date": "2026-12-20",
    "resources": "Model paragraphs",
    "homework": "Draft one opening",
    "taught": false,
    "notes": ""
  },
  {
    "id": "4",
    "topic": "Map skills: scale",
    "klass": "Grade 6A",
    "subject": "Geography",
    "unit": "Unit 2: Maps",
    "objective": "Use a scale bar to measure distance",
    "standard": "",
    "minutes": 40,
    "date": "2026-12-21",
    "resources": "Atlases",
    "homework": "",
    "taught": false,
    "notes": ""
  }
];

Future<AppController> _boot({bool arabic = false}) async {
  SharedPreferences.setMockInitialValues({
    'records': jsonEncode(_seed),
    if (arabic) 'language': 'ar',
  });
  return AppController.load();
}

void _size(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 4800);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _shell(WidgetTester tester, AppController controller) async {
  await tester.pumpWidget(RoidApp(controller: controller));
  // Two pumps: the first frame starts any animated appearance (an error line,
  // a fade) and the second lands it. A single pump captures the frame where the
  // new thing is present in the tree but still transparent, which is how a
  // reserved-but-blank error line was mistaken for a defect.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

/// A single page in the app's own theme and scope, so a capture does not depend
/// on tapping through an animated shell.
Future<void> _page(WidgetTester tester, AppController controller, Widget page) async {
  await tester.pumpWidget(
    AppScope(
      controller: controller,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.build(
            controller.spec,
            Brightness.light,
            arabic: controller.arabic,
          ),
          locale: controller.arabic ? const Locale('ar') : const Locale('en'),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(body: page),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  setUpAll(() async {
    await _loadFonts();
  });

  // The control. It is not the app: it is a fixed screen drawn through the same
  // capture path, holding the two things that went wrong in this harness before
  // (a title drawn by the harness above the app's own, and an error line caught
  // mid-fade). If the control image shows either, the harness is the suspect
  // and the app captures are not evidence.
  testWidgets('control screen', (tester) async {
    debugDisableShadows = false;
    final controller = await _boot();
    _size(tester);
    await _page(
      tester,
      controller,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 4),
            child: Text('Control screen', style: TextStyle(fontSize: 28)),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Title',
                errorText: 'This field is required',
              ),
            ),
          ),
        ],
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/control.png'),
    );
    debugDisableShadows = true;
  });
}
