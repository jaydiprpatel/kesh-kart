import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';

class BarberAvailabilityScreen extends StatefulWidget {
  const BarberAvailabilityScreen({super.key});

  @override
  State<BarberAvailabilityScreen> createState() =>
      _BarberAvailabilityScreenState();
}

class _BarberAvailabilityScreenState extends State<BarberAvailabilityScreen> {
  static const _days = [
    ('mon', 'Monday'),
    ('tue', 'Tuesday'),
    ('wed', 'Wednesday'),
    ('thu', 'Thursday'),
    ('fri', 'Friday'),
    ('sat', 'Saturday'),
    ('sun', 'Sunday'),
  ];

  bool _loading = true;
  bool _saving = false;
  String? _error;
  bool _acceptingBookings = true;
  int _bufferMinutes = 0;
  List<String> _closedDates = [];
  Map<String, Map<String, dynamic>> _schedule = _defaultSchedule();

  static Map<String, Map<String, dynamic>> _defaultSchedule() => {
    for (final day in _days)
      day.$1: {'enabled': true, 'start': '09:00', 'end': '20:00'},
  };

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
    final result = await BedrockClient.instance.keshKartAvailability();
    if (!mounted) return;
    final raw = result?['availability'];
    if (result == null || result['error'] != null || raw is! Map) {
      setState(() {
        _loading = false;
        _error =
            result?['error']?.toString() ??
            'Could not load booking availability.';
      });
      return;
    }
    final source = Map<String, dynamic>.from(raw);
    final rawSchedule = source['weekly_schedule'];
    final schedule = _defaultSchedule();
    if (rawSchedule is Map) {
      for (final day in _days) {
        if (rawSchedule[day.$1] is Map) {
          schedule[day.$1] = Map<String, dynamic>.from(
            rawSchedule[day.$1] as Map,
          );
        }
      }
    }
    setState(() {
      _loading = false;
      _acceptingBookings = source['is_accepting_bookings'] != false;
      _bufferMinutes =
          source['slot_buffer_minutes'] is num
              ? (source['slot_buffer_minutes'] as num).toInt()
              : 0;
      _closedDates =
          (source['closed_dates'] as List? ?? const [])
              .map((item) => item.toString())
              .toList()
            ..sort();
      _schedule = schedule;
    });
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final result = await BedrockClient.instance.keshKartAvailability(
      changes: {
        'is_accepting_bookings': _acceptingBookings,
        'slot_buffer_minutes': _bufferMinutes,
        'weekly_schedule': _schedule,
        'closed_dates': _closedDates,
      },
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (result == null || result['error'] != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF132238),
          content: Text(
            result?['error']?.toString() ?? 'Could not save availability.',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Color(0xFF0C192E),
        content: Text(
          'Operating schedule updated successfully.',
          style: TextStyle(color: Color(0xFFE5A93C), fontWeight: FontWeight.w700),
        ),
      ),
    );
    await _load();
  }

  TimeOfDay _parseTime(String? raw, TimeOfDay fallback) {
    if (raw == null || !raw.contains(':')) return fallback;
    final parts = raw.split(':');
    final hour = int.tryParse(parts[0]) ?? fallback.hour;
    final minute = int.tryParse(parts[1]) ?? fallback.minute;
    return TimeOfDay(hour: hour, minute: minute);
  }

  String _formatTimeStr(String? timeStr) {
    if (timeStr == null || !timeStr.contains(':')) return '9:00 AM';
    final parts = timeStr.split(':');
    final hour = int.tryParse(parts[0]) ?? 9;
    final min = int.tryParse(parts[1]) ?? 0;
    final tod = TimeOfDay(hour: hour, minute: min);
    final period = tod.period == DayPeriod.am ? 'AM' : 'PM';
    final h = tod.hourOfPeriod == 0 ? 12 : tod.hourOfPeriod;
    final m = tod.minute.toString().padLeft(2, '0');
    return '$h:$m $period';
  }

  Future<void> _editDay(String key, String label) async {
    final current = _schedule[key] ?? {'enabled': true, 'start': '09:00', 'end': '20:00'};
    var enabled = current['enabled'] != false;
    var start = _parseTime(current['start']?.toString(), const TimeOfDay(hour: 9, minute: 0));
    var end = _parseTime(current['end']?.toString(), const TimeOfDay(hour: 20, minute: 0));

    final changed = await showDialog<Map<String, dynamic>>(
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
                    '$label schedule',
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'serif',
                      fontWeight: FontWeight.w800,
                      fontSize: 22,
                    ),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF071426),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Open for bookings',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Switch(
                              value: enabled,
                              activeThumbColor: const Color(0xFFE5A93C),
                              activeTrackColor: const Color(0xFF071426),
                              inactiveThumbColor: const Color(0xFF8C9BB0),
                              onChanged: (value) => setDialogState(() => enabled = value),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      ListTile(
                        enabled: enabled,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
                        ),
                        tileColor: const Color(0xFF071426),
                        title: const Text(
                          'Opening time',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCAA052).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            start.format(context),
                            style: const TextStyle(
                              color: Color(0xFFE5A93C),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        onTap: !enabled
                            ? null
                            : () async {
                                final value = await showTimePicker(
                                  context: context,
                                  initialTime: start,
                                );
                                if (value != null) {
                                  setDialogState(() => start = value);
                                }
                              },
                      ),
                      const SizedBox(height: 10),
                      ListTile(
                        enabled: enabled,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
                        ),
                        tileColor: const Color(0xFF071426),
                        title: const Text(
                          'Closing time',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCAA052).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            end.format(context),
                            style: const TextStyle(
                              color: Color(0xFFE5A93C),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        onTap: !enabled
                            ? null
                            : () async {
                                final value = await showTimePicker(
                                  context: context,
                                  initialTime: end,
                                );
                                if (value != null) {
                                  setDialogState(() => end = value);
                                }
                              },
                      ),
                    ],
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
                      onPressed: () => Navigator.pop(context, {
                        'enabled': enabled,
                        'start': _time(start),
                        'end': _time(end),
                      }),
                      child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ],
                ),
          ),
    );
    if (changed != null) setState(() => _schedule[key] = changed);
  }

  String _time(TimeOfDay value) =>
      '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';

  Future<void> _addClosure() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (!mounted || picked == null) return;
    final value = DateFormat('yyyy-MM-dd').format(picked);
    setState(() {
      if (!_closedDates.contains(value)) {
        _closedDates = [..._closedDates, value]..sort();
      }
    });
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
                  else ...[
                    _buildMasterToggleCard(),
                    const SizedBox(height: 16),
                    _buildWeeklyScheduleSection(),
                    const SizedBox(height: 16),
                    _buildBufferSection(),
                    const SizedBox(height: 16),
                    _buildClosuresSection(),
                    const SizedBox(height: 24),
                    _buildSaveButton(),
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
                  'H O U R S  &  A V A I L A B I L I T Y',
                  style: TextStyle(
                    color: Color(0xFF8C9BB0),
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.0,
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
            tooltip: 'Refresh schedule',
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
              'Operating hours',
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
              'Weekly schedule & booking availability',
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
              'RELIABLE\nTIMING',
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

  Widget _buildMasterToggleCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _acceptingBookings
              ? const Color(0xFFCAA052)
              : Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _acceptingBookings
                  ? const Color(0xFFE5A93C).withValues(alpha: 0.2)
                  : Colors.grey.withValues(alpha: 0.1),
            ),
            child: Icon(
              Icons.storefront_rounded,
              color: _acceptingBookings
                  ? const Color(0xFFE5A93C)
                  : const Color(0xFF8C9BB0),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Accepting online bookings',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _acceptingBookings
                      ? 'Customers can schedule upcoming appointments'
                      : 'Shop is temporarily paused for new reservations',
                  style: const TextStyle(
                    color: Color(0xFF8C9BB0),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _acceptingBookings,
            activeThumbColor: const Color(0xFFE5A93C),
            activeTrackColor: const Color(0xFF071426),
            inactiveThumbColor: const Color(0xFF8C9BB0),
            onChanged: (value) => setState(() => _acceptingBookings = value),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyScheduleSection() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'WEEKLY TIMINGS',
                style: TextStyle(
                  color: Color(0xFFCAA052),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                'Tap day to edit',
                style: TextStyle(
                  color: Color(0xFF556578),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < _days.length; i++) ...[
            _buildDayRow(_days[i].$1, _days[i].$2),
            if (i < _days.length - 1)
              const Divider(color: Color(0xFFECE4D6), height: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildDayRow(String key, String label) {
    final entry = _schedule[key] ?? {'enabled': true, 'start': '09:00', 'end': '20:00'};
    final enabled = entry['enabled'] != false;
    final startStr = entry['start']?.toString();
    final endStr = entry['end']?.toString();

    return InkWell(
      onTap: () => _editDay(key, label),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(
              width: 90,
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Color(0xFF071426),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: enabled
                    ? const Color(0xFF4CAF50).withValues(alpha: 0.15)
                    : Colors.grey.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                enabled ? 'OPEN' : 'CLOSED',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: enabled ? const Color(0xFF2E7D32) : const Color(0xFF757575),
                ),
              ),
            ),
            const Spacer(),
            if (enabled)
              Text(
                '${_formatTimeStr(startStr)} – ${_formatTimeStr(endStr)}',
                style: const TextStyle(
                  color: Color(0xFF556578),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              )
            else
              const Text(
                'Off day',
                style: TextStyle(
                  color: Color(0xFF7E8B9B),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFFCAA052),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBufferSection() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TURNAROUND BUFFER',
            style: TextStyle(
              color: Color(0xFFCAA052),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Buffer time between appointments',
            style: TextStyle(
              color: Color(0xFF071426),
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Allows time for station sanitization and tool prep between clients.',
            style: TextStyle(color: Color(0xFF556578), fontSize: 12),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              for (final mins in [0, 5, 10, 15, 20, 30])
                GestureDetector(
                  onTap: () => setState(() => _bufferMinutes = mins),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: _bufferMinutes == mins
                          ? const Color(0xFF071426)
                          : const Color(0xFFECE4D6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _bufferMinutes == mins
                            ? const Color(0xFFE5A93C)
                            : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      mins == 0 ? 'No buffer' : '$mins mins',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _bufferMinutes == mins
                            ? const Color(0xFFE5A93C)
                            : const Color(0xFF556578),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClosuresSection() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'SPECIAL CLOSURES',
                    style: TextStyle(
                      color: Color(0xFFCAA052),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Holidays & custom off-days',
                    style: TextStyle(
                      color: Color(0xFF071426),
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _addClosure,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF071426),
                  foregroundColor: const Color(0xFFE5A93C),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Add date', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_closedDates.isEmpty)
            const Text(
              'No upcoming closure dates. Your salon follows the weekly timetable.',
              style: TextStyle(color: Color(0xFF7E8B9B), fontSize: 13),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final date in _closedDates)
                  Container(
                    padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF071426),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFCAA052)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          date,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 4),
                        GestureDetector(
                          onTap: () => setState(() => _closedDates.remove(date)),
                          child: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: Color(0xFFE5A93C),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE5A93C),
          foregroundColor: const Color(0xFF071426),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
        ),
        onPressed: _saving ? null : _save,
        child: _saving
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Color(0xFF071426),
                ),
              )
            : const Text(
                'Save changes',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.2,
                ),
              ),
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
