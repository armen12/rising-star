import 'package:flutter/material.dart';

class SendConfirmScreen extends StatelessWidget {
  const SendConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm')),
      body: const Center(child: Text('Send Confirm Screen')),
    );
  }
}
