import 'package:flutter/material.dart';
import 'scanner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("منصة استقبال الضيوف"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.qr_code_scanner,
              size: 120,
              color: Colors.indigo,
            ),

            const SizedBox(height: 20),

ElevatedButton.icon(
  onPressed: () async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ScannerScreen(),
      ),
    );

    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("تمت قراءة QR: $result"),
        ),
      );
    }
  },
  icon: const Icon(Icons.qr_code_scanner),
  label: const Text("مسح QR"),
),

            const SizedBox(height: 30),

            const Text(
              "رقم الدعوة",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const TextField(
              enabled: false,
            ),

            const SizedBox(height: 20),

            const Text(
              "اسم الضيف",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const TextField(
              enabled: false,
            ),

            const SizedBox(height: 20),

            const Text(
              "عدد المرافقين",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const TextField(
              enabled: false,
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: null,
              child: const Text("تسجيل الدخول"),
            ),
          ],
        ),
      ),
    );
  }
}