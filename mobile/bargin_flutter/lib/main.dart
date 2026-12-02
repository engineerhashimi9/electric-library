import 'package:flutter/material.dart';
import 'app/bargin_shell.dart';
import 'core/state/library_controller.dart';
import 'core/theme/bargin_theme.dart';

void main() {
  runApp(const BarginApp());
}

/// Root application widget configuring theme, RTL/LTR directionality,
/// and the reactive [LibraryController].
class BarginApp extends StatefulWidget {
  const BarginApp({super.key});

  @override
  State<BarginApp> createState() => _BarginAppState();
}

class _BarginAppState extends State<BarginApp> {
  final LibraryController _controller = LibraryController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final isFa = _controller.isFa;
        final strings = _controller.strings;

        return MaterialApp(
          title: strings.brand,
          debugShowCheckedModeBanner: false,
          theme: BarginTheme.light(isRtl: isFa),
          builder: (context, child) {
            return Directionality(
              textDirection: isFa ? TextDirection.rtl : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: BarginShell(controller: _controller),
        );
      },
    );
  }
}
