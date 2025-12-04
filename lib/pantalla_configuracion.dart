import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';

class Configuracion extends StatelessWidget {
  const Configuracion({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Modo claro'),
              Switch(
                value: themeProvider.themeMode == ThemeMode.light,
                onChanged: (value) {
                  themeProvider.toggleTheme(value);
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Tamaño de letra: ${themeProvider.textScale.toStringAsFixed(1)}'),
          Slider(
            value: themeProvider.textScale,
            min: 0.8,
            max: 2.0,
            divisions: 12,
            label: themeProvider.textScale.toStringAsFixed(1),
            onChanged: (value) {
              themeProvider.setTextScale(value);
            },
          ),
        ],
      ),
    );
  }
}
