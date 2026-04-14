import 'package:advance_layout_and_responsive_design/theme_app/screen/home_screen.dart';
import 'package:advance_layout_and_responsive_design/theme_app/Provider/theme_provider.dart';
import 'package:advance_layout_and_responsive_design/theme_app/theme/dark_theme.dart';
import 'package:advance_layout_and_responsive_design/theme_app/theme/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = ThemeProvider(ThemeMode.light);
  await themeProvider.loadTheme();
  runApp(ChangeNotifierProvider(create: (_) => themeProvider, child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, ThemeProvider, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: HomeScreen(),
          themeMode: ThemeProvider.themeMode,
          theme: lighttheme,
          darkTheme: darktheme,
        );
      },
    );
  }
}
