import 'package:flutter/material.dart';

class WebViewPage extends StatelessWidget {
  const WebViewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: (settings) {
        if (settings.name == '/webview') {
          final args = settings.arguments as String;
          return MaterialPageRoute(builder: (context) {
            return WebViewPage();
          });
        }
        // Define other routes here
        return null;
      },
    
    );
  }
}
