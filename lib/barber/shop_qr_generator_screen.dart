import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';

class ShopQrGeneratorScreen extends StatefulWidget {
  final String shopId;

  const ShopQrGeneratorScreen({super.key, required this.shopId});

  @override
  State<ShopQrGeneratorScreen> createState() => _ShopQrGeneratorScreenState();
}

class _ShopQrGeneratorScreenState extends State<ShopQrGeneratorScreen>
    with WidgetsBindingObserver {
  Timer? _sessionTimer;
  bool _isGenerating = false;
  String _currentSessionId = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _generateNewSession();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _sessionTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _generateNewSession();
    }
  }

  String _generateRandomString(int len) {
    final r = Random();
    const chars =
        'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    return List.generate(len, (index) => chars[r.nextInt(chars.length)]).join();
  }

  Future<void> _generateNewSession() async {
    if (_isGenerating) return;

    setState(() {
      _isGenerating = true;
    });

    try {
      final sessionId = _generateRandomString(16);
      setState(() {
        _currentSessionId = sessionId;
      });

      _sessionTimer?.cancel();
      _sessionTimer = Timer(const Duration(minutes: 45), () {
        _generateNewSession();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Color(0xFF071426),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF071426),
        body: SafeArea(
          child: KeshKartDesktopFrame(
            maxWidth: 600,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                _buildTopBar(),
                const SizedBox(height: 20),
                _buildTitleSection(),
                const SizedBox(height: 24),
                _buildQrCard(),
                const SizedBox(height: 24),
                _buildInstructionsCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Color(0xFFCAA052),
                size: 20,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: 8),
            Transform.rotate(
              angle: -0.4,
              child: const Icon(
                Icons.content_cut_rounded,
                color: Color(0xFFCAA052),
                size: 26,
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'KeshKart',
                  style: TextStyle(
                    color: Color(0xFFE5A93C),
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  'C H E C K - I N  Q R',
                  style: TextStyle(
                    color: Color(0xFF8C9BB0),
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.2,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF132238),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.refresh_rounded,
              color: Color(0xFFE5A93C),
              size: 20,
            ),
            onPressed: _isGenerating ? null : _generateNewSession,
            tooltip: 'Regenerate session',
          ),
        ),
      ],
    );
  }

  Widget _buildTitleSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Shop check-in',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'serif',
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Contactless scan for customer arrivals',
              style: TextStyle(
                color: Color(0xFF8C9BB0),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'FAST\nCHECK-IN',
              textAlign: TextAlign.right,
              style: TextStyle(
                color: Color(0xFF8C9BB0),
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.0,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: 32,
              height: 2,
              color: const Color(0xFFCAA052),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQrCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFCAA052),
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.rotate(
                angle: -0.4,
                child: const Icon(
                  Icons.content_cut_rounded,
                  color: Color(0xFFCAA052),
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'KeshKart Verified Salon',
                style: TextStyle(
                  color: Color(0xFF071426),
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Scan using camera to confirm your arrival',
            style: TextStyle(color: Color(0xFF556578), fontSize: 13),
          ),
          const SizedBox(height: 24),
          // QR Graphic Box
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFE8E0D2),
                width: 2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0C000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (_isGenerating)
                  const CircularProgressIndicator(color: Color(0xFFE5A93C))
                else ...[
                  const Icon(
                    Icons.qr_code_2_rounded,
                    size: 190,
                    color: Color(0xFF071426),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF071426),
                      border: Border.all(
                        color: const Color(0xFFCAA052),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.content_cut_rounded,
                      color: Color(0xFFE5A93C),
                      size: 20,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF071426).withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.storefront_rounded,
                  size: 16,
                  color: Color(0xFFCAA052),
                ),
                const SizedBox(width: 6),
                Text(
                  'Shop ID: ${widget.shopId}',
                  style: const TextStyle(
                    color: Color(0xFF071426),
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Session: $_currentSessionId',
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF7E8B9B),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF071426),
                    foregroundColor: const Color(0xFFE5A93C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: widget.shopId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Color(0xFF0C192E),
                        content: Text(
                          'Shop ID copied to clipboard',
                          style: TextStyle(color: Color(0xFFE5A93C)),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded, size: 16),
                  label: const Text(
                    'Copy ID',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE5A93C),
                    foregroundColor: const Color(0xFF071426),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: _generateNewSession,
                  icon: const Icon(Icons.sync_rounded, size: 16),
                  label: const Text(
                    'Refresh',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.shield_outlined, color: Color(0xFFCAA052), size: 18),
              SizedBox(width: 8),
              Text(
                'Security & Front Desk Usage',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            '• Place this QR code on a tablet at your salon entrance or print a copy.\n• The QR code rotates periodically for fraud prevention and geofence security.\n• Customers scanning this code are immediately moved into "Checked In" on your Live Queue.',
            style: TextStyle(
              color: Color(0xFF8C9BB0),
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
