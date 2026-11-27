import 'package:flutter/material.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarberReceiptScannerScreen extends StatefulWidget {
  const BarberReceiptScannerScreen({super.key});

  @override
  State<BarberReceiptScannerScreen> createState() =>
      _BarberReceiptScannerScreenState();
}

class _BarberReceiptScannerScreenState
    extends State<BarberReceiptScannerScreen> {
  final MobileScannerController _camera = MobileScannerController();
  bool _processing = false;

  @override
  void dispose() {
    _camera.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_processing) return;
    final payload = capture.barcodes
        .map((barcode) => barcode.rawValue?.trim() ?? '')
        .firstWhere((value) => value.isNotEmpty, orElse: () => '');
    if (payload.isEmpty) return;

    setState(() => _processing = true);
    await _camera.stop();
    final result = await BedrockClient().checkInWithReceipt(payload);
    if (!mounted) return;

    final success = result?['success'] == true;
    final alreadyCheckedIn = result?['alreadyCheckedIn'] == true;
    if (success) {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder:
            (context) => AlertDialog(
              backgroundColor: const Color(0xFF0C192E),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: const BorderSide(color: Color(0xFFCAA052)),
              ),
              icon: const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFFE5A93C),
                size: 36,
              ),
              title: Text(
                alreadyCheckedIn ? 'Already checked in' : 'Customer checked in',
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'serif',
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              content: Text(
                alreadyCheckedIn
                    ? 'This booking is already in your queue.'
                    : 'The customer has been marked as arrived.',
                style: const TextStyle(color: Color(0xFF8C9BB0)),
              ),
              actions: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE5A93C),
                    foregroundColor: const Color(0xFF071426),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
      );
      if (mounted) Navigator.of(context).pop(true);
      return;
    }

    final message = result?['error']?.toString().trim();
    debugPrint(
      'KeshKart check-in failed: ${message == null || message.isEmpty ? 'empty response' : message}',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C192E),
        content: Text(
          message == null || message.isEmpty
              ? 'Could not contact the check-in service. Please try again.'
              : message,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
    setState(() => _processing = false);
    await _camera.start();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071426),
      appBar: AppBar(
        title: const Text(
          'Scan customer receipt',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'serif',
            fontWeight: FontWeight.w800,
          ),
        ),
        backgroundColor: const Color(0xFF071426),
        foregroundColor: const Color(0xFFCAA052),
        elevation: 0,
      ),
      body: Stack(
        children: [
          MobileScanner(controller: _camera, onDetect: _onDetect),
          Center(
            child: Container(
              width: 252,
              height: 252,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFCAA052), width: 2.5),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE5A93C).withValues(alpha: 0.2),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 36,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.68),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'Scan the QR shown on the customer\'s KeshKart receipt to check them in.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          if (_processing)
            const ColoredBox(
              color: Color(0x66000000),
              child: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
