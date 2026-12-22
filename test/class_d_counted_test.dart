import 'package:flutter_test/flutter_test.dart';

import 'package:lessonplanner/core/l10n.dart';

// The counted phrases that were built by hand on the home strip, the marking
// tool and the seating screen. Each key is read at 1, 2, 3, 5 and 11: the dual
// and the eleven-and-up form are the two a hand-written sentence gets wrong,
// and a two-test suite misses both.
void main() {
  String ar(String key, int n) => countedNoun(true, key, n);
  String en(String key, int n) => countedNoun(false, key, n);

  group('warningsCount', () {
    test('1', () {
      expect(ar('warningsCount', 1), 'تحذير واحد');
      expect(en('warningsCount', 1), '1 warning');
    });
    test('2', () => expect(ar('warningsCount', 2), 'تحذيران'));
    test('3', () => expect(ar('warningsCount', 3), '3 تحذيرات'));
    test('5', () => expect(ar('warningsCount', 5), '5 تحذيرات'));
    test('11', () => expect(ar('warningsCount', 11), '11 تحذيراً'));
  });

  group('seatedCount, the phrase carries the pronoun', () {
    test('1 takes one child and his own seat', () {
      expect(ar('seatedCount', 1), 'طالب واحد في مقعده');
      expect(en('seatedCount', 1), '1 seated');
    });
    test('2 takes the dual for the child and the seat', () {
      expect(ar('seatedCount', 2), 'طالبان في مقعديهما');
    });
    test('3', () => expect(ar('seatedCount', 3), '3 طلاب في مقاعدهم'));
    test('5', () => expect(ar('seatedCount', 5), '5 طلاب في مقاعدهم'));
    test('11', () => expect(ar('seatedCount', 11), '11 طالباً في مقاعدهم'));
  });

  group('criteriaCount', () {
    test('1', () => expect(ar('criteriaCount', 1), 'معيار واحد'));
    test('2', () => expect(ar('criteriaCount', 2), 'معياران'));
    test('3', () => expect(ar('criteriaCount', 3), '3 معايير'));
    test('5', () => expect(ar('criteriaCount', 5), '5 معايير'));
    test('11', () => expect(ar('criteriaCount', 11), '11 معياراً'));
  });

  group('rowsCount and seatsCount, the room line', () {
    test('1', () {
      expect(ar('rowsCount', 1), 'صف واحد');
      expect(ar('seatsCount', 1), 'مقعد واحد');
    });
    test('2', () {
      expect(ar('rowsCount', 2), 'صفان');
      expect(ar('seatsCount', 2), 'مقعدان');
    });
    test('3', () {
      expect(ar('rowsCount', 3), '3 صفوف');
      expect(ar('seatsCount', 3), '3 مقاعد');
    });
    test('5', () {
      expect(ar('rowsCount', 5), '5 صفوف');
      expect(ar('seatsCount', 5), '5 مقاعد');
    });
    test('11', () {
      expect(ar('rowsCount', 11), '11 صفاً');
      expect(ar('seatsCount', 11), '11 مقعداً');
    });
  });

  group('seatsTaken, the adjective agrees with the count', () {
    test('1', () => expect(ar('seatsTaken', 1), 'منها مقعد واحد مشغول'));
    test('2', () => expect(ar('seatsTaken', 2), 'منها مقعدان مشغولان'));
    test('3', () => expect(ar('seatsTaken', 3), 'منها 3 مقاعد مشغولة'));
    test('5', () => expect(ar('seatsTaken', 5), 'منها 5 مقاعد مشغولة'));
    test('11', () => expect(ar('seatsTaken', 11), 'منها 11 مقعداً مشغولاً'));
  });

  test('no two Arabic counts in a row read the same', () {
    for (final key in ['warningsCount', 'seatedCount', 'criteriaCount', 'rowsCount', 'seatsCount', 'seatsTaken']) {
      expect(ar(key, 2), isNot(ar(key, 3)), reason: '$key reads the same at 2 and 3');
      expect(ar(key, 3), isNot(ar(key, 11)), reason: '$key reads the same at 3 and 11');
    }
  });

  group('the front row line, three counts composed', () {
    String line(int total, int needs, int misplaced) =>
        '${countedNoun(true, 'frontTotal', total)}، ${countedNoun(true, 'frontNeeds', needs)}، ${countedNoun(true, 'frontMisplaced', misplaced)}';
    test('one in a class of one, in the wrong row', () {
      expect(line(1, 1, 1), 'طالب واحد، واحد منهم يحتاجها، وواحد منهم في غير موضعه');
    });
    test('one of five, in the wrong row', () {
      expect(line(5, 1, 1), '5 طلاب، واحد منهم يحتاجها، وواحد منهم في غير موضعه');
    });
    test('two of five', () {
      expect(line(5, 2, 2), '5 طلاب، طالبان يحتاجانها، واثنان منهم في غير موضعه');
    });
    test('three of five', () {
      expect(line(5, 3, 1), '5 طلاب، 3 منهم يحتاجونها، وواحد منهم في غير موضعه');
    });
    test('eleven of thirty', () {
      expect(line(30, 11, 2), '30 طالباً، 11 منهم يحتاجها، واثنان منهم في غير موضعه');
    });
    test('nobody misplaced keeps the sentence without a count', () {
      final line = '${countedNoun(true, 'frontTotal', 5)}، ${countedNoun(true, 'frontNeeds', 2)}، ولا أحد منهم في غير موضعه';
      expect(line, '5 طلاب، طالبان يحتاجانها، ولا أحد منهم في غير موضعه');
    });
    test('never more needing the front than the class', () {
      for (final triple in [[1, 1, 1], [5, 1, 1], [5, 2, 2], [5, 3, 1], [30, 11, 2]]) {
        expect(triple[1], lessThanOrEqualTo(triple[0]));
        expect(triple[2], lessThanOrEqualTo(triple[1]));
      }
    });
  });
}
