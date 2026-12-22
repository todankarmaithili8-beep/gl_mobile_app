
import 'package:flutter/material.dart';
import 'package:gl_mobile_app/src/features/trip/ui/trip_details_screen.dart';

class SkipSupplierScreen extends StatefulWidget {
  final String supplierName;

  const SkipSupplierScreen({
    super.key,
    required this.supplierName,
  });

  @override
  State<SkipSupplierScreen> createState() =>
      _SkipSupplierScreenState();
}

class _SkipSupplierScreenState
    extends State<SkipSupplierScreen> {
  final TextEditingController _reasonController =
  TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _submitReason() {
    if (_reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter skip reason'),
        ),
      );
      return;
    }

    Navigator.pop(context, _reasonController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skip Supplier'),
        backgroundColor: const Color(0xFF10466B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.supplierName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Skip Reason',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _reasonController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Enter reason for skipping supplier',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitReason,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10466B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
                child: const Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}