import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';

class BarberPromotionsScreen extends StatefulWidget {
  const BarberPromotionsScreen({super.key});

  @override
  State<BarberPromotionsScreen> createState() => _BarberPromotionsScreenState();
}

class _BarberPromotionsScreenState extends State<BarberPromotionsScreen> {
  List<Map<String, dynamic>> _offers = [];
  bool _loading = true;
  String? _error;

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
    final result = await BedrockClient.instance.keshKartPromotions();
    if (!mounted) return;
    if (result == null || result['promotions'] is! List) {
      setState(() {
        _loading = false;
        _error = result?['error']?.toString() ?? 'Unable to load promotions.';
      });
      return;
    }
    setState(() {
      _offers =
          (result['promotions'] as List)
              .whereType<Map>()
              .map((offer) => Map<String, dynamic>.from(offer))
              .toList();
      _loading = false;
    });
  }

  Future<void> _edit([Map<String, dynamic>? offer]) async {
    final title = TextEditingController(
      text: offer?['title']?.toString() ?? '',
    );
    final label = TextEditingController(
      text: offer?['offer_label']?.toString() ?? '',
    );
    final description = TextEditingController(
      text: offer?['description']?.toString() ?? '',
    );
    final initialStart =
        DateTime.tryParse(offer?['starts_at']?.toString() ?? '')?.toLocal() ??
        DateTime.now();
    final initialEnd =
        DateTime.tryParse(offer?['ends_at']?.toString() ?? '')?.toLocal() ??
        DateTime.now().add(const Duration(days: 7));
    var start = initialStart;
    var end = initialEnd;
    var active = offer?['is_active'] != false;

    final values = await showDialog<Map<String, dynamic>>(
      context: context,
      builder:
          (context) => StatefulBuilder(
            builder:
                (context, setDialogState) => AlertDialog(
                  backgroundColor: const Color(0xFF0C192E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: const BorderSide(color: Color(0xFFCAA052), width: 1),
                  ),
                  title: Text(
                    offer == null ? 'Create promotion' : 'Edit promotion',
                    style: const TextStyle(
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
                        _dialogField(
                          controller: title,
                          label: 'Promotion headline',
                          hint: 'e.g. Festival Grooming Special',
                          textCapitalization: TextCapitalization.sentences,
                        ),
                        const SizedBox(height: 12),
                        _dialogField(
                          controller: label,
                          label: 'Badge / Discount label',
                          hint: 'e.g. 20% OFF, FLAT ₹100',
                          textCapitalization: TextCapitalization.characters,
                        ),
                        const SizedBox(height: 12),
                        _dialogField(
                          controller: description,
                          label: 'Terms & conditions (optional)',
                          hint: 'e.g. Valid on haircut + beard combos',
                          maxLines: 2,
                          textCapitalization: TextCapitalization.sentences,
                        ),
                        const SizedBox(height: 14),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                          tileColor: const Color(0xFF071426),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
                          ),
                          title: const Text('Start date', style: TextStyle(color: Colors.white70, fontSize: 13)),
                          trailing: Text(
                            DateFormat('d MMM, h:mm a').format(start),
                            style: const TextStyle(color: Color(0xFFE5A93C), fontWeight: FontWeight.w800),
                          ),
                          onTap: () async {
                            final day = await showDatePicker(
                              context: context,
                              initialDate: start,
                              firstDate: DateTime.now().subtract(const Duration(days: 1)),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (day != null) {
                              setDialogState(
                                () => start = DateTime(
                                  day.year,
                                  day.month,
                                  day.day,
                                  start.hour,
                                  start.minute,
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 8),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                          tileColor: const Color(0xFF071426),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
                          ),
                          title: const Text('End date', style: TextStyle(color: Colors.white70, fontSize: 13)),
                          trailing: Text(
                            DateFormat('d MMM, h:mm a').format(end),
                            style: const TextStyle(color: Color(0xFFE5A93C), fontWeight: FontWeight.w800),
                          ),
                          onTap: () async {
                            final day = await showDatePicker(
                              context: context,
                              initialDate: end.isBefore(DateTime.now()) ? DateTime.now() : end,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 366)),
                            );
                            if (day != null) {
                              setDialogState(
                                () => end = DateTime(
                                  day.year,
                                  day.month,
                                  day.day,
                                  end.hour,
                                  end.minute,
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF071426),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Visible to customers', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                              Switch(
                                value: active,
                                activeThumbColor: const Color(0xFFE5A93C),
                                activeTrackColor: const Color(0xFF071426),
                                inactiveThumbColor: const Color(0xFF8C9BB0),
                                onChanged: (value) => setDialogState(() => active = value),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel', style: TextStyle(color: Color(0xFF8C9BB0))),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE5A93C),
                        foregroundColor: const Color(0xFF071426),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(context, {
                        if (offer?['id'] != null) 'id': offer!['id'],
                        'title': title.text.trim(),
                        'offer_label': label.text.trim(),
                        'description': description.text.trim(),
                        'starts_at': start.toUtc().toIso8601String(),
                        'ends_at': end.toUtc().toIso8601String(),
                        'is_active': active,
                      }),
                      child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ],
                ),
          ),
    );

    title.dispose();
    label.dispose();
    description.dispose();
    if (values == null) return;

    final result = await BedrockClient.instance.keshKartPromotions(
      changes: values,
    );
    if (!mounted) return;
    if (result == null || result['promotion'] is! Map) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Promotion was not saved.',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    await _load();
  }

  static Widget _dialogField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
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
          maxLines: maxLines,
          textCapitalization: textCapitalization,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF556578)),
            filled: true,
            fillColor: const Color(0xFF071426),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5A93C), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _delete(Map<String, dynamic> offer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: const Color(0xFF0C192E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: Color(0xFFCAA052), width: 1),
            ),
            title: const Text(
              'Remove promotion?',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'serif',
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            content: Text(
              '${offer['title']} will no longer be visible to customers.',
              style: const TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Keep', style: TextStyle(color: Color(0xFF8C9BB0))),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Remove', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
    );
    if (confirmed != true) return;
    final result = await BedrockClient.instance.keshKartPromotions(
      changes: {'id': offer['id'], 'delete': true},
    );
    if (!mounted) return;
    if (result?['success'] != true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Promotion was not removed.',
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
    final activeCount = _offers.where((o) => o['is_active'] != false).length;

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
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 20),
                  _buildTitleSection(),
                  const SizedBox(height: 18),
                  _buildStatusStrip(activeCount),
                  const SizedBox(height: 20),
                  if (_loading && _offers.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE5A93C),
                        ),
                      ),
                    )
                  else if (_error != null && _offers.isEmpty)
                    _buildErrorState()
                  else if (_offers.isEmpty)
                    _buildEmptyState()
                  else
                    for (final offer in _offers) ...[
                      _buildOfferCard(offer),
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
                  'P R O M O T I O N S',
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
            tooltip: 'Refresh offers',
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
              'Promotions',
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
              'Customer discounts & seasonal offers',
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
              'BOOST\nVISITS',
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

  Widget _buildStatusStrip(int activeCount) {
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
                Icons.local_offer_rounded,
                color: Color(0xFFCAA052),
                size: 18,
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
              const SizedBox(width: 4),
              const Text(
                'offers visible',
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
            onPressed: () => _edit(),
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
              'Create offer',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfferCard(Map<String, dynamic> offer) {
    final title = offer['title']?.toString() ?? 'Special Offer';
    final label = offer['offer_label']?.toString() ?? 'SPECIAL';
    final description = offer['description']?.toString() ?? '';
    final isActive = offer['is_active'] != false;
    final end = DateTime.tryParse(offer['ends_at']?.toString() ?? '')?.toLocal();

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8E0D2)),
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
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF071426),
                  border: Border.all(color: const Color(0xFFCAA052), width: 1.5),
                ),
                child: const Icon(
                  Icons.local_offer_rounded,
                  color: Color(0xFFE5A93C),
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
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
                        color: const Color(0xFFCAA052).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        label,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF8C5D00),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF4CAF50).withValues(alpha: 0.15)
                      : Colors.grey.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isActive ? 'LIVE' : 'PAUSED',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: isActive ? const Color(0xFF2E7D32) : const Color(0xFF757575),
                  ),
                ),
              ),
            ],
          ),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(color: Color(0xFF556578), fontSize: 13),
            ),
          ],
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFE8E0D2), height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.event_outlined, size: 14, color: Color(0xFFCAA052)),
              const SizedBox(width: 6),
              Text(
                end == null ? 'No expiry' : 'Ends ${DateFormat('d MMM, h:mm a').format(end)}',
                style: const TextStyle(
                  color: Color(0xFF556578),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF071426),
                  foregroundColor: const Color(0xFFE5A93C),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _edit(offer),
                icon: const Icon(Icons.edit_outlined, size: 14),
                label: const Text('Edit', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
              ),
              const SizedBox(width: 8),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                onPressed: () => _delete(offer),
                child: const Text('Remove', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ],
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
              Icons.local_offer_rounded,
              color: Color(0xFFE5A93C),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No promotions active right now',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Create special discounts or combo packages to attract customers to your shop.',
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
