import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bloom Counter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFCE6B88)),
        scaffoldBackgroundColor: const Color(0xFFFFF8F1),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF8F1),
          foregroundColor: Color(0xFF543A43),
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const MyHomePage(title: 'Bloom Counter'),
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
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'A little joy, one tap at a time',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: const Color(0xFF76545F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                _FlowerCounter(counter: _counter),
                const SizedBox(height: 28),
                Text(
                  'You helped this flower bloom',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF543A43),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap the + button to grow your count.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: const Color(0xFF896F77)),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        backgroundColor: const Color(0xFFCE6B88),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _FlowerCounter extends StatelessWidget {
  const _FlowerCounter({required this.counter});

  final int counter;

  Widget _petal(Color color) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 260,
      child: Stack(
        children: [
          Positioned(left: 80, top: 0, child: _petal(const Color(0xFFFFB8C6))),
          Positioned(
            left: 135,
            top: 25,
            child: _petal(const Color(0xFFFFD1A8)),
          ),
          Positioned(
            left: 160,
            top: 80,
            child: _petal(const Color(0xFFFFB8C6)),
          ),
          Positioned(
            left: 135,
            top: 135,
            child: _petal(const Color(0xFFD8C2F0)),
          ),
          Positioned(
            left: 80,
            top: 160,
            child: _petal(const Color(0xFFFFD1A8)),
          ),
          Positioned(
            left: 25,
            top: 135,
            child: _petal(const Color(0xFFFFB8C6)),
          ),
          Positioned(left: 0, top: 80, child: _petal(const Color(0xFFD8C2F0))),
          Positioned(left: 25, top: 25, child: _petal(const Color(0xFFFFD1A8))),
          Positioned(
            left: 78,
            top: 78,
            child: Container(
              width: 104,
              height: 104,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE58A),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFFF1C4), width: 5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x338C6C34),
                    blurRadius: 12,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                '$counter',
                style: const TextStyle(
                  color: Color(0xFF664E30),
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
