import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:jocaaguraarchetype/jocaaguraarchetype.dart';

import 'app/okane_app.dart';
import 'config.dart';
import 'ui/theme/global_theme.dart';
import 'ui/views/splash_screen_view.dart';
import 'ui/views/views.dart';

/// flutter run --dart-define=OKANE_ENV=dev
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final String license = await rootBundle.loadString(
      'assets/google-fonts/OFL.txt',
    );
    yield LicenseEntryWithLineBreaks(<String>['google-fonts'], license);
  });

  runApp(
    OkaneApp(
      appManager: appManager,
      registry: pageRegistry,
      initialLocation: SplashScreenView.pageModel.toUriString(),
      lightScheme: lightColorScheme,
      darkScheme: darkColorScheme,
    ),
  );
}

extension PageManagerDebugX on PageManager {
  void debugLogStack([String tag = '']) {
    final String chain = stack.pages.map((PageModel p) => p.name).join(' > ');
    debugPrint('[STACK$tag] $chain');
  }
}
