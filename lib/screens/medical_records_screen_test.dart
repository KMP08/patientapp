import 'package:flutter/material.dart';

class MedicalRecordsScreenTest extends StatelessWidget {
  const MedicalRecordsScreenTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Records'),
      ),
      body: const Center(
        child: Text('Medical Records Screen - Test'),
      ),
    );
  }
}

