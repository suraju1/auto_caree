import 'package:flutter/material.dart';
import 'package:flutter_application_1/invoice_screen.dart';
import 'package:lottie/lottie.dart';
//import 'package:trace_and_invoice/invoice_screen.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  void scanner(context) {
  Future.delayed(const Duration(seconds: 3), () async {
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => InvoiceScreen(),
      ),
    );
  });
}

  @override
  Widget build(BuildContext context) {
    scanner(context);
    return Scaffold(
      body: Center(child: Lottie.asset("assets/animations/scanning.json")),
    );
  }
}