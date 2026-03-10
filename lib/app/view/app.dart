import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/l10n/l10n.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xff141414),
        appBarTheme: AppBarTheme(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const ScrollMechanicsMilestone4Screen(),
    );
  }
}
