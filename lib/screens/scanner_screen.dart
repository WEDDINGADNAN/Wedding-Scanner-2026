import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../services/api_service.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController controller = MobileScannerController();

  bool scanned = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _handleScan(Barcode barcode) async {
    if (scanned) return;

    if (barcode.rawValue == null) return;

    scanned = true;

    try {
      final guest = await ApiService.getGuest(barcode.rawValue!);

      debugPrint("QR = ${barcode.rawValue}");
      debugPrint("Guest = $guest");

      if (!mounted) return;

      Navigator.pop(context, guest);
    } catch (e, stack) {
      debugPrint("========== ERROR ==========");
      debugPrint(e.toString());

      debugPrint("========== STACK ==========");
      debugPrint(stack.toString());

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

      scanned = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("مسح QR"),
        centerTitle: true,
      ),
      body: MobileScanner(
        controller: controller,
        onDetect: (capture) async {
          await _handleScan(capture.barcodes.first);
        },
      ),
    );
  }
}