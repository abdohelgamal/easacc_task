import 'dart:async';
import 'package:easacc_task/presentation/components/common_appbar.dart';
import 'package:easacc_task/presentation/components/my_textfield.dart';
import 'package:flutter/material.dart';
import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewBrowserScreen extends StatefulWidget {
  const WebviewBrowserScreen({super.key, required this.link});

  final String link;

  @override
  State<WebviewBrowserScreen> createState() => _WebviewBrowserScreenState();
}

class _WebviewBrowserScreenState extends State<WebviewBrowserScreen> {
  late WebViewController webViewController;
  late ValueNotifier<double> _progressNotifier;
  late ValueNotifier<bool> _isLoadingNotifier; // New notifier for loading state
  Timer? _loadingTimer; // Timer for automatic reset
  bool didNavigate = false;
  final TextEditingController link = TextEditingController();

  @override
  void initState() {
    super.initState();
    _progressNotifier = ValueNotifier<double>(0.05);
    _isLoadingNotifier = ValueNotifier<bool>(false); // Initialize to false
    webViewController = WebViewController();
    link.text = widget.link;
    Future.microtask(() async {
      await webViewController.clearCache();
      await webViewController.clearLocalStorage();
      webViewController
        ..setBackgroundColor(ColorsManager.white)
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {
              _progressNotifier.value = (progress.clamp(5, 100)) / 100;
            },
            onPageFinished: (String url) {
              _isLoadingNotifier.value =
                  false; // Reset loading state on load stop
              _loadingTimer?.cancel(); // Cancel the timer
            },
            onNavigationRequest: (request) {
              link.text = request.url;
              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse(widget.link));
    });
  }

  @override
  void dispose() {
    link.dispose();
    _progressNotifier.dispose();
    _isLoadingNotifier.dispose(); // Dispose the new notifier
    _loadingTimer?.cancel(); // Cancel the timer if it's active
    super.dispose();
  }

  void _startLoadingTimer() {
    _loadingTimer?.cancel(); // Cancel any existing timer
    _loadingTimer = Timer(const Duration(seconds: 5), () {
      if (_isLoadingNotifier.value) {
        _isLoadingNotifier.value =
            false; // Reset loading state if timer expires
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        title: '',
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: _isLoadingNotifier,
            builder: (context, isLoading, child) {
              return IconButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        _isLoadingNotifier.value = true;
                        _startLoadingTimer(); // Start the timer
                        webViewController.reload();
                      },
                icon: isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            MyTextField(
              controller: link,
              onSubmit: (text) {
                if (!text.startsWith('https://') &&
                    !text.startsWith('http://')) {
                  link.text = 'http://$text';
                } else {
                  link.text = text;
                }
                webViewController.loadRequest(Uri.parse(link.text));
              },
            ),
            ValueListenableBuilder<double>(
              valueListenable: _progressNotifier,
              builder: (context, progress, child) {
                return LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey,
                  color: Colors.blue,
                );
              },
            ),
            Expanded(child: WebViewWidget(controller: webViewController)),
          ],
        ),
      ),
    );
  }
}
