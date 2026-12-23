import 'package:test/test.dart';
import 'package:smart_link_fallback/smart_link_fallback.dart';

void main() {
  test('skips duplicates and stops after success', () async {
    final primary = Uri.parse('demo:profile');
    final backup = Uri.https('example.org', '/profile');
    final tried = <Uri>[];
    final report = await launchInOrder([primary, primary, backup, Uri.parse('x:y')], (u) async {
      tried.add(u);
      return u == backup;
    });
    expect(report.opened, backup);
    expect(tried, [primary, backup]);
    expect(report.failures.containsKey(primary), isTrue);
  });
  test('preserves launch exceptions', () async {
    final link = Uri.parse('demo:open');
    final report = await launchInOrder([link], (_) async => throw Exception('missing app'));
    expect(report.opened, isNull);
    expect(report.failures[link], isA<Exception>());
  });
}
