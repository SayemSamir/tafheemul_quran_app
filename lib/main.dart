// تافهیمول کورآن / তাফহীমুল কুরআন — offline Quran & Tafsir reader.
// The full reader UI lives in the bundled single-file HTML application.
// This Flutter host only provides a secure, offline Android WebView shell.
//
// Developer credit: Gazi Sayem Uddin Samir

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

const String _readerAsset = 'assets/tafheemul-quran-v2.html';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TafheemApp());
}

class TafheemApp extends StatelessWidget {
  const TafheemApp({super.key});

  static const Color emerald = Color(0xFF0B5D45);
  static const Color deepEmerald = Color(0xFF063D2D);
  static const Color cream = Color(0xFFFBF8F1);
  static const Color gold = Color(0xFFB8860B);
  static const Color charcoal = Color(0xFF141A18);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'তাফহীমুল কুরআন',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: emerald,
          primary: emerald,
          secondary: gold,
          surface: cream,
        ),
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(
          backgroundColor: emerald,
          foregroundColor: cream,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: emerald,
          primary: emerald,
          secondary: gold,
          surface: charcoal,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: charcoal,
      ),
      themeMode: ThemeMode.system,
      home: const ReaderPage(),
    );
  }
}

class ReaderPage extends StatefulWidget {
  const ReaderPage({super.key});

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  late final WebViewController _controller;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => _setLoading(true),
          onPageFinished: (_) => _setLoading(false),
          onWebResourceError: (error) {
            if (mounted) {
              setState(() => _error = error.description);
            }
          },
          onNavigationRequest: (request) {
            final Uri? uri = Uri.tryParse(request.url);
            if (uri == null) return NavigationDecision.prevent;
            // Everything is bundled locally. Never navigate to the network.
            const allowed = <String>{'file', 'about', 'data', 'blob'};
            return allowed.contains(uri.scheme)
                ? NavigationDecision.navigate
                : NavigationDecision.prevent;
          },
        ),
      );
    _loadReader();
  }

  void _setLoading(bool value) {
    if (!mounted) return;
    setState(() => _loading = value);
  }

  Future<void> _loadReader() async {
    try {
      await _controller.loadFlutterAsset(_readerAsset);
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    }
  }

  Future<void> _confirmExit() async {
    final bool? leave = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Close the app?'),
          content: const Text('আপনি কি অ্যাপ বন্ধ করতে চান?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
    if (leave == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        if (await _controller.canGoBack()) {
          await _controller.goBack();
          return;
        }
        await _confirmExit();
      },
      child: Scaffold(
        backgroundColor: TafheemApp.cream,
        body: SafeArea(
          child: Stack(
            children: <Widget>[
              WebViewWidget(controller: _controller),
              if (_loading && _error == null)
                const Center(
                  child: CircularProgressIndicator(color: TafheemApp.emerald),
                ),
              if (_error != null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Icon(Icons.error_outline, size: 48, color: TafheemApp.gold),
                        const SizedBox(height: 12),
                        const Text('Reader could not be loaded',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(_error!, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: () {
                            setState(() => _error = null);
                            _loadReader();
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
