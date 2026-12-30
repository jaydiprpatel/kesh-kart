import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kesh_kart/barber/home.dart';
import 'package:kesh_kart/barber/insights_screen.dart';
import 'package:kesh_kart/barber/profile.dart';
import 'package:kesh_kart/barber/walk_in_queue_screen.dart';
import 'package:kesh_kart/commons.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';
import '../bedrock_client.dart';
import '../services/realtime_service.dart';

class QueueManagementScreen extends StatefulWidget {
  final String shopId;

  const QueueManagementScreen({super.key, required this.shopId});

  @override
  State<QueueManagementScreen> createState() => _QueueManagementScreenState();
}

class _QueueManagementScreenState extends State<QueueManagementScreen> {
  Timer? _pollingTimer;
  final KeshKartRealtimeService _realtime = KeshKartRealtimeService();
  StreamSubscription<Map<String, dynamic>>? _realtimeSub;
  List<Map<String, dynamic>> _appointments = [];
  bool _isLoading = true;
  bool _hasLoadedQueue = false;
  String? _error;
  bool _isOffline = false;
  bool _isRealtimeConnected = false;
  final Set<String> _pendingStatusUpdates = {};

  int _totalSeats = 4;
  String _shopName = 'Barber';
  String? _profileUrl;

  @override
  void initState() {
    super.initState();
    _fetchQueue();
    _loadShopInfo();
    _startRealtime();
    _pollingTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _fetchQueue(),
    );
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    _realtimeSub?.cancel();
    _realtime.disconnect();
    super.dispose();
  }

  Future<void> _loadShopInfo() async {
    try {
      final doc = await BedrockClient().getDocument('users', widget.shopId);
      if (doc != null && doc['data'] is Map) {
        final data = doc['data'] as Map;
        if (mounted) {
          setState(() {
            _shopName = data['shopName'] ?? data['name'] ?? 'Barber';
            _profileUrl = data['profileUrl'];
          });
        }
      }
    } catch (e) {
      debugPrint('[QueueManagement] Failed to load shop profile: $e');
    }

    try {
      final seatsRes = await BedrockClient.instance.keshKartSeats();
      if (seatsRes != null && seatsRes['seats'] is List) {
        final list = seatsRes['seats'] as List;
        if (list.isNotEmpty && mounted) {
          final active =
              list.where((s) => s is Map && s['is_active'] != false).length;
          setState(() {
            _totalSeats = active > 0 ? active : list.length;
          });
        }
      }
    } catch (e) {
      debugPrint('[QueueManagement] Failed to load seats: $e');
    }
  }

  Future<void> _startRealtime() async {
    _realtimeSub = _realtime.events.listen(_handleRealtimeEvent);
    try {
      await _realtime.connect();
      _realtime.ping();
      _subscribeRealtimeQueue();
      if (mounted) {
        setState(() {
          _isRealtimeConnected = true;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isRealtimeConnected = false;
        });
      }
    }
  }

  void _handleRealtimeEvent(Map<String, dynamic> event) {
    final type = event['type'];

    if (type == 'batch') {
      final events = event['events'];
      if (events is List) {
        for (final item in events) {
          if (item is Map<String, dynamic>) {
            _handleRealtimeEvent(item);
          }
        }
      }
      return;
    }

    if (type == 'pong' || type == 'socket_reconnected') {
      if (type == 'socket_reconnected') {
        _subscribeRealtimeQueue();
      }
      if (mounted) {
        setState(() {
          _isRealtimeConnected = true;
          if (_hasLoadedQueue) _isOffline = false;
        });
      }
      return;
    }

    if (type == 'socket_closed' ||
        type == 'socket_error' ||
        type == 'socket_reconnecting') {
      if (mounted) {
        setState(() {
          _isRealtimeConnected = false;
          _isOffline = true;
        });
      }
      return;
    }

    if (type == 'queue_snapshot') {
      final rows = event['appointments'] ?? event['queue'];
      if (rows is List) {
        final items =
            rows
                .whereType<Map<String, dynamic>>()
                .map(_unwrapAppointment)
                .where(_isEligibleQueueItem)
                .toList();
        if (mounted) {
          setState(() {
            _appointments = items;
            _isLoading = false;
            _hasLoadedQueue = true;
            _error = null;
            _isOffline = false;
          });
        }
      }
      return;
    }

    if (type == 'document_change') {
      final appointment = _unwrapAppointment(event);
      final id = appointment['id']?.toString() ?? '';
      if (id.isEmpty) return;

      if (!mounted) return;
      setState(() {
        final index = _appointments.indexWhere(
          (item) => (item['id'] ?? item['_id']) == id,
        );
        if (_isEligibleQueueItem(appointment)) {
          if (index >= 0) {
            _appointments[index] = appointment;
          } else {
            _appointments.add(appointment);
          }
        } else if (index >= 0) {
          _appointments.removeAt(index);
        }
        _hasLoadedQueue = true;
        _isLoading = false;
        _isOffline = false;
      });
    }
  }

  void _subscribeRealtimeQueue() {
    if (widget.shopId.isEmpty) return;
    _realtime.subscribeDocument(widget.shopId);
    _realtime.subscribeQuery(
      subscriptionId: 'queue_${widget.shopId}',
      collection: 'appointments',
      filters: [
        ['shopId', '==', widget.shopId],
      ],
    );
  }

  Future<void> _fetchQueue() async {
    try {
      final rows = await BedrockClient().queryCollection(
        'appointments',
        params: {'shopId': widget.shopId},
      );

      final queue =
          rows
              .whereType<Map<String, dynamic>>()
              .map(_unwrapAppointment)
              .where(_isEligibleQueueItem)
              .toList();

      if (!mounted) return;
      setState(() {
        _appointments = queue;
        _isLoading = false;
        _hasLoadedQueue = true;
        _error = null;
        _isOffline = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
        _isOffline = true;
      });
    }
  }

  Map<String, dynamic> _unwrapAppointment(Map<String, dynamic> raw) {
    final data = raw['data'];
    if (data is Map) {
      return {
        ...Map<String, dynamic>.from(data),
        if (raw['id'] != null) 'id': raw['id'],
        if (raw['_id'] != null) '_id': raw['_id'],
      };
    }
    return Map<String, dynamic>.from(raw);
  }

  bool _isEligibleQueueItem(Map<String, dynamic> doc) {
    if (doc['shopId'] != null && doc['shopId'] != widget.shopId) return false;

    final status = doc['status']?.toString().toLowerCase() ?? '';
    const activeStatuses = {
      'pending_approval',
      'booked',
      'scheduled',
      'arrived',
      'in_progress',
    };
    if (!activeStatuses.contains(status)) return false;

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    final slotStartRaw = doc['slotStart'];
    if (slotStartRaw is int) {
      final slotStart = DateTime.fromMillisecondsSinceEpoch(slotStartRaw);
      return slotStart.isAfter(startOfDay) && slotStart.isBefore(endOfDay);
    } else if (slotStartRaw != null) {
      final slotStart = DateTime.tryParse(slotStartRaw.toString());
      if (slotStart != null) {
        return slotStart.isAfter(startOfDay) && slotStart.isBefore(endOfDay);
      }
    }
    return true;
  }

  Future<void> _updateAppointmentStatus(
    String appointmentId,
    String newStatus, {
    Map<String, dynamic>? extraData,
  }) async {
    setState(() => _pendingStatusUpdates.add(appointmentId));
    try {
      final payload = <String, dynamic>{
        'status': newStatus,
        'updatedAt': DateTime.now().toIso8601String(),
        if (newStatus == 'completed') 'isDone': true,
        if (newStatus == 'arrived') ...{
          'arrivedAt': DateTime.now().toIso8601String(),
        },
        if (newStatus == 'in_progress') ...{
          'startedAt': DateTime.now().toIso8601String(),
        },
        if (extraData != null) ...extraData,
      };

      await BedrockClient().updateDocument(
        'appointments',
        appointmentId,
        payload,
      );

      final index = _appointments.indexWhere(
        (a) => (a['id'] ?? a['_id']) == appointmentId,
      );
      if (index >= 0 && mounted) {
        setState(() {
          if (newStatus == 'completed' ||
              newStatus == 'cancelled' ||
              newStatus == 'cancelled_by_barber') {
            _appointments.removeAt(index);
          } else {
            _appointments[index]['status'] = newStatus;
            if (extraData != null) _appointments[index].addAll(extraData);
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to update status: $e')));
      }
    } finally {
      if (mounted) setState(() => _pendingStatusUpdates.remove(appointmentId));
    }
  }

  void _showAppointmentDetails(Map<String, dynamic> item) {
    final id = item['id'] ?? item['_id'] ?? '';
    final name = item['customerName'] ?? 'Customer';
    final service = item['service'] ?? 'Haircut';
    final seat = item['seatName'] ?? 'Seat 1';
    final status = (item['status'] ?? 'arrived').toString().toLowerCase();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Color(0xFF0C192E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  _buildStatusPill(status),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '$service • $seat',
                style: const TextStyle(color: Color(0xFF8C9BB0), fontSize: 14),
              ),
              const SizedBox(height: 24),
              if (status == 'pending_approval') ...[
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFDC2626)),
                            foregroundColor: const Color(0xFFDC2626),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _updateAppointmentStatus(id, 'cancelled_by_barber');
                          },
                          child: const Text(
                            'Decline Slot',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E824C),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _updateAppointmentStatus(id, 'booked');
                          },
                          child: const Text(
                            'Approve Slot',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (status == 'booked') ...[
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E824C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _updateAppointmentStatus(id, 'arrived');
                    },
                    child: const Text(
                      'Mark as Arrived',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
              if (status == 'arrived') ...[
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE5A93C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _updateAppointmentStatus(id, 'in_progress');
                    },
                    child: const Text(
                      'Start Service',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
              if (status == 'in_progress') ...[
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E824C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _updateAppointmentStatus(id, 'completed');
                    },
                    child: const Text(
                      'Complete Service',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // A queue must only contain real appointments from the backend. Showing
    // mock customers here is misleading and could expose fake names as work.
    final displayQueue = _appointments;

    final inProgressCount =
        displayQueue
            .where(
              (a) =>
                  (a['status'] ?? '').toString().toLowerCase() == 'in_progress',
            )
            .length;
    final pendingApprovalCount =
        displayQueue
            .where(
              (a) =>
                  (a['status'] ?? '').toString().toLowerCase() ==
                  'pending_approval',
            )
            .length;
    final activeCount = displayQueue.length;
    final availableSeats = (_totalSeats - inProgressCount).clamp(
      0,
      _totalSeats,
    );

    final todayFormatted = DateFormat('d MMMM').format(DateTime.now());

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
        bottomNavigationBar: _buildBottomNav(),
        body: SafeArea(
          child: KeshKartDesktopFrame(
            maxWidth: 600,
            child: RefreshIndicator(
              color: const Color(0xFFE5A93C),
              backgroundColor: const Color(0xFF132238),
              onRefresh: _fetchQueue,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 20),
                  _buildTitleSection(todayFormatted),
                  const SizedBox(height: 18),
                  _buildStatusStrip(activeCount, availableSeats),
                  if (pendingApprovalCount > 0) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFFDE68A)),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.notifications_active_rounded,
                            color: Color(0xFFB45309),
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '$pendingApprovalCount booking${pendingApprovalCount > 1 ? 's' : ''} awaiting your approval (Festival Rush Mode)',
                              style: const TextStyle(
                                color: Color(0xFF92400E),
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_isLoading && !_hasLoadedQueue) ...[
                    const SizedBox(height: 12),
                    const LinearProgressIndicator(
                      color: Color(0xFFE5A93C),
                      backgroundColor: Color(0xFF132238),
                    ),
                  ],
                  if (_error != null && _appointments.isEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.redAccent.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: Colors.redAccent,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _isOffline
                                  ? 'Offline mode: Showing cached queue'
                                  : _error!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  if (displayQueue.isEmpty && !_isLoading) ...[
                    _buildEmptyQueue(),
                    const SizedBox(height: 14),
                  ] else ...[
                    for (final item in displayQueue) ...[
                      _buildQueueCard(item),
                      const SizedBox(height: 14),
                    ],
                  ],
                  const SizedBox(height: 12),
                  _buildFooterBanner(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Top branding bar with crossed scissors, KeshKart Barber, Bell, and Barber profile
  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left: KeshKart Scissors Logo + Typography
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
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
                  'B A R B E R',
                  style: TextStyle(
                    color: Color(0xFF8C9BB0),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.8,
                  ),
                ),
              ],
            ),
          ],
        ),
        // Right: Notification Bell & Barber Avatar
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF132238),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        color: Color(0xFFE5A93C),
                        size: 20,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _isRealtimeConnected
                                  ? 'Live queue updates are active. No new alerts.'
                                  : 'Reconnecting live queue updates...',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                            _isRealtimeConnected
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFFE5A93C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Barber Avatar with greeting
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  slideUpRoute(BarberProfileScreen(barberId: widget.shopId)),
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFCAA052),
                        width: 1.5,
                      ),
                    ),
                    child: ClipOval(
                      child:
                          _profileUrl != null && _profileUrl!.isNotEmpty
                              ? Image.network(
                                _profileUrl!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => _fallbackAvatar(),
                              )
                              : _fallbackAvatar(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Good day!',
                        style: TextStyle(
                          color: Color(0xFF8C9BB0),
                          fontSize: 10,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _shopName.isNotEmpty ? _shopName : 'Barber',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF8C9BB0),
                            size: 16,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _fallbackAvatar() {
    return Image.network(
      'https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=200&auto=format&fit=crop&q=80',
      fit: BoxFit.cover,
      errorBuilder:
          (_, __, ___) => Container(
            color: const Color(0xFF132238),
            child: const Icon(
              Icons.storefront_rounded,
              color: Color(0xFFCAA052),
              size: 20,
            ),
          ),
    );
  }

  /// Title section with "Live queue", date, and motto
  Widget _buildTitleSection(String dateStr) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live queue',
              style: TextStyle(
                fontFamily: 'serif',
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Today  •  $dateStr',
              style: const TextStyle(
                color: Color(0xFF8C9BB0),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'G R E A T\nH A I R C U T S\nH A P P I E R   P E O P L E',
              textAlign: TextAlign.right,
              style: TextStyle(
                color: Color(0xFF8C9BB0),
                fontSize: 8.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 5),
            Container(width: 36, height: 2, color: const Color(0xFFE5A93C)),
          ],
        ),
      ],
    );
  }

  /// Status strip with Active count, Seats available, and + Add walk-in button
  Widget _buildStatusStrip(int activeCount, int availableSeats) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          // Active count
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.groups_rounded,
                color: Color(0xFF8C9BB0),
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                '$activeCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'active',
                style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
              ),
            ],
          ),
          Container(
            width: 1,
            height: 24,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: Colors.white.withValues(alpha: 0.12),
          ),
          // Seats available
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.chair_alt_rounded,
                color: Color(0xFFE5A93C),
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                '$availableSeats',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'seats available',
                style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
              ),
            ],
          ),
          const Spacer(),
          // + Add walk-in Button
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                slideUpRoute(const BarberWalkInQueueScreen()),
              ).then((_) => _fetchQueue());
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5A93C), width: 1.2),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, color: Color(0xFFE5A93C), size: 15),
                  SizedBox(width: 4),
                  Text(
                    'Add walk-in',
                    style: TextStyle(
                      color: Color(0xFFE5A93C),
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyQueue() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      decoration: BoxDecoration(
        color: const Color(0xFF132238),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF29405F)),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.event_available_outlined,
            color: Color(0xFFE5A93C),
            size: 34,
          ),
          SizedBox(height: 14),
          Text(
            'No appointments yet',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Confirmed bookings and walk-ins will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFB6C2D3),
              fontSize: 14,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  /// Individual Queue Card matching the reference image
  Widget _buildQueueCard(Map<String, dynamic> item) {
    final customerName = item['customerName'] ?? 'Customer';
    final initials = item['initials'] ?? _extractInitials(customerName);
    final service = item['service'] ?? 'Service pending';
    final seat = item['seatName'] ?? 'Seat pending';
    final duration = item['duration'] ?? 'Duration pending';
    final status = (item['status'] ?? 'arrived').toString().toLowerCase();

    // Slot start time
    String timeStr = item['slotTime'] ?? '';
    if (timeStr.isEmpty) {
      final slotStartRaw = item['slotStart'];
      if (slotStartRaw is int) {
        timeStr = DateFormat(
          'hh:mm a',
        ).format(DateTime.fromMillisecondsSinceEpoch(slotStartRaw));
      } else if (slotStartRaw != null) {
        final parsed = DateTime.tryParse(slotStartRaw.toString());
        if (parsed != null) timeStr = DateFormat('hh:mm a').format(parsed);
      }
      if (timeStr.isEmpty) timeStr = 'Time pending';
    }

    final timeline =
        (item['timeline'] as List?)?.cast<Map<String, dynamic>>() ??
        _generateTimeline(status, timeStr);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Row: Time, Initials, Name & Status pill
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Time
              Text(
                timeStr,
                style: const TextStyle(
                  fontFamily: 'serif',
                  color: Color(0xFF091629),
                  fontSize: 17.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 14),
              // Initials Avatar
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _avatarBgForInitials(initials),
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      color: Color(0xFF091629),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Name & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'serif',
                        color: Color(0xFF091629),
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '$service • $seat',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              // Status Pill
              _buildStatusPill(status),
            ],
          ),
          const SizedBox(height: 16),
          // Content Row: Stepper Timeline + Details + View details button
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left: Stepper Timeline
              SizedBox(
                width: 125,
                child: Column(
                  children: [
                    for (int i = 0; i < timeline.length; i++) ...[
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  timeline[i]['done'] == true
                                      ? const Color(0xFF9E7736)
                                      : const Color(0xFFCBD5E1),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            timeline[i]['time']?.toString() ?? '',
                            style: TextStyle(
                              color:
                                  timeline[i]['done'] == true
                                      ? const Color(0xFF334155)
                                      : const Color(0xFF94A3B8),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              timeline[i]['label']?.toString() ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color:
                                    timeline[i]['done'] == true
                                        ? const Color(0xFF334155)
                                        : const Color(0xFF94A3B8),
                                fontSize: 10.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (i < timeline.length - 1)
                        Align(
                          alignment: const Alignment(-0.88, 0),
                          child: Container(
                            width: 1.5,
                            height: 10,
                            color:
                                timeline[i]['done'] == true
                                    ? const Color(0xFF9E7736)
                                    : const Color(0xFFE2E8F0),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Middle: Service Details (Scissors, Chair, Duration)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.content_cut_rounded,
                          size: 15,
                          color: Color(0xFF0F172A),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            service,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF334155),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.chair_alt_rounded,
                          size: 15,
                          color: Color(0xFF0F172A),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          seat,
                          style: const TextStyle(
                            color: Color(0xFF334155),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 15,
                          color: Color(0xFF0F172A),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          duration,
                          style: const TextStyle(
                            color: Color(0xFF334155),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Right: Action buttons / View details
              if (status == 'pending_approval')
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Color(0xFFDC2626),
                        size: 18,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFFEE2E2),
                        padding: const EdgeInsets.all(6),
                        minimumSize: const Size(36, 36),
                      ),
                      tooltip: 'Decline',
                      onPressed: () {
                        final id = item['id'] ?? item['_id'];
                        if (id != null) {
                          _updateAppointmentStatus(
                            id.toString(),
                            'cancelled_by_barber',
                          );
                        }
                      },
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      icon: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFF1E824C),
                        padding: const EdgeInsets.all(6),
                        minimumSize: const Size(36, 36),
                      ),
                      tooltip: 'Approve',
                      onPressed: () {
                        final id = item['id'] ?? item['_id'];
                        if (id != null) {
                          _updateAppointmentStatus(id.toString(), 'booked');
                        }
                      },
                    ),
                  ],
                )
              else
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFFCAA052),
                      width: 1.2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                  ),
                  onPressed: () => _showAppointmentDetails(item),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View details',
                        style: TextStyle(
                          color: Color(0xFF78551E),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Color(0xFF78551E),
                        size: 14,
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

  Widget _buildStatusPill(String status) {
    String text;
    Color bg;
    Color textColor;

    switch (status) {
      case 'pending_approval':
        text = 'APPROVAL NEEDED';
        bg = const Color(0xFFFEF3C7);
        textColor = const Color(0xFFB45309);
        break;
      case 'in_progress':
        text = 'IN PROGRESS';
        bg = const Color(0xFFFEF3C7);
        textColor = const Color(0xFF92400E);
        break;
      case 'arrived':
        text = 'CHECKED IN';
        bg = const Color(0xFFD1FAE5);
        textColor = const Color(0xFF065F46);
        break;
      case 'booked':
      case 'scheduled':
        text = 'UP NEXT';
        bg = const Color(0xFFE0E7FF);
        textColor = const Color(0xFF3730A3);
        break;
      default:
        text = status.toUpperCase();
        bg = const Color(0xFFF1F5F9);
        textColor = const Color(0xFF475569);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Color _avatarBgForInitials(String initials) {
    if (initials.contains('R')) return const Color(0xFFFCE7F3);
    if (initials.contains('A')) return const Color(0xFFE0E7FF);
    return const Color(0xFFF4EDE4);
  }

  String _extractInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return 'C';
  }

  List<Map<String, dynamic>> _generateTimeline(String status, String slotTime) {
    final isDoneService = status == 'in_progress';
    final isCheckedIn = status == 'arrived' || status == 'in_progress';
    return [
      {'time': '09:40', 'label': 'Arrived', 'done': isCheckedIn},
      {'time': '09:42', 'label': 'Checked in', 'done': isCheckedIn},
      {'time': slotTime, 'label': 'Service start', 'done': isDoneService},
      {'time': '10:15', 'label': 'Expected end', 'done': false},
    ];
  }

  /// Footer banner: "More than just a haircut"
  Widget _buildFooterBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // Barber pole spiral icon
              Container(
                width: 24,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFE5A93C),
                      Color(0xFF132238),
                      Color(0xFFE5A93C),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'More than\njust a haircut',
                    style: TextStyle(
                      fontFamily: 'serif',
                      color: Color(0xFFE5A93C),
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'PEOPLE   STYLE   COMMUNITY',
                    style: TextStyle(
                      color: Color(0xFF8C9BB0),
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'GOOD\nLOOKS\nGOOD DAYS',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF8C9BB0),
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 5),
              Container(width: 32, height: 2, color: const Color(0xFFE5A93C)),
            ],
          ),
        ],
      ),
    );
  }

  /// Dark Bottom Navigation Bar
  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF071426),
        border: Border(top: BorderSide(color: Color(0xFF132238), width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _buildDarkNavItem(
                icon: Icons.home_rounded,
                label: 'Today',
                isSelected: true,
                onTap: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    Navigator.pushReplacement(
                      context,
                      slideUpRoute(const BarberHome()),
                    );
                  }
                },
              ),
              _buildDarkNavItem(
                icon: Icons.bar_chart_rounded,
                label: 'Insights',
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    slideUpRoute(
                      const BarberInsightsScreen(customersFirst: false),
                    ),
                  );
                },
              ),
              _buildDarkNavItem(
                icon: Icons.groups_rounded,
                label: 'Customers',
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    slideUpRoute(
                      const BarberInsightsScreen(customersFirst: true),
                    ),
                  );
                },
              ),
              _buildDarkNavItem(
                icon: Icons.storefront_rounded,
                label: 'My shop',
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    slideUpRoute(BarberProfileScreen(barberId: widget.shopId)),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDarkNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final activeColor = const Color(0xFFE5A93C);
    final inactiveColor = const Color(0xFF8C9BB0);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? activeColor : inactiveColor,
              size: 24,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? activeColor : inactiveColor,
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 3),
            Container(
              height: 3,
              width: 32,
              decoration: BoxDecoration(
                color: isSelected ? activeColor : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
