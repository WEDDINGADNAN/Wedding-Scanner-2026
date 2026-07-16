import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'scanner_screen.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController invitationController =
      TextEditingController();

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController companionsController =
      TextEditingController();

  bool guestLoaded = false;

  @override
  void dispose() {
    invitationController.dispose();
    nameController.dispose();
    companionsController.dispose();
    super.dispose();
  }

  Future<void> scanQr() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ScannerScreen(),
      ),
    );

    print("RESULT = $result");

    if (result == null) {
      print("RESULT IS NULL");
      return;
    }

    print("TYPE = ${result.runtimeType}");

    if (result is Map && result["success"] == true) {
      setState(() {
        invitationController.text = result["id"].toString();
        nameController.text = result["name"].toString();
        companionsController.text =
            result["companions"].toString();

        guestLoaded = true;
      });
    } else {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result["message"]?.toString() ??
                "الدعوة غير موجودة",
          ),
        ),
      );
    }
  }

  Future<void> checkIn() async {
    final result = await ApiService.checkIn(
      invitationController.text,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result["message"].toString()),
      ),
    );

    if (result["success"] == true) {
      setState(() {
        invitationController.clear();
        nameController.clear();
        companionsController.clear();
        guestLoaded = false;
      });
    }
  }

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
              onPressed: scanQr,
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text("مسح QR"),
            ),

            const SizedBox(height: 30),

            const Text(
              "رقم الدعوة",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            TextField(
              controller: invitationController,
              enabled: false,
            ),

            const SizedBox(height: 20),

            const Text(
              "اسم الضيف",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            TextField(
              controller: nameController,
              enabled: false,
            ),

            const SizedBox(height: 20),

            const Text(
              "عدد المرافقين",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            TextField(
              controller: companionsController,
              enabled: false,
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: guestLoaded ? checkIn : null,
              icon: const Icon(Icons.login),
              label: const Text("تسجيل الدخول"),
              style: ElevatedButton.styleFrom(
                minimumSize:
                    const Size(double.infinity, 55),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                appVersion,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}