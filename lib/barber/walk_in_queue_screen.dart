import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';

class BarberWalkInQueueScreen extends StatefulWidget {
  const BarberWalkInQueueScreen({super.key});

  @override
  State<BarberWalkInQueueScreen> createState() =>
      _BarberWalkInQueueScreenState();
}

class _BarberWalkInQueueScreenState extends State<BarberWalkInQueueScreen> {
  List<Map<String, dynamic>> _walkIns = [];
  bool _loading = true;
  String? _error;
  final Set<String> _saving = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final result = await BedrockClient.instance.keshKartWalkIns();
    if (!mounted) return;
    if (result == null || result['walk_ins'] is! List) {
      setState(() {
        _loading = false;
        _error = result?['error']?.toString() ?? 'Unable to load walk-ins.';
      });
      return;
    }
    setState(() {
      _walkIns =
          (result['walk_ins'] as List)
              .whereType<Map>()
              .map((item) => Map<String, dynamic>.from(item))
              .toList();
      _loading = false;
    });
  }

  Future<void> _addWalkIn() async {
    final name = TextEditingController();
    final service = TextEditingController(text: 'Haircut');
    final minutes = TextEditingController(text: '30');

    final values = await showDialog<Map<String, dynamic>>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF0C192E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: Color(0xFFCAA052), width: 1),
            ),
            title: const Text(
              'Add walk-in customer',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'serif',
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quick entry for customers arriving directly at your salon.',
                    style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
                  ),
                  const SizedBox(height: 18),
                  _buildDialogTextField(
                    controller: name,
                    label: 'Customer name',
                    hint: 'e.g. Rahul Sharma',
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                  ),
                  const SizedBox(height: 14),
                  _buildDialogTextField(
                    controller: service,
                    label: 'Service name',
                    hint: 'e.g. Haircut & Beard',
                    textCapitalization: TextCapitalization.words,
                  ),
                  const SizedBox(height: 14),
                  _buildDialogTextField(
                    controller: minutes,
                    label: 'Estimated duration (minutes)',
                    hint: '30',
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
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
                  final trimmedName = name.text.trim();
                  if (trimmedName.isEmpty) return;
                  Navigator.pop(context, {
                    'customer_name': trimmedName,
                    'service_name': service.text.trim().isNotEmpty
                        ? service.text.trim()
                        : 'Haircut',
                    'estimated_minutes':
                        int.tryParse(minutes.text.trim()) ?? 30,
                  });
                },
                child: const Text(
                  'Add to queue',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
    );

    name.dispose();
    service.dispose();
    minutes.dispose();
    if (values == null) return;

    final result = await BedrockClient.instance.keshKartWalkIns(
      changes: values,
    );
    if (!mounted) return;
    if (result == null || result['walk_in'] is! Map) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Walk-in was not added.',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    await _load();
  }

  static Widget _buildDialogTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    bool autofocus = false,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFCAA052),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          autofocus: autofocus,
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF556578)),
            filled: true,
            fillColor: const Color(0xFF071426),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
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
    );
  }

  Future<void> _setStatus(Map<String, dynamic> entry, String status) async {
    final id = entry['id']?.toString() ?? '';
    if (id.isEmpty || _saving.contains(id)) return;
    setState(() => _saving.add(id));
    final result = await BedrockClient.instance.keshKartWalkIns(
      changes: {'id': id, 'status': status},
    );
    if (!mounted) return;
    setState(() => _saving.remove(id));
    if (result == null || result['walk_in'] is! Map) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Queue update failed.',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final waitingCount = _walkIns
        .where((w) => (w['status'] ?? 'waiting') == 'waiting')
        .length;
    final servingCount = _walkIns
        .where((w) => (w['status'] ?? '') == 'serving')
        .length;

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
                  _buildStatusStrip(waitingCount, servingCount),
                  const SizedBox(height: 20),
                  if (_loading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE5A93C),
                        ),
                      ),
                    )
                  else if (_error != null)
                    _buildErrorState()
                  else if (_walkIns.isEmpty)
                    _buildEmptyState()
                  else
                    for (final item in _walkIns) ...[
                      _buildWalkInCard(item),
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
                  'W A L K - I N  Q U E U E',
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
            onPressed: _loading ? null : _load,
            tooltip: 'Refresh queue',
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
              'Walk-in queue',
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
              'Realtime arrivals · Unscheduled visits',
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
              'FAIR & FAST\nSERVICE',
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

  Widget _buildStatusStrip(int waitingCount, int servingCount) {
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
                Icons.people_outline_rounded,
                color: Color(0xFF8C9BB0),
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                '$waitingCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'waiting',
                style: TextStyle(
                  color: Color(0xFF8C9BB0),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Container(
            width: 1,
            height: 18,
            color: Colors.white.withValues(alpha: 0.12),
          ),
          const SizedBox(width: 14),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.content_cut_rounded,
                color: Color(0xFFE5A93C),
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                '$servingCount',
                style: const TextStyle(
                  color: Color(0xFFE5A93C),
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'serving',
                style: TextStyle(
                  color: Color(0xFF8C9BB0),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: _addWalkIn,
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
              'Add walk-in',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWalkInCard(Map<String, dynamic> entry) {
    final id = entry['id']?.toString() ?? '';
    final status = entry['status']?.toString() ?? 'waiting';
    final isServing = status == 'serving';
    final saving = _saving.contains(id);
    final wait = entry['estimated_wait_minutes'] as num? ?? 0;
    final position = entry['position'] as num? ?? 1;
    final service = entry['service_name']?.toString().trim() ?? 'Haircut';
    final duration = entry['estimated_minutes'] ?? 30;
    final name = entry['customer_name']?.toString() ?? 'Customer';

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isServing ? const Color(0xFFE5A93C) : const Color(0xFFE8E0D2),
          width: isServing ? 2 : 1,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Position Avatar
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isServing
                      ? const Color(0xFFE5A93C)
                      : const Color(0xFF071426),
                ),
                alignment: Alignment.center,
                child: Text(
                  '#$position',
                  style: TextStyle(
                    color: isServing ? const Color(0xFF071426) : Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 12),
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
                    const SizedBox(height: 2),
                    Text(
                      service,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF556578),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusPill(status, wait),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: Color(0xFFE8E0D2), height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.schedule_rounded,
                size: 16,
                color: Color(0xFFCAA052),
              ),
              const SizedBox(width: 6),
              Text(
                '$duration mins duration',
                style: const TextStyle(
                  color: Color(0xFF556578),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (wait > 0 && !isServing) ...[
                const SizedBox(width: 14),
                const Icon(
                  Icons.hourglass_top_rounded,
                  size: 16,
                  color: Color(0xFFE5A93C),
                ),
                const SizedBox(width: 4),
                Text(
                  '~$wait mins wait',
                  style: const TextStyle(
                    color: Color(0xFF8C5D00),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          if (saving)
            const Center(
              child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Color(0xFFE5A93C),
                ),
              ),
            )
          else
            Row(
              children: [
                if (!isServing)
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF071426),
                        foregroundColor: const Color(0xFFE5A93C),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      onPressed: () => _setStatus(entry, 'serving'),
                      icon: const Icon(Icons.play_arrow_rounded, size: 18),
                      label: const Text(
                        'Start service',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                if (isServing)
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      onPressed: () => _setStatus(entry, 'completed'),
                      icon: const Icon(Icons.done_all_rounded, size: 18),
                      label: const Text(
                        'Complete',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                const SizedBox(width: 10),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF8C9BB0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                  onPressed: () => _setStatus(entry, 'cancelled'),
                  child: const Text(
                    'Remove',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildStatusPill(String status, num wait) {
    if (status == 'serving') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFE5A93C),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'SERVING NOW',
          style: TextStyle(
            color: Color(0xFF071426),
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF071426).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'IN QUEUE',
        style: const TextStyle(
          color: Color(0xFF556578),
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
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
              Icons.people_outline_rounded,
              color: Color(0xFFE5A93C),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No walk-in customers waiting',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Tap "+ Add walk-in" to quickly add arriving customers into your queue.',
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
