// Basic Flutter widget test for Oros Laundry App

import 'package:flutter_test/flutter_test.dart';
import 'package:oros_laundry_app/core/constants/app_strings.dart';

void main() {
  testWidgets('App strings test', (WidgetTester tester) async {
    // Verify app name is correct
    expect(AppStrings.appName, 'Oros');
    expect(AppStrings.appTagline, 'CleanKenya');
  });
}
