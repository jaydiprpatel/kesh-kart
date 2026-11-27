import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';

class BarberStaffManagementScreen extends StatefulWidget {
  const BarberStaffManagementScreen({super.key});

  @override
  State<BarberStaffManagementScreen> createState() =>
      _BarberStaffManagementScreenState();
}

class _BarberStaffManagementScreenState
    extends State<BarberStaffManagementScreen> {
  static const _days = [
    ('mon', 'Mon'),
    ('tue', 'Tue'),
    ('wed', 'Wed'),
    ('thu', 'Thu'),
    ('fri', 'Fri'),
    ('sat', 'Sat'),
    ('sun', 'Sun'),
  ];

  List<Map<String, dynamic>> _staff = const [];
  List<Map<String, dynamic>> _seats = const [];
  bool _loading = true;
  bool _saving = false;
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
    final result = await BedrockClient.instance.keshKartStaff();
    if (!mounted) return;
    if (result == null || result['error'] != null) {
      setState(() {
        _loading = false;
        _error = result?['error']?.toString() ?? 'Could not load your staff.';
      });
      return;
    }
    setState(() {
      _loading = false;
      _staff = _maps(result['staff']);
      _seats = _maps(result['seats']);
    });
  }

  List<Map<String, dynamic>> _maps(dynamic raw) =>
      raw is List
          ? raw
              .whereType<Map>()
              .map((value) => Map<String, dynamic>.from(value))
              .toList()
          : const [];

  Map<String, dynamic> _scheduleFor(Map<String, dynamic>? member) {
    final raw = member?['weekly_schedule'];
    final schedule =
        raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
    return {
      for (final day in _days)
        day.$1:
            schedule[day.$1] is Map
                ? Map<String, dynamic>.from(schedule[day.$1] as Map)
                : {'enabled': true, 'start': '09:00', 'end': '20:00'},
    };
  }

  Future<void> _edit([Map<String, dynamic>? member]) async {
    final name = TextEditingController(text: member?['name']?.toString() ?? '');
    final role = TextEditingController(
      text: member?['role']?.toString() ?? 'Stylist',
    );
    final schedule = _scheduleFor(member);
    final first = schedule.values.whereType<Map>().cast<Map>().firstWhere(
      (value) => value['enabled'] == true,
      orElse: () => {'start': '09:00', 'end': '20:00'},
    );
    final start = TextEditingController(
      text: first['start']?.toString() ?? '09:00',
    );
    final end = TextEditingController(
      text: first['end']?.toString() ?? '20:00',
    );
    var active = member?['is_active'] != false;
    String? seatId = member?['seat_id']?.toString();

    final result = await showDialog<Map<String, dynamic>>(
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
                    member == null ? 'Add professional' : 'Edit profile',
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
                        _dialogField(controller: name, label: 'Full name', hint: 'e.g. Vikram Verma'),
                        const SizedBox(height: 12),
                        _dialogField(controller: role, label: 'Role / Specialty', hint: 'e.g. Master Stylist'),
                        const SizedBox(height: 12),
                        const Text(
                          'Assigned chair / station',
                          style: TextStyle(
                            color: Color(0xFFCAA052),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF071426),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String?>(
                              isExpanded: true,
                              value: _seats.any((s) => s['id']?.toString() == seatId) ? seatId : null,
                              hint: const Text('Floating / Any available chair', style: TextStyle(color: Color(0xFF556578))),
                              dropdownColor: const Color(0xFF0C192E),
                              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFFE5A93C)),
                              style: const TextStyle(color: Colors.white, fontSize: 14),
                              items: [
                                const DropdownMenuItem<String?>(
                                  value: null,
                                  child: Text('Floating / Any available chair'),
                                ),
                                ..._seats.map(
                                  (seat) => DropdownMenuItem<String?>(
                                    value: seat['id']?.toString(),
                                    child: Text(seat['name']?.toString() ?? 'Chair'),
                                  ),
                                ),
                              ],
                              onChanged: (value) => setDialogState(() => seatId = value),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Working days',
                          style: TextStyle(
                            color: Color(0xFFCAA052),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: _days.map((day) {
                            final enabled = schedule[day.$1]['enabled'] == true;
                            return GestureDetector(
                              onTap: () => setDialogState(
                                () => schedule[day.$1]['enabled'] = !enabled,
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: enabled ? const Color(0xFFE5A93C) : const Color(0xFF071426),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: enabled ? const Color(0xFFE5A93C) : Colors.white.withValues(alpha: 0.12),
                                  ),
                                ),
                                child: Text(
                                  day.$2,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: enabled ? FontWeight.w800 : FontWeight.w500,
                                    color: enabled ? const Color(0xFF071426) : const Color(0xFF8C9BB0),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF071426),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Available for bookings',
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                              ),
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
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        final startText = start.text.trim();
                        final endText = end.text.trim();
                        for (final day in _days) {
                          schedule[day.$1]['start'] = startText;
                          schedule[day.$1]['end'] = endText;
                        }
                        Navigator.pop(context, {
                          if (member != null) 'id': member['id'],
                          'name': name.text.trim(),
                          'role': role.text.trim(),
                          'seat_id': seatId,
                          'weekly_schedule': schedule,
                          'is_active': active,
                        });
                      },
                      child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ],
                ),
          ),
    );

    name.dispose();
    role.dispose();
    start.dispose();
    end.dispose();
    if (result == null) return;
    await _save(result);
  }

  static Widget _dialogField({
    required TextEditingController controller,
    required String label,
    required String hint,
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

  Future<void> _save(Map<String, dynamic> changes) async {
    setState(() => _saving = true);
    final result = await BedrockClient.instance.keshKartStaff(changes: changes);
    if (!mounted) return;
    setState(() => _saving = false);
    if (result == null || result['error'] != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Could not save this professional.',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    await _load();
  }

  Future<void> _remove(Map<String, dynamic> member) async {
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
              'Remove ${member['name']}?',
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'serif',
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
            content: const Text(
              'Existing appointments will remain unchanged. Future bookings will no longer be assigned to this professional.',
              style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Remove', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
    );
    if (confirmed == true) await _save({'id': member['id'], 'delete': true});
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = _staff.where((s) => s['is_active'] != false).length;
    final totalCount = _staff.length;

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
                  _buildStatusStrip(activeCount, totalCount),
                  const SizedBox(height: 20),
                  if (_loading && _staff.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE5A93C),
                        ),
                      ),
                    )
                  else if (_error != null && _staff.isEmpty)
                    _buildErrorState()
                  else if (_staff.isEmpty)
                    _buildEmptyState()
                  else
                    for (final member in _staff) ...[
                      _buildStaffCard(member),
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
                  'S A L O N  T E A M',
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
            onPressed: _loading || _saving ? null : _load,
            tooltip: 'Refresh staff',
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
              'Salon team',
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
              'Stylists, station assignments & shifts',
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
              'EXPERT\nSTYLISTS',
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
                Icons.badge_rounded,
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
                'of $totalCount team members',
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
            onPressed: _loading || _saving ? null : () => _edit(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5A93C),
              foregroundColor: const Color(0xFF071426),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.person_add_rounded, size: 16),
            label: const Text(
              'Add stylist',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStaffCard(Map<String, dynamic> member) {
    final schedule = _scheduleFor(member);
    final workingDays = _days
        .where((day) => schedule[day.$1]['enabled'] == true)
        .map((day) => day.$2)
        .join(', ');
    final matchingSeats =
        _seats
            .where((item) => item['id']?.toString() == member['seat_id']?.toString())
            .toList();
    final seat = matchingSeats.isEmpty ? null : matchingSeats.first;
    final name = member['name']?.toString() ?? 'Stylist';
    final role = member['role']?.toString() ?? 'Stylist';
    final isActive = member['is_active'] != false;
    final initials = name.trim().split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();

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
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF071426),
                  border: Border.all(color: const Color(0xFFCAA052), width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials.isNotEmpty ? initials : 'S',
                  style: const TextStyle(
                    color: Color(0xFFE5A93C),
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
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
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCAA052).withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            role,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF8C5D00),
                            ),
                          ),
                        ),
                        if (seat != null) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF071426).withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              seat['name']?.toString() ?? 'Chair',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF556578),
                              ),
                            ),
                          ),
                        ],
                      ],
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
                  isActive ? 'ACTIVE' : 'OFF',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: isActive ? const Color(0xFF2E7D32) : const Color(0xFF757575),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFE8E0D2), height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.event_available_rounded, size: 14, color: Color(0xFFCAA052)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  workingDays.isEmpty ? 'No working days configured' : workingDays,
                  style: const TextStyle(
                    color: Color(0xFF556578),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF071426),
                  foregroundColor: const Color(0xFFE5A93C),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _edit(member),
                icon: const Icon(Icons.edit_outlined, size: 14),
                label: const Text('Edit', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
              ),
              const SizedBox(width: 8),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                onPressed: () => _remove(member),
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
              Icons.groups_rounded,
              color: Color(0xFFE5A93C),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No stylists or staff added yet',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Add your stylists to assign chairs and configure their working days.',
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
