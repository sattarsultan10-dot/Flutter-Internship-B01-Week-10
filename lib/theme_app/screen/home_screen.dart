import 'package:advance_layout_and_responsive_design/theme_app/Provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final themeprovider = context.watch<ThemeProvider>();
    return Scaffold(
      appBar: AppBar(title: Text("Theme")),
      floatingActionButton: FloatingActionButton(
        onPressed: context.read<ThemeProvider>().toggletheme,
        child: Icon(Icons.brightness_6),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Current Theme=${themeprovider.themeMode == ThemeMode.light ? 'Light' : 'Dark'}",
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: context.read<ThemeProvider>().toggletheme,
              child: Text("Change Theme"),
            ),
          ],
        ),
      ),
    );
  }
}
