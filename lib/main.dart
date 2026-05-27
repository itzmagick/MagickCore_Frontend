import 'package:flutter/material.dart';
import 'layouts/login.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// 1. LE POINT DE DÉPART
void main() {
  runApp(const MyApp());
}

// 2. CLASSE DE COULEURS PERSONNALISÉES
class CoreColorsPersonalizer extends ThemeExtension<CoreColorsPersonalizer> {
  final Color blue;
  final Color roseLight;
  final Color shadows;

  const CoreColorsPersonalizer({
    required this.blue,
    required this.roseLight,
    required this.shadows,
  });

  @override
  CoreColorsPersonalizer copyWith({
    Color? blue,
    Color? roseLight,
    Color? shadows,
  }) {
    return CoreColorsPersonalizer(
      blue: blue ?? this.blue,
      roseLight: roseLight ?? this.roseLight,
      shadows: shadows ?? this.shadows,
    );
  }

  @override
  ThemeExtension<CoreColorsPersonalizer> lerp(
    ThemeExtension<CoreColorsPersonalizer>? other,
    double t,
  ) => this;
}

// 3. LE CERVEAU ADMINISTRATIF
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MagickCore',

      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('fr', 'FR')],

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFFb56560),
          onPrimary: Colors.white,
          secondary: Color(0xFFfbfbfb),
          onSecondary: Color(0xFF474747),
          error: Colors.red,
          onError: Colors.white,
          surface: Color(0xFFfbfbfb),
          onSurface: Color(0xFF333333),
        ),

        // Mes couleurs personalisées
        extensions: const [
          CoreColorsPersonalizer(
            blue: Colors.blue,
            roseLight: Color(0xFFf8948e),
            shadows: Color(0xFF7A6F87),
          ),
        ],

        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),

        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          shape: Border(
            bottom: BorderSide(color: Colors.grey.shade200, width: 0.3),
          ),
        ),
      ),

      home: const Login(),
    );
  }
}
