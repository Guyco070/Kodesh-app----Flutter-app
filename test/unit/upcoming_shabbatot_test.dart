import 'package:flutter_test/flutter_test.dart';
import 'package:kodesh_app/helpers/upcoming_shabbatot.dart';

Map<String, dynamic> _item(String category, String date, {String? memo}) => {
  'category': category,
  'date': date,
  'title': category,
  if (memo != null) 'memo': memo,
};

void main() {
  test('reads each week, keeping the city wall-clock time', () {
    final result = upcomingShabbatot([
      _item('candles', '2027-01-01T16:06:00+02:00', memo: 'Shemot'),
      _item('parashat', '2027-01-02'),
      _item('havdalah', '2027-01-02T17:26:00+02:00'),
      _item('candles', '2027-01-08T16:11:00+02:00', memo: 'Vaera'),
      _item('parashat', '2027-01-09'),
      _item('havdalah', '2027-01-09T17:32:00+02:00'),
    ]);
    expect(result.map((s) => s.parasha), ['Shemot', 'Vaera']);
    expect(result.first.entryDate, DateTime(2027, 1, 1, 16, 6));
    expect(result.first.releaseDate, DateTime(2027, 1, 2, 17, 26));
  });

  test('includes a Shabbat that has no weekly parasha', () {
    final result = upcomingShabbatot([
      _item('candles', '2027-04-23T18:33:00+03:00', memo: 'Chol HaMoed'),
      _item('havdalah', '2027-04-24T19:52:00+03:00'),
    ]);
    expect(result.single.parasha, 'Chol HaMoed');
    expect(result.single.releaseDate, DateTime(2027, 4, 24, 19, 52));
  });

  test('ends Shabbat at the Yom Tov candles that follow it', () {
    final result = upcomingShabbatot([
      _item('candles', '2027-06-04T19:01:00+03:00'),
      _item('candles', '2027-06-05T20:24:00+03:00'),
      _item('havdalah', '2027-06-06T20:25:00+03:00'),
    ]);
    expect(result.single.releaseDate, DateTime(2027, 6, 5, 20, 24));
  });

  test('skips weekday candles and a Shabbat without an end', () {
    final result = upcomingShabbatot([
      _item('candles', '2027-04-21T18:31:00+03:00'),
      _item('havdalah', '2027-04-22T19:50:00+03:00'),
      _item('candles', '2027-04-23T18:33:00+03:00'),
    ]);
    expect(result, isEmpty);
  });
}
