import 'package:base_structure/src/core/components/buttons/toggle_theme_button.dart';
import 'package:base_structure/src/core/helpers/prefs_helper.dart';
import 'package:base_structure/src/core/utils/app_theme/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Theme switch saves dark mode and restores it on restart', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init();
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => ThemeCubit()..init(),
          child: const Center(child: ToggleThemeButton()),
        ),
      ),
    );

    final toggle = find.byType(CupertinoSwitch);
    expect(tester.widget<CupertinoSwitch>(toggle).value, isFalse);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(tester.widget<CupertinoSwitch>(toggle).value, isTrue);

    final restored = ThemeCubit();
    addTearDown(restored.close);
    await restored.init();
    expect(restored.state.themeMode, ThemeMode.dark);
  });
}
