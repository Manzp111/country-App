import 'package:flutter_test/flutter_test.dart';
import 'package:countries_app/main.dart';


void main() {
  testWidgets('App builds and starts smoke test', (WidgetTester tester) async {


    // Pass the  apiClient to CountriesApp
    await tester.pumpWidget(CountriesApp());

    expect(find.text('Home'), findsWidgets);
  });
}