import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lessonplanner/app.dart';
import 'package:lessonplanner/data/store.dart';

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

void main() {
  testWidgets('home screen with the signature surface', (tester) async {
    debugDisableShadows = false;
    await _loadFonts();
    SharedPreferences.setMockInitialValues({'records': jsonEncode(_seed)});
    final controller = await AppController.load();
    tester.view.physicalSize = const Size(1170, 4800);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(RoidApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/signature.png'));
    await tester.tap(find.text('Settings').last);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/export.png'));
    debugDisableShadows = true;
  });
}
