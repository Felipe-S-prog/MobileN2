import 'package:dev_venture/offline/services/connectivity_watcher.dart';
import 'package:dev_venture/offline/services/retry_queue.dart';
import 'package:dev_venture/offline/storage/local_queue_storage.dart';
import 'package:dev_venture/theme/dark_theme.dart';
import 'package:dev_venture/theme/light_theme.dart';
import 'package:dev_venture/screens/theme_demo.dart';
import 'package:flutter/material.dart';

late RetryQueue retryQueue;
late ConnectivityWatcher connectivityWatcher;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa storage e fila de retry
  final storage = LocalQueueStorage();
  await storage.init();

  retryQueue = RetryQueue(storage);

  connectivityWatcher = ConnectivityWatcher(
    retryQueue: retryQueue,
    sender: (record) async {
      // Aqui será integrado com Firebase depois
      debugPrint('Enviando registro: ${record.type} - ${record.id}');
    },
  );

  connectivityWatcher.start();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevVenture',
      theme: AppLightTheme.theme,
      darkTheme: AppDarkTheme.theme,
      themeMode: ThemeMode.system,
      home: const MyHomePage(title: 'DevVenture'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
            tooltip: 'Open theme demo',
            icon: const Icon(Icons.palette),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ThemeDemoPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}