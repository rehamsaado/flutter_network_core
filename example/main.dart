import 'package:flutter/material.dart';
import 'package:flutter_network_core/flutter_network_core.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Network Core Example',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final DioConsumer _apiConsumer;
  String _status = 'Press button to make request';

  @override
  void initState() {
    super.initState();
    // Initialize DioConsumer with base URL and optional AuthInterceptor
    _apiConsumer = DioConsumer(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      interceptors: [
        AuthInterceptor(
          tokenProvider: () async {
            return 'dummy_token_123';
          },
          logger: (msg) => debugPrint(msg),
          onUnauthorized: () async {
            debugPrint('Unauthorized callback triggered!');
            return null;
          },
        ),
      ],
    );
  }

  Future<void> _makeRequest() async {
    setState(() {
      _status = 'Loading...';
    });

    try {
      final data = await _apiConsumer.get('/todos/1');
      setState(() {
        _status = 'Success: ${data['title']}';
      });
    } on AppException catch (e) {
      final failure = exceptionToFailure(e);
      setState(() {
        _status = 'Failure: ${failure.message} (Status: ${failure.statusCode})';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Network Core Example')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _status,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _makeRequest,
                child: const Text('Fetch Todo #1'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
