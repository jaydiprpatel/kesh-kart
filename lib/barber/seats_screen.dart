import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';
import '../bedrock_client.dart';

class BarberSeatsScreen extends StatefulWidget {
  const BarberSeatsScreen({super.key});

  @override
  State<BarberSeatsScreen> createState() => _BarberSeatsScreenState();
}

class _BarberSeatsScreenState extends State<BarberSeatsScreen> {
  List<Map<String, dynamic>> _seats = [];
  bool _busy = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await BedrockClient.instance.keshKartSeats();
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (result == null || result['error'] != null) {
        _error = result?['error']?.toString() ?? 'Unable to load seats.';
      } else {
        _seats =
            (result['seats'] as List)
                .map((e) => Map<String, dynamic>.from(e))
                .toList();
      }
    });
  }

  Future<void> _save(Map<String, dynamic> changes) async {
    if (_busy) return;
    setState(() => _busy = true);
    final result = await BedrockClient.instance.keshKartSeats(changes: changes);
    if (!mounted) return;
    setState(() => _busy = false);
    if (result == null || result['error'] != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Could not save the seat.',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    await _load();
  }

  Future<void> _edit([Map<String, dynamic>? seat]) async {
    var enteredName = seat?['name']?.toString() ?? '';
    final controller = TextEditingController(text: enteredName);

    final name = await showDialog<String>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF0C192E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: Color(0xFFCAA052), width: 1),
            ),
            title: Text(
              seat == null ? 'Add salon seat' : 'Rename seat',
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'serif',
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Active seats appear to customers and are reserved for booked times.',
                  style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Seat name',
                  style: TextStyle(
                    color: Color(0xFFCAA052),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: controller,
                  autofocus: true,
                  maxLength: 60,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'e.g. Chair 1, VIP Station',
                    hintStyle: const TextStyle(color: Color(0xFF556578)),
                    filled: true,
                    fillColor: const Color(0xFF071426),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    counterStyle: const TextStyle(color: Color(0xFF556578)),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFFE5A93C),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Color(0xFF8C9BB0)),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5A93C),
                  foregroundColor: const Color(0xFF071426),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                onPressed: () {
                  final text = controller.text.trim();
                  if (text.isNotEmpty) {
                    Navigator.pop(context, text);
                  }
                },
                child: const Text(
                  'Save',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
    );

    controller.dispose();
    if (!mounted || name == null) return;
    await _save({
      if (seat != null) 'id': seat['id'],
      'name': name,
      'is_active': seat?['is_active'] ?? true,
    });
  }

  Future<void> _delete(Map<String, dynamic> seat) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF0C192E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: Color(0xFFCAA052), width: 1),
            ),
            title: Text(
              'Delete ${seat['name']}?',
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'serif',
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            content: const Text(
              'This removes the seat from your salon list. Existing appointments will remain untouched.',
              style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text(
                  'Keep seat',
                  style: TextStyle(color: Color(0xFF8C9BB0)),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Delete',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
    );
    if (mounted && confirmed == true) {
      await _save({'id': seat['id'], 'delete': true});
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = _seats.where((s) => s['is_active'] == true).length;
    final totalCount = _seats.length;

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
            child: RefreshIndicator(
              color: const Color(0xFFE5A93C),
              backgroundColor: const Color(0xFF132238),
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 20),
                  _buildTitleSection(),
                  const SizedBox(height: 18),
                  _buildStatusStrip(activeCount, totalCount),
                  const SizedBox(height: 20),
                  if (_busy && _seats.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE5A93C),
                        ),
                      ),
                    )
                  else if (_error != null && _seats.isEmpty)
                    _buildErrorState()
                  else if (_seats.isEmpty)
                    _buildEmptyState()
                  else
                    for (final seat in _seats) ...[
                      _buildSeatCard(seat),
                      const SizedBox(height: 14),
                    ],
                ],
              ),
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
                  'S A L O N  S E A T S',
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
            onPressed: _busy ? null : _load,
            tooltip: 'Refresh seats',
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
              'Salon seats',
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
              'Chairs & stations · Manage salon capacity',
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
              'PREMIUM\nCOMFORT',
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

  Widget _buildStatusStrip(int activeCount, int totalCount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.chair_alt_rounded,
                color: Color(0xFFCAA052),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                '$activeCount active',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'of $totalCount seats',
                style: const TextStyle(
                  color: Color(0xFF8C9BB0),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: _busy ? null : () => _edit(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5A93C),
              foregroundColor: const Color(0xFF071426),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.add_rounded, size: 16),
            label: const Text(
              'Add seat',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeatCard(Map<String, dynamic> seat) {
    final isActive = seat['is_active'] == true;
    final name = seat['name']?.toString() ?? 'Seat';

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? const Color(0xFFE8E0D2) : const Color(0xFFE8E0D2).withValues(alpha: 0.6),
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          // Chair Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive
                  ? const Color(0xFF071426)
                  : const Color(0xFF132238).withValues(alpha: 0.2),
              border: Border.all(
                color: isActive ? const Color(0xFFCAA052) : const Color(0xFF8C9BB0),
                width: 1.5,
              ),
            ),
            child: Icon(
              Icons.chair_rounded,
              color: isActive ? const Color(0xFFE5A93C) : const Color(0xFF8C9BB0),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF071426),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFF4CAF50).withValues(alpha: 0.15)
                        : Colors.grey.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    isActive ? 'AVAILABLE' : 'OUT OF SERVICE',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                      color: isActive ? const Color(0xFF2E7D32) : const Color(0xFF757575),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Toggle Switch
          Switch(
            value: isActive,
            activeThumbColor: const Color(0xFFE5A93C),
            activeTrackColor: const Color(0xFF071426),
            inactiveThumbColor: const Color(0xFF8C9BB0),
            inactiveTrackColor: const Color(0xFFECE4D6),
            onChanged: _busy
                ? null
                : (value) => _save({...seat, 'is_active': value}),
          ),
          const SizedBox(width: 4),
          // Edit
          IconButton(
            tooltip: 'Rename seat',
            icon: const Icon(
              Icons.edit_outlined,
              color: Color(0xFF556578),
              size: 20,
            ),
            onPressed: _busy ? null : () => _edit(seat),
          ),
          // Delete
          IconButton(
            tooltip: 'Delete seat',
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: Colors.redAccent,
              size: 20,
            ),
            onPressed: _busy ? null : () => _delete(seat),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF132238),
              border: Border.all(color: const Color(0xFFCAA052), width: 1.5),
            ),
            child: const Icon(
              Icons.chair_rounded,
              color: Color(0xFFE5A93C),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No salon seats added yet',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Add your styling chairs or stations so customer bookings are allocated properly.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF132238),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          const Icon(Icons.error_outline_rounded, size: 36, color: Colors.redAccent),
          const SizedBox(height: 12),
          Text(
            _error!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5A93C),
              foregroundColor: const Color(0xFF071426),
            ),
            onPressed: _load,
            child: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}
