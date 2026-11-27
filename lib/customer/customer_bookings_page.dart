import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../bedrock_client.dart';
import '../theme/keshkart_theme.dart';
import '../theme/kesh_widgets.dart';
import 'booking_receipt_page.dart';
import 'check_in_status_screen.dart';
import 'discovery_view.dart' show appointmentMillis;
import 'service_selection_screen.dart';

class CustomerBookingsPage extends StatefulWidget {
  const CustomerBookingsPage({super.key, this.loader});
  final Future<List<dynamic>> Function()? loader;
  @override
  State<CustomerBookingsPage> createState() => _CustomerBookingsPageState();
}

class _CustomerBookingsPageState extends State<CustomerBookingsPage> {
  bool _loading = true, _history = false;
  String? _error;
  List<Map<String, dynamic>> _appointments = [];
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
    try {
      final prefs = await SharedPreferences.getInstance();
      final user =
          prefs.getString('bedrock_user_id') ?? prefs.getString('userId');
      if (widget.loader == null && (user == null || user.isEmpty)) {
        throw StateError('Sign in to see your appointments.');
      }
      final rows =
          await (widget.loader?.call() ??
              BedrockClient().queryCollection(
                'appointments',
                params: {'customerId': user!},
                throwOnError: true,
              ));
      final parsed =
          rows
              .whereType<Map>()
              .map(
                (r) => <String, dynamic>{
                  ...Map<String, dynamic>.from(
                    r['data'] is Map ? r['data'] : r,
                  ),
                  if (r['id'] != null) 'id': r['id'],
                },
              )
              .toList();
      if (mounted) {
        setState(() {
          _appointments = parsed;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'We could not load your appointments. Please retry.';
        });
      }
    }
  }

  bool _isUpcoming(Map<String, dynamic> row) =>
      [
        'booked',
        'scheduled',
        'confirmed',
        'arrived',
        'in_progress',
      ].contains(row['status']) &&
      _activeUntilMillis(row) >= DateTime.now().millisecondsSinceEpoch;

  int _activeUntilMillis(Map<String, dynamic> row) {
    final slotEnd = appointmentMillis(row['slotEnd']);
    if (slotEnd > 0) return slotEnd;

    final slotStart = appointmentMillis(row['slotStart']);
    final duration = int.tryParse('${row['totalDurationMinutes'] ?? 30}') ?? 30;
    return slotStart + duration.clamp(5, 360) * 60 * 1000;
  }

  String _shopId(Map<String, dynamic> row) =>
      '${row['shopId'] ?? row['barberId'] ?? row['barber_id'] ?? ''}'.trim();

  bool _canCheckIn(Map<String, dynamic> row) {
    final status = '${row['status'] ?? ''}'.toLowerCase();
    if (!['booked', 'scheduled', 'confirmed'].contains(status)) return false;
    final start = appointmentMillis(row['slotStart']);
    final now = DateTime.now().millisecondsSinceEpoch;
    return start > 0 &&
        now >= start - const Duration(minutes: 15).inMilliseconds &&
        _activeUntilMillis(row) >=
            now - const Duration(minutes: 10).inMilliseconds;
  }

  bool _canBookAgain(String status) =>
      ['completed', 'cancelled', 'canceled', 'no_show'].contains(status);

  Future<void> _bookAgain(Map<String, dynamic> appointment) async {
    final shopId = _shopId(appointment);
    if (shopId.isEmpty) {
      _showMessage('This booking does not contain a shop reference.');
      return;
    }
    _showMessage('Loading the latest services and times…');
    try {
      final document = await BedrockClient().getDocument('users', shopId);
      final data =
          document?['data'] is Map
              ? Map<String, dynamic>.from(document!['data'] as Map)
              : Map<String, dynamic>.from(
                document ?? const <String, dynamic>{},
              );
      if (data.isEmpty) throw StateError('This shop is no longer available.');
      final barber = <String, dynamic>{
        ...data,
        'id': data['id'] ?? document?['id'] ?? shopId,
      };
      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => ServiceSelectionScreen(barber: barber),
        ),
      );
      if (mounted) _load();
    } catch (_) {
      if (mounted) {
        _showMessage(
          'That shop is unavailable right now. Please choose another barber.',
        );
      }
    }
  }

  Future<void> _checkIn(Map<String, dynamic> appointment) async {
    final shopId = _shopId(appointment);
    if (shopId.isEmpty) {
      _showMessage('This booking does not contain a shop reference.');
      return;
    }
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => CheckInStatusScreen(shopId: shopId)),
    );
    if (mounted) _load();
  }

  void _showMessage(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  @override
  Widget build(BuildContext context) {
    final rows =
        _appointments.where((r) => _history != _isUpcoming(r)).toList()..sort(
          (a, b) =>
              _history
                  ? appointmentMillis(
                    b['slotStart'],
                  ).compareTo(appointmentMillis(a['slotStart']))
                  : appointmentMillis(
                    a['slotStart'],
                  ).compareTo(appointmentMillis(b['slotStart'])),
        );
    return Scaffold(
      backgroundColor: KeshColors.warmIvory,
      appBar: AppBar(
        title: const Text('Your appointments'),
        actions: [
          IconButton(
            tooltip: 'Refresh appointments',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                children: [
                  const Text(
                    'A little time,\njust for you.',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Keep track of your next visit. Revisit your favourites.',
                  ),
                  const SizedBox(height: 24),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: false,
                        icon: Icon(Icons.event_outlined),
                        label: Text('Upcoming & active'),
                      ),
                      ButtonSegment(
                        value: true,
                        icon: Icon(Icons.history),
                        label: Text('History'),
                      ),
                    ],
                    selected: {_history},
                    onSelectionChanged:
                        (s) => setState(() => _history = s.first),
                  ),
                  const SizedBox(height: 24),
                  if (_loading)
                    const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (_error != null)
                    Column(
                      children: [
                        Text(_error!),
                        TextButton(
                          onPressed: _load,
                          child: const Text('Try again'),
                        ),
                      ],
                    )
                  else ...[
                    if (_appointments.length >= 100)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: Text('Showing up to 100 loaded appointments.'),
                      ),
                    if (rows.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 50),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.event_available_outlined,
                              size: 48,
                              color: KeshColors.signatureCoral,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _history
                                  ? 'Your visit history starts here'
                                  : 'Your next visit is waiting',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Find your barber on Discover and choose a time.',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    for (final r in rows) _card(r),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(Map<String, dynamic> row) {
    final time = appointmentMillis(row['slotStart']);
    final date = time > 0 ? DateTime.fromMillisecondsSinceEpoch(time) : null;
    final rawStatus = '${row['status'] ?? 'Unknown'}'.toLowerCase();
    final status = rawStatus.replaceAll('_', ' ');
    final reason = '${row['cancelReason'] ?? row['rescheduleReason'] ?? ''}';
    final statusPresentation = _statusPresentation(rawStatus);
    return KeshEntrance(
      key: ValueKey<String>('appointment-${row['id'] ?? row['_id'] ?? time}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: KeshColors.borderIvory),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusPresentation.background,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        statusPresentation.icon,
                        size: 16,
                        color: statusPresentation.foreground,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        status,
                        style: TextStyle(
                          color: statusPresentation.foreground,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: Text(
                    date == null
                        ? 'Date unavailable'
                        : DateFormat('EEE, d MMM').format(date),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${row['shopName'] ?? row['barberName'] ?? 'Barber shop'}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              date == null
                  ? 'Check your receipt for details'
                  : DateFormat('h:mm a · d MMMM y').format(date),
              style: const TextStyle(color: KeshColors.textSecondary),
            ),
            if (reason.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  reason,
                  style: const TextStyle(color: KeshColors.textSecondary),
                ),
              ),
            const SizedBox(height: 10),
            Text(
              statusPresentation.message,
              style: const TextStyle(
                color: KeshColors.textSecondary,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await Navigator.push<void>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingReceiptPage(appointment: row),
                    ),
                  );
                  if (mounted) _load();
                },
                icon: Icon(statusPresentation.actionIcon),
                label: Text(statusPresentation.actionLabel),
              ),
            ),
            if (_canCheckIn(row)) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => _checkIn(row),
                  icon: const Icon(Icons.location_on_rounded),
                  label: const Text('Check in & see live queue'),
                ),
              ),
            ],
            if (_canBookAgain(rawStatus)) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => _bookAgain(row),
                  icon: const Icon(Icons.event_repeat_rounded),
                  label: const Text('Book this shop again'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  _AppointmentStatusPresentation _statusPresentation(String status) {
    switch (status) {
      case 'arrived':
        return const _AppointmentStatusPresentation(
          icon: Icons.location_on_rounded,
          actionIcon: Icons.qr_code_2,
          actionLabel: 'View check-in receipt',
          message: 'You are checked in. Your barber will call you when ready.',
          background: Color(0xFFE8F4FF),
          foreground: Color(0xFF1769AA),
        );
      case 'in_progress':
        return const _AppointmentStatusPresentation(
          icon: Icons.content_cut,
          actionIcon: Icons.receipt_long_outlined,
          actionLabel: 'View appointment receipt',
          message: 'Your service is in progress. Enjoy your appointment.',
          background: Color(0xFFFFF3D9),
          foreground: Color(0xFF8A5A00),
        );
      case 'completed':
        return const _AppointmentStatusPresentation(
          icon: Icons.check_circle_rounded,
          actionIcon: Icons.receipt_long_outlined,
          actionLabel: 'View completed appointment',
          message:
              'Completed. Book this shop again to see its latest services and available times.',
          background: Color(0xFFE7F8F0),
          foreground: Color(0xFF19724B),
        );
      case 'cancelled':
      case 'canceled':
      case 'no_show':
        return const _AppointmentStatusPresentation(
          icon: Icons.info_outline_rounded,
          actionIcon: Icons.receipt_long_outlined,
          actionLabel: 'View booking details',
          message:
              'This appointment is no longer active. You can choose another time in Discover.',
          background: Color(0xFFFFECE8),
          foreground: Color(0xFFAF3A20),
        );
      default:
        return const _AppointmentStatusPresentation(
          icon: Icons.calendar_month_rounded,
          actionIcon: Icons.qr_code_2,
          actionLabel: 'View receipt & check-in QR',
          message: 'Show the QR at the shop when you arrive to check in.',
          background: Color(0xFFEAF0FF),
          foreground: Color(0xFF2D5B9E),
        );
    }
  }
}

class _AppointmentStatusPresentation {
  const _AppointmentStatusPresentation({
    required this.icon,
    required this.actionIcon,
    required this.actionLabel,
    required this.message,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final IconData actionIcon;
  final String actionLabel;
  final String message;
  final Color background;
  final Color foreground;
}
