import 'package:flutter_test/flutter_test.dart';
import 'package:countries_app/main.dart';
import 'package:countries_app/core/network/api_client.dart';

void main() {
  testWidgets('App builds and starts smoke test', (WidgetTester tester) async {
    //  Create an instance of the ApiClient
    final apiClient = ApiClient();

    // Pass the  apiClient to CountriesApp
    await tester.pumpWidget(CountriesApp(apiClient: apiClient));

    expect(find.text('Home'), findsWidgets);
  });
}