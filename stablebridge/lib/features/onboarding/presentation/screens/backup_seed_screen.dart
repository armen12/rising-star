import 'package:flutter/material.dart';

class BackupSeedScreen extends StatelessWidget {
  const BackupSeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup Seed Phrase')),
      body: const Center(child: Text('Backup Seed Screen')),
    );
  }
}
