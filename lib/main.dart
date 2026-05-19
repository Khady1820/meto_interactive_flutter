import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'screens/main_navigation.dart';
import 'providers/weather_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WeatherProvider()),
      ],
      child: const MeteoInteractiveApp(),
    ),
  );
}

class MeteoInteractiveApp extends StatelessWidget {
  const MeteoInteractiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final isDark = provider.isDarkMode;

    return MaterialApp(
      title: 'Météo Interactive',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: isDark ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: isDark ? const Color(0xFF0F1014) : const Color(0xFFF4F6F9),
        textTheme: GoogleFonts.outfitTextTheme(Theme.of(context).textTheme).apply(
          bodyColor: isDark ? Colors.white : const Color(0xFF0F1014),
          displayColor: isDark ? Colors.white : const Color(0xFF0F1014),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: isDark ? Brightness.dark : Brightness.light,
          surface: isDark ? const Color(0xFF1E1F24) : Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}
