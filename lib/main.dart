import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_ej2/personasProvider.dart';
import 'theme_provider.dart';
import 'pantalla_formulario.dart';
import 'pantalla_visor.dart';
import 'pantalla_configuracion.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final personasProvider = PersonasProvider();
  await personasProvider.initDb();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => personasProvider),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    final screens = const [
      Formulario(),
      Visor(),
      Configuracion(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaleFactor: themeProvider.textScale,
          ),
          child: child!,
        );
      },
      home: Scaffold(
        body: screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.edit), label: 'Formulario'),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Visor'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Config'),
          ],
        ),
      ),
    );
  }
}
