import 'package:flutter/material.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/login.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shown when a barber opens the customer web experience.
class BarberMobileOnlyScreen extends StatelessWidget {
  const BarberMobileOnlyScreen({super.key});

  static final Uri _playStoreUrl = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.keshkart.barber',
  );

  Future<void> _useAnotherMobile(BuildContext context) async {
    await BedrockClient.instance.logout();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LogInScreen()),
      (route) => false,
    );
  }

  Future<void> _openPlayStore(BuildContext context) async {
    final opened = await launchUrl(
      _playStoreUrl,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open Google Play.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFF091426),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.content_cut_rounded,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'KeshKart for barbers lives in the mobile app',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF091426),
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Use the KeshKart Barber app to manage bookings and scan customer receipts at check-in.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF5B6472), height: 1.45),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _openPlayStore(context),
                    icon: const Icon(Icons.shop_rounded),
                    label: const Text('Get KeshKart Barber on Google Play'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _useAnotherMobile(context),
                    icon: const Icon(Icons.switch_account_rounded),
                    label: const Text('Sign in with another mobile number'),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _useAnotherMobile(context),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Log out'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
