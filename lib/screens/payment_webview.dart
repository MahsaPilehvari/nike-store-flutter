import 'package:nike_store/screens/receipt/payment_receipt_screen.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:flutter/material.dart';

class PaymentWebViewScreen extends StatefulWidget {
  final String bankGatewayUrl;
  final int orderId;

  const PaymentWebViewScreen({
    super.key,
    required this.bankGatewayUrl,
    required this.orderId,
  });

  @override
  State<PaymentWebViewScreen> createState() => _PaymentWebViewScreenState();
}

class _PaymentWebViewScreenState extends State<PaymentWebViewScreen> {
  late final WebViewController _controller;
  bool _navigated = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.bankGatewayUrl))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });

            debugPrint('Page started loading: $url');
            if (!_navigated && url.contains("7learn")) {
              _navigated = true;
              Future.delayed(const Duration(seconds: 5)).then((_) {
                if (mounted) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) =>
                          PaymentReceiptScreen(orderId: widget.orderId),
                    ),
                  );
                }
              });
            }
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });

            debugPrint('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('''
              Page resource error:
              Code: ${error.errorCode}
              Description: ${error.description}
              Url: ${error.url}
            ''');
          },

          onNavigationRequest: (NavigationRequest request) {
            final String url = request.url;
            debugPrint('Navigation requested to: $url');
            return NavigationDecision.navigate;
          },
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('صفحه پرداخت')),
      body: Column(
        children: [
          if (isLoading)
            const LinearProgressIndicator(
              minHeight: 3,
              color: Colors.blueAccent,
              backgroundColor: Colors.white,
            ),
          Expanded(child: WebViewWidget(controller: _controller)),
        ],
      ),
    );
  }
}
