import 'package:flutter_test/flutter_test.dart';
import 'package:important_dates/config/flavor.dart';
import 'package:important_dates/data/default_items.dart';

void main() {
  setUp(() => Flavor.current = AppFlavor.public);

  test('the personal edition keeps its own 16 items', () {
    Flavor.current = AppFlavor.personal;
    expect(defaultItems, hasLength(16));
    expect(defaultItems, containsAll(['Boiler Service', 'VHI', 'Health Insurance']));
    expect(defaultItems, isNot(contains('TV Package')));
    expect(missingDefaultItems(const [], groupsDone: 2), isEmpty);
  });

  test('the preloaded items', () {
    expect(defaultItems, unorderedEquals([
      'Car Insurance',
      'Car Service',
      'Car Tax',
      'Driving Licence',
      'Health Insurance',
      'House Insurance',
      'Passport',
      'Travel Insurance',
      'TV Package',
    ]));
  });

  test('a new install gets them all', () {
    expect(missingDefaultItems(const []), defaultItems);
  });

  test('devices that had earlier groups get only the newer items', () {
    expect(missingDefaultItems(const [], groupsDone: 1), ['Health Insurance', 'TV Package']);
    expect(missingDefaultItems(const [], groupsDone: 2), ['TV Package']);
  });

  test('items already there are not added twice, whatever the case', () {
    final missing = missingDefaultItems(const ['passport', ' Car Tax ', 'Dentist']);
    expect(missing, isNot(contains('Passport')));
    expect(missing, isNot(contains('Car Tax')));
    expect(missing, hasLength(7));
  });

  test('travel document items', () {
    for (final item in ['Passport', 'Passport Card', 'Travel Insurance', 'Driving Licence', 'Health Insurance']) {
      expect(isTravelDocumentItem(item), isTrue, reason: item);
    }
    expect(isTravelDocumentItem(' passport '), isTrue);
    expect(isTravelDocumentItem('Car Tax'), isFalse);
    expect(isTravelDocumentItem('TV Package'), isFalse);
  });
}
