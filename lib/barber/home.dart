import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kesh_kart/barber/profile.dart';
import 'package:kesh_kart/barber/queue_management_screen.dart';
import 'package:kesh_kart/barber/service.dart';
import 'package:kesh_kart/barber/barber_receipt_scanner_screen.dart';
import 'package:kesh_kart/barber/barber_subscription_screen.dart';
import 'seats_screen.dart';
import 'insights_screen.dart';
import 'staff_management_screen.dart';
import 'availability_screen.dart';
import 'promotions_screen.dart';
import 'walk_in_queue_screen.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/commons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kesh_kart/theme/keshkart_theme.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';
import '../services/realtime_service.dart';
import '../services/in_app_update_service.dart';
import 'dart:async';

class BarberHome extends StatefulWidget {
  const BarberHome({
    super.key,
    this.realtime,
    this.clock,
    this.promptForShopVerification = false,
  });
  final KeshKartRealtimeService? realtime;
  final DateTime Function()? clock;

  /// True only for the first screen shown after a barber completes signup.
  /// Existing sessions retain the normal dashboard entry point.
  final bool promptForShopVerification;

  @override
  State<BarberHome> createState() => _BarberHomeState();
}

class _ShopApprovalCelebration extends StatelessWidget {
  const _ShopApprovalCelebration();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 360,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.fromLTRB(28, 30, 28, 24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [KeshColors.navySurface, KeshColors.navyPrimary],
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: KeshColors.proGold.withValues(alpha: 0.58),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x4D000000),
                blurRadius: 34,
                offset: Offset(0, 18),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 76,
                width: 76,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: KeshColors.proGold,
                  boxShadow: [
                    BoxShadow(
                      color: KeshColors.proGold.withValues(alpha: 0.35),
                      blurRadius: 24,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  color: KeshColors.navyPrimary,
                  size: 42,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Congratulations!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your shop profile is verified.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFF7E6B9),
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'You can now turn your shop on and start accepting customer bookings.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFDCE5F5),
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.storefront_rounded),
                  label: const Text("Let's get started"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KeshColors.proGold,
                    foregroundColor: KeshColors.navyPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text(
                  'I will do this later',
                  style: TextStyle(color: Color(0xFFB9C7DD)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BarberHomeState extends State<BarberHome> {
  static const Color _ink = Color(0xFF091426);
  static const Color _muted = Color(0xFF54647A);

  late final KeshKartRealtimeService _realtime =
      widget.realtime ?? KeshKartRealtimeService();
  StreamSubscription<Map<String, dynamic>>? _realtimeSub;

  bool _isLoading = true;
  bool _isOpen = false;
  bool _updatingOpen = false;
  final Set<String> _updatingAppointments = {};
  String _shopId = '';
  String _shopName = 'Barber';
  String _verificationStatus = 'unverified';
  List<String> _shopPhotos = [];
  bool _hasServiceMenu = false;
  bool _hasActiveSeat = false;
  bool _hasAvailabilityHours = false;
  List<Map<String, dynamic>> _todayAppointments = [];
  List<Map<String, dynamic>> _weeklyActivity = [];
  // A failed first query must not be presented as a confirmed empty diary.
  // [BedrockClient.queryCollection] otherwise returns an empty list for a
  // transient authentication/network response, which made bookings appear only
  // after the barber manually refreshed this screen.
  bool _hasLoadedAppointments = false;
  bool _isLoadingAppointments = false;
  bool _hasLoadedWeeklyActivity = false;
  String? _appointmentLoadError;
  Map<String, dynamic>? _subscription;
  bool _approvalCelebrationShowing = false;
  bool _initialVerificationPromptShown = false;

  bool get _isVerified => _verificationStatus.toLowerCase() == 'approved';
  bool get _isProActive => _subscription?['is_access_active'] == true;

  String get _proExpiryLabel {
    final raw = _subscription?['next_billing']?.toString();
    final expiry = raw == null ? null : DateTime.tryParse(raw)?.toLocal();
    return expiry == null
        ? 'active'
        : 'active until ${DateFormat('d MMM').format(expiry)}';
  }

  @override
  void initState() {
    super.initState();
    _loadDashboard();
    _startRealtime();
    // This is deliberately barber-only. It is a no-op outside a Play-installed
    // Android build, so customer web sessions and local development are never
    // interrupted.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(checkForKeshKartAndroidUpdate());
    });
  }

  @override
  void dispose() {
    _realtimeSub?.cancel();
    _realtime.disconnect();
    super.dispose();
  }

  Future<void> _startRealtime() async {
    _realtimeSub = _realtime.events.listen(_handleRealtimeEvent);
    try {
      await _realtime.connect();
      _realtime.ping();
      if (_shopId.isNotEmpty) {
        _realtime.subscribeDocument(_shopId);
      }
    } catch (e) {
      debugPrint('[BarberHome] Realtime connection error: $e');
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
      if (type == 'socket_reconnected' && _shopId.isNotEmpty) {
        _realtime.subscribeDocument(_shopId);
      }
      return;
    }

    if (type == 'document_change') {
      final docId = (event['document_id'] ?? event['id'])?.toString();
      if (docId != null && docId == _shopId) {
        final delta = event['delta'];
        if (delta is Map<String, dynamic>) {
          List<String>? incomingPhotos;
          if (delta['shopPhotos'] is List) {
            incomingPhotos = _validShopPhotos(
              (delta['shopPhotos'] as List).whereType<String>().toList(),
            );
          }
          final wasApproved = _isVerified;
          String? approvalMarker;
          if (mounted) {
            setState(() {
              if (delta.containsKey('verificationStatus')) {
                _verificationStatus =
                    delta['verificationStatus']?.toString() ?? 'unverified';
                if (_isVerified && !wasApproved) {
                  approvalMarker =
                      delta['shopVerificationReviewedAt']?.toString();
                }
              }
              if (delta.containsKey('isActive')) {
                _isOpen = delta['isActive'] == true || delta['isOpen'] == true;
              } else if (delta.containsKey('isOpen')) {
                _isOpen = delta['isOpen'] == true;
              }
              if (delta.containsKey('shopName')) {
                _shopName = delta['shopName']?.toString() ?? _shopName;
              }
            });
            if (incomingPhotos != null) {
              unawaited(_refreshShopPhotos(incomingPhotos));
            }
            if (approvalMarker != null) {
              unawaited(_maybeCelebrateShopApproval(approvalMarker));
            }
          }
        }
      }
    }
  }

  Future<void> _loadDashboard() async {
    setState(() => _isLoading = true);
    Map<String, dynamic>? subscription;
    try {
      subscription = await BedrockClient.instance.getKeshKartSubscription();
    } catch (_) {
      // The dashboard remains usable if the non-critical status chip cannot load.
    }
    final prefs = await SharedPreferences.getInstance();
    _shopId =
        prefs.getString('bedrock_user_id') ?? prefs.getString('userId') ?? '';
    _shopName = prefs.getString('barberName') ?? 'Barber';
    _isOpen = prefs.getBool('isActive') ?? false;
    _shopPhotos = await _resolveShopPhotos(
      _validShopPhotos(prefs.getStringList('shopPhotos') ?? []),
    );
    String? approvalMarker;
    _ShopSetupState? setup;

    if (_shopId.isNotEmpty) {
      final profile = _unwrapData(
        await BedrockClient().getDocument('users', _shopId),
      );
      if (profile.isNotEmpty) {
        _shopName = _text(
          profile['shopName'],
          fallback: _text(profile['name'], fallback: _shopName),
        );
        _isOpen = profile['isActive'] == true || profile['isOpen'] == true;
        _verificationStatus =
            profile['verificationStatus']?.toString() ?? 'unverified';
        if (_isVerified) {
          approvalMarker = profile['shopVerificationReviewedAt']?.toString();
        }
        if (!_isVerified) {
          _isOpen = false;
          await prefs.setBool('isActive', false);
        }
        final photos = profile['shopPhotos'];
        if (photos is List) {
          _shopPhotos = await _resolveShopPhotos(
            _validShopPhotos(photos.whereType<String>().toList()),
          );
        }
      }
      setup = await _loadShopSetup(profile);
      if (_realtime.isConnected) {
        _realtime.subscribeDocument(_shopId);
      }
      await Future.wait<void>([
        _loadTodayAppointments(),
        _loadWeeklyActivity(),
      ]);
    }

    if (!mounted) return;
    setState(() {
      _subscription = subscription;
      _hasServiceMenu = setup?.hasServiceMenu ?? false;
      _hasActiveSeat = setup?.hasActiveSeat ?? false;
      _hasAvailabilityHours = setup?.hasAvailabilityHours ?? false;
      _isLoading = false;
    });
    _showInitialVerificationPromptIfNeeded();
    if (_isVerified) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(_maybeCelebrateShopApproval(approvalMarker));
      });
    }
  }

  Future<_ShopSetupState?> _loadShopSetup(Map<String, dynamic> profile) async {
    if (_shopId.isEmpty) return null;
    final serviceMenu = _hasSavedService(profile['services']);
    var activeSeat = false;
    var availabilityHours = false;
    try {
      final response = await BedrockClient.instance.keshKartSeats();
      final seats = response?['seats'];
      activeSeat =
          seats is List &&
          seats.any((seat) => seat is Map && seat['is_active'] != false);
    } catch (_) {
      // A failed readiness request must not make the shop appear ready.
    }
    try {
      final response = await BedrockClient.instance.keshKartAvailability();
      final availability = response?['availability'];
      if (availability is Map) {
        final schedule = availability['weekly_schedule'];
        // New API responses explicitly say whether the hours have been saved.
        // Older deployed API versions returned the same schedule without that
        // flag, even after a successful save.  Treat a missing flag as a
        // legacy saved response so the dashboard does not keep showing a
        // false setup warning.  A real `false` remains authoritative.
        final isConfigured = availability['is_configured'];
        availabilityHours =
            isConfigured != false &&
            availability['is_accepting_bookings'] != false &&
            schedule is Map &&
            schedule.values.any((day) => day is Map && day['enabled'] == true);
      }
    } catch (_) {
      // A failed readiness request must not make the shop appear ready.
    }
    return _ShopSetupState(
      hasServiceMenu: serviceMenu,
      hasActiveSeat: activeSeat,
      hasAvailabilityHours: availabilityHours,
    );
  }

  bool _hasSavedService(Object? value) {
    return value is List &&
        value.any(
          (service) =>
              service is Map &&
              service['name']?.toString().trim().isNotEmpty == true,
        );
  }

  void _showInitialVerificationPromptIfNeeded() {
    if (!widget.promptForShopVerification ||
        _initialVerificationPromptShown ||
        _isVerified ||
        _verificationStatus.toLowerCase() == 'pending' ||
        !mounted) {
      return;
    }
    _initialVerificationPromptShown = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder:
            (dialogContext) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              icon: const Icon(
                Icons.storefront_rounded,
                color: KeshColors.proGold,
                size: 38,
              ),
              title: const Text(
                'One last step: verify your shop',
                textAlign: TextAlign.center,
              ),
              content: const Text(
                'Take a live photo of your shop front from your shop location. '
                'After approval, customers can find your shop and book with you.',
                textAlign: TextAlign.center,
              ),
              actionsAlignment: MainAxisAlignment.center,
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Do this later'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    _openProfile(promptForShopVerification: true);
                  },
                  icon: const Icon(Icons.camera_alt_rounded),
                  label: const Text('Take shop photo'),
                ),
              ],
            ),
      );
    });
  }

  Future<void> _loadWeeklyActivity() async {
    try {
      final analytics = await BedrockClient().barberAnalytics(days: 7);
      final daily = analytics?['daily'];
      final rows =
          (daily is List ? daily : const <dynamic>[])
              .whereType<Map>()
              .map((row) => Map<String, dynamic>.from(row))
              .toList();
      if (!mounted) return;
      setState(() {
        _weeklyActivity = rows;
        _hasLoadedWeeklyActivity = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _weeklyActivity = [];
        _hasLoadedWeeklyActivity = true;
      });
    }
  }

  Future<void> _maybeCelebrateShopApproval(String? reviewedAt) async {
    if (!mounted || _approvalCelebrationShowing || _shopId.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final marker =
        reviewedAt?.trim().isNotEmpty == true ? reviewedAt!.trim() : 'approved';
    final preferenceKey = 'barber_approval_celebrated_$_shopId';
    if (prefs.getString(preferenceKey) == marker) return;
    await prefs.setString(preferenceKey, marker);

    if (!mounted) return;
    _approvalCelebrationShowing = true;
    try {
      await showGeneralDialog<void>(
        context: context,
        barrierDismissible: true,
        barrierLabel: 'Shop approval confirmed',
        barrierColor: KeshColors.navyPrimary.withValues(alpha: 0.62),
        transitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (context, _, __) => const _ShopApprovalCelebration(),
        transitionBuilder: (context, animation, _, child) {
          final curve = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutBack,
          );
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(scale: curve, child: child),
          );
        },
      );
    } finally {
      _approvalCelebrationShowing = false;
    }
  }

  Future<void> _refreshSubscription() async {
    try {
      final subscription =
          await BedrockClient.instance.getKeshKartSubscription();
      if (mounted) setState(() => _subscription = subscription);
    } catch (_) {
      // Keep the previously confirmed status visible during a transient failure.
    }
  }

  Future<void> _loadTodayAppointments({int attempt = 0}) async {
    if (_shopId.isEmpty) return;
    if (mounted) {
      setState(() {
        _isLoadingAppointments = true;
        _appointmentLoadError = null;
      });
    }
    try {
      // Request an error instead of accepting [] when the first request is a
      // temporary failure. An empty list is meaningful only after this query
      // succeeds.
      final rows = await BedrockClient().queryCollection(
        'appointments',
        params: {'shopId': _shopId},
        throwOnError: true,
      );
      final now = DateTime.now();
      final start =
          DateTime(now.year, now.month, now.day).millisecondsSinceEpoch;
      final end =
          DateTime(now.year, now.month, now.day + 1).millisecondsSinceEpoch;
      final appointments =
          rows
              .map(_unwrapData)
              .where((doc) => doc.isNotEmpty)
              .where((doc) => _text(doc['shopId']) == _shopId)
              .toList()
            ..sort(
              (a, b) => _millis(
                a['slotStart'] ?? a['time'],
              ).compareTo(_millis(b['slotStart'] ?? b['time'])),
            );
      final today =
          appointments.where((doc) {
            final slot = _millis(doc['slotStart'] ?? doc['time']);
            return slot >= start && slot < end;
          }).toList();
      if (!mounted) return;
      setState(() {
        _todayAppointments = today;
        _hasLoadedAppointments = true;
        _isLoadingAppointments = false;
        _appointmentLoadError = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoadingAppointments = false);
      if (attempt == 0) {
        await Future<void>.delayed(const Duration(milliseconds: 700));
        if (mounted) unawaited(_loadTodayAppointments(attempt: 1));
      } else if (!_hasLoadedAppointments && mounted) {
        setState(() {
          _appointmentLoadError =
              'Appointments could not be loaded. Pull down to retry.';
        });
      }
    }
  }

  Future<void> _toggleOpen(bool value) async {
    if (_updatingOpen || _shopId.isEmpty) return;
    if (value && !_isVerified) {
      _showVerificationRequired();
      return;
    }
    if (value &&
        (!_hasServiceMenu || !_hasActiveSeat || !_hasAvailabilityHours)) {
      _showShopSetupRequired();
      return;
    }
    setState(() => _updatingOpen = true);
    try {
      if (value) {
        final subscription =
            await BedrockClient.instance.getKeshKartSubscription();
        if (!mounted) return;
        setState(() => _subscription = subscription);
        if (!_isProActive) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Activate your Pro subscription before opening the shop. An active Pro coupon also qualifies.',
              ),
            ),
          );
          return;
        }
      }
      final result = await BedrockClient().setKeshKartShopStatus(value);
      if (result == null || result['success'] != true) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result?['error']?.toString() ??
                    'Shop status could not be saved. Please retry.',
              ),
            ),
          );
        }
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isActive', value);
      if (mounted) setState(() => _isOpen = value);
    } finally {
      if (mounted) setState(() => _updatingOpen = false);
    }
  }

  void _showVerificationRequired() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Shop can open only after profile verification approval.',
        ),
      ),
    );
  }

  void _showShopSetupRequired() {
    final missing = [
      if (!_hasServiceMenu) 'service menu',
      if (!_hasActiveSeat) 'active seat',
      if (!_hasAvailabilityHours) 'availability hours',
    ];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Complete your ${missing.join(', ')} before opening the shop.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final queue =
        _todayAppointments
            .where((doc) => ['arrived', 'in_progress'].contains(_status(doc)))
            .length;
    final completed =
        _todayAppointments
            .where(
              (doc) => ['completed', 'done', 'served'].contains(_status(doc)),
            )
            .length;

    final bookingsCount =
        _hasLoadedAppointments ? '${_todayAppointments.length}' : '—';
    final queueCount = _hasLoadedAppointments ? '$queue' : '—';
    final completedCount = _hasLoadedAppointments ? '$completed' : '—';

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
        bottomNavigationBar: _buildDarkBottomNavigationBar(),
        body: SafeArea(
          child:
              _isLoading
                  ? const Center(
                    child: CircularProgressIndicator(color: Color(0xFFE5A93C)),
                  )
                  : KeshKartDesktopFrame(
                    maxWidth: 900,
                    child: RefreshIndicator(
                      color: const Color(0xFFE5A93C),
                      backgroundColor: const Color(0xFF132238),
                      onRefresh: _loadDashboard,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                        children: [
                          _buildTopBrandingRow(),
                          const SizedBox(height: 20),
                          _buildShopWelcomeRow(),
                          const SizedBox(height: 20),
                          _buildHeroCard(
                            bookingsCount,
                            queueCount,
                            completedCount,
                          ),
                          const SizedBox(height: 20),
                          _buildBeyondTodayCard(),
                          const SizedBox(height: 24),
                          if (_verificationStatus.toLowerCase() !=
                              'approved') ...[
                            _buildVerificationNotice(),
                            const SizedBox(height: 18),
                          ],
                          if (_todayAppointments.isNotEmpty) ...[
                            _sectionTitle('Today Appointments'),
                            const SizedBox(height: 12),
                            _buildAppointmentList(),
                            const SizedBox(height: 24),
                          ],
                          _sectionTitle('Quick Actions'),
                          const SizedBox(height: 12),
                          _buildQuickActions(),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
        ),
      ),
    );
  }

  Widget _buildTopBrandingRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Kesh',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.4,
                    ),
                  ),
                  TextSpan(
                    text: 'Kart',
                    style: TextStyle(
                      color: Color(0xFFE5A93C),
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'B A R B E R',
              style: TextStyle(
                color: Color(0xFF8B9BB0),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 3.5,
              ),
            ),
          ],
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFF132238),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFFE5A93C),
              size: 22,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No new notifications right now.'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildShopWelcomeRow() {
    final hasPhoto = _shopPhotos.isNotEmpty;
    return Row(
      children: [
        Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFCAA052), width: 2.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipOval(
            child:
                hasPhoto
                    ? Image.network(
                      _shopPhotos.first,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _fallbackAvatar(),
                    )
                    : _fallbackAvatar(),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome back',
                style: TextStyle(
                  color: Color(0xFF8B9BB0),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _shopName.isNotEmpty ? _shopName : 'Your shop',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 6),
              InkWell(
                onTap: () => _toggleOpen(!_isOpen),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4.5,
                  ),
                  decoration: BoxDecoration(
                    color:
                        _isOpen
                            ? const Color(0xFF0D3327)
                            : const Color(0xFF1B283A),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color:
                          _isOpen
                              ? const Color(0xFF165B45)
                              : const Color(0xFF33455E),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6.5,
                        height: 6.5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              _isOpen
                                  ? const Color(0xFF2DD4BF)
                                  : const Color(0xFF94A3B8),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _isOpen ? 'SHOP OPEN' : 'SHOP CLOSED',
                        style: TextStyle(
                          color:
                              _isOpen
                                  ? const Color(0xFF2DD4BF)
                                  : const Color(0xFF94A3B8),
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_isProActive) ...[const SizedBox(width: 8), _buildProBadge()],
            ],
          ),
        ),
      ],
    );
  }

  Widget _fallbackAvatar() {
    return Container(
      color: const Color(0xFF132238),
      child: const Icon(
        Icons.storefront_rounded,
        color: Color(0xFFCAA052),
        size: 28,
      ),
    );
  }

  Widget _buildHeroCard(
    String bookingsCount,
    String queueCount,
    String completedCount,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 220,
              child: Image.network(
                'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?w=600&auto=format&fit=crop&q=80',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      const Color(0xFF0C192E),
                      const Color(0xFF0C192E).withValues(alpha: 0.94),
                      const Color(0xFF0C192E).withValues(alpha: 0.65),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 24,
              right: 22,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'GOOD\nHAIR\nBRIGHTER\nDAYS',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: const Color(0xFFE5A93C).withValues(alpha: 0.70),
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    width: 22,
                    height: 2,
                    color: const Color(0xFFE5A93C).withValues(alpha: 0.70),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'A better day.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.6,
                      height: 1.15,
                    ),
                  ),
                  const Text(
                    'One great visit\nat a time.',
                    style: TextStyle(
                      color: Color(0xFFE5A93C),
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.6,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 34,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5A93C),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Great hair. Happier people.\nThat's the plan.",
                    style: TextStyle(
                      color: Color(0xFF9EAEC4),
                      fontSize: 13.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: _buildMetricCard(
                          icon: Icons.calendar_today_rounded,
                          value: bookingsCount,
                          label: 'Bookings',
                          onTap: _openQueue,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildMetricCard(
                          icon: Icons.groups_rounded,
                          value: queueCount,
                          label: 'In queue',
                          onTap: _openQueue,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildMetricCard(
                          icon: Icons.check_rounded,
                          value: completedCount,
                          label: 'Completed',
                          onTap: () => _openInsights(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required String value,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF071426).withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE5A93C), width: 1.5),
              ),
              child: Icon(icon, size: 16, color: const Color(0xFFE5A93C)),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w900,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF8C9BB0),
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBeyondTodayCard() {
    final weeklyBookings = _weeklyActivity.fold<int>(
      0,
      (total, row) => total + _activityCount(row['bookings']),
    );
    final progressTitle =
        !_hasLoadedWeeklyActivity
            ? 'Loading weekly\nactivity…'
            : weeklyBookings == 0
            ? 'Your first booking\nwill show here.'
            : '$weeklyBookings booking${weeklyBookings == 1 ? '' : 's'}\nthis week.';
    final progressBody =
        !_hasLoadedWeeklyActivity
            ? 'Checking your appointment history.'
            : weeklyBookings == 0
            ? 'Keep your shop open to receive bookings.'
            : 'Based on your recorded appointments.';
    return InkWell(
      onTap: () => _openInsights(),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 8),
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
                      'Beyond today',
                      style: TextStyle(
                        color: Color(0xFF091629),
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'A quick peek at your progress.',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF64748B),
                  size: 26,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(flex: 6, child: _buildMiniBarChart()),
                Container(
                  width: 1,
                  height: 75,
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  color: const Color(0xFFF1EAE0),
                ),
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        progressTitle,
                        style: const TextStyle(
                          color: Color(0xFF091629),
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        progressBody,
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniBarChart() {
    if (!_hasLoadedWeeklyActivity) {
      return const SizedBox(
        height: 102,
        child: Center(
          child: SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    if (_weeklyActivity.isEmpty) {
      return const SizedBox(
        height: 102,
        child: Center(
          child: Text(
            'No activity yet',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF64748B),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }
    final maxBookings = _weeklyActivity
        .map((row) => _activityCount(row['bookings']))
        .fold<int>(0, (max, value) => value > max ? value : max);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 80,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:
                _weeklyActivity.map((day) {
                  final bookings = _activityCount(day['bookings']);
                  final isHighlight = bookings > 0 && bookings == maxBookings;
                  final barHeight =
                      maxBookings == 0 ? 3.0 : 6 + 56 * bookings / maxBookings;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (isHighlight) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFC7983E),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '$bookings',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Container(
                        width: 14,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color:
                              isHighlight
                                  ? const Color(0xFFD4A745)
                                  : const Color(0xFFEADBCE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  );
                }).toList(),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children:
              _weeklyActivity.map((day) {
                return SizedBox(
                  width: 20,
                  child: Text(
                    _activityLabel(day['date']),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF8C96A5),
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }

  int _activityCount(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse('$value') ?? 0;
  }

  String _activityLabel(dynamic value) {
    final date = DateTime.tryParse('$value');
    return date == null ? '—' : DateFormat('E').format(date);
  }

  Widget _buildDarkBottomNavigationBar() {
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
                onTap: () {},
              ),
              _buildDarkNavItem(
                icon: Icons.bar_chart_rounded,
                label: 'Insights',
                isSelected: false,
                onTap: () => _openInsights(customers: false),
              ),
              _buildDarkNavItem(
                icon: Icons.groups_rounded,
                label: 'Customers',
                isSelected: false,
                onTap: () => _openInsights(customers: true),
              ),
              _buildDarkNavItem(
                icon: Icons.storefront_rounded,
                label: 'My shop',
                isSelected: false,
                onTap: _openProfile,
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
    final inactiveColor = const Color(0xFF8B9BB0);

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
              textScaler: TextScaler.noScaling,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

  Widget _buildProBadge() => Semantics(
    button: true,
    label: 'KeshKart Pro $_proExpiryLabel',
    child: Tooltip(
      message: 'KeshKart Pro $_proExpiryLabel',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _openSubscription,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: _ink,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFFE4B33B), width: 1.2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26091426),
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.workspace_premium_rounded,
                  size: 17,
                  color: Color(0xFFE4B33B),
                ),
                SizedBox(width: 4),
                Text(
                  'PRO',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  List<String> _validShopPhotos(List<String> photos) {
    return photos.where((photo) {
      final value = photo.trim();
      if (value.isEmpty || value.startsWith('shimmer_')) return false;
      return value.contains('/shop_photos/$_shopId/') ||
          value.contains('/shop_verifications/$_shopId/') ||
          value.startsWith('shop_photos/$_shopId/') ||
          value.startsWith('shop_verifications/$_shopId/');
    }).toList();
  }

  Future<List<String>> _resolveShopPhotos(List<String> photos) async {
    final resolved = <String>[];
    for (final photo in photos) {
      try {
        final refreshed = await BedrockClient().getDownloadUrl(photo);
        if (refreshed != null && refreshed.isNotEmpty) resolved.add(refreshed);
      } catch (_) {
        // Never render a stale signed URL. The next profile refresh can retry.
      }
    }
    return resolved;
  }

  Future<void> _refreshShopPhotos(List<String> photos) async {
    final resolved = await _resolveShopPhotos(photos);
    if (!mounted) return;
    setState(() => _shopPhotos = resolved);
  }

  Widget _buildVerificationNotice() {
    final status = _verificationStatus.toLowerCase();
    final isPending = status == 'pending';
    final isRejected = status == 'rejected';
    final color =
        isRejected
            ? const Color(0xFFEF4444)
            : isPending
            ? const Color(0xFFF59E0B)
            : const Color(0xFF3B82F6);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF101E32),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Icon(
            isRejected
                ? Icons.error_outline_rounded
                : isPending
                ? Icons.hourglass_top_rounded
                : Icons.verified_user_outlined,
            color: color,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              isRejected
                  ? 'Shop verification was rejected. Submit a fresh live shop photo from Profile.'
                  : isPending
                  ? 'Shop verification is under review. Customers will see you after approval.'
                  : 'Verify your shop from Profile to appear in customer discovery.',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
          TextButton(
            onPressed: () => _openProfile(promptForShopVerification: true),
            child: const Text(
              'Verify',
              style: TextStyle(color: Color(0xFFE5A93C)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      _HomeAction(Icons.qr_code_scanner, 'Check in', _openReceiptScanner),
      _HomeAction(Icons.groups_outlined, 'Live Queue', _openQueue),
      _HomeAction(
        Icons.person_add_alt_1_outlined,
        'Walk-ins',
        () => Navigator.push(
          context,
          slideUpRoute(const BarberWalkInQueueScreen()),
        ),
      ),
      _HomeAction(
        Icons.design_services_outlined,
        'Services',
        _openServices,
        needsAttention: !_hasServiceMenu,
      ),
      _HomeAction(
        Icons.chair_outlined,
        'Seats',
        _openSeats,
        needsAttention: !_hasActiveSeat,
      ),
      _HomeAction(
        Icons.groups_outlined,
        'Staff',
        () => Navigator.push(
          context,
          slideUpRoute(const BarberStaffManagementScreen()),
        ),
      ),
      _HomeAction(
        Icons.schedule_outlined,
        'Availability',
        _openAvailability,
        needsAttention: !_hasAvailabilityHours,
      ),
      _HomeAction(
        Icons.local_offer_outlined,
        'Promotions',
        () => Navigator.push(
          context,
          slideUpRoute(const BarberPromotionsScreen()),
        ),
      ),
      _HomeAction(Icons.person_outline, 'Profile', _openProfile),
      _HomeAction(
        Icons.workspace_premium_outlined,
        'KeshKart Pro',
        _openSubscription,
      ),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: KeshKartDesktopFrame.isWide(context) ? 3 : 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return InkWell(
          onTap: action.onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: _cardDecoration(),
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _actionIcon(action.icon, size: 36),
                    if (action.needsAttention)
                      const Positioned(
                        top: -1,
                        right: -1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Color(0xFFEF4444),
                            shape: BoxShape.circle,
                            border: Border.fromBorderSide(
                              BorderSide(color: Color(0xFF101E32), width: 2),
                            ),
                          ),
                          child: SizedBox(width: 11, height: 11),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    action.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openInsights({bool customers = false}) {
    Navigator.push(
      context,
      slideUpRoute(BarberInsightsScreen(customersFirst: customers)),
    );
  }

  Widget _buildAppointmentList() {
    if (!_hasLoadedAppointments || _isLoadingAppointments) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: _cardDecoration(),
        child: const Row(
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 12),
            Text(
              'Loading today\'s appointments…',
              style: TextStyle(color: _muted, fontSize: 13),
            ),
          ],
        ),
      );
    }
    if (_appointmentLoadError != null) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: _cardDecoration(),
        child: Text(
          _appointmentLoadError!,
          style: const TextStyle(color: _muted, fontSize: 13),
        ),
      );
    }
    if (_todayAppointments.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: _cardDecoration(),
        child: const Text(
          'No appointments for today. Keep your shop open to receive bookings.',
          style: TextStyle(color: _muted, fontSize: 13),
        ),
      );
    }
    return Column(children: _todayAppointments.map(_appointmentTile).toList());
  }

  Widget _appointmentTile(Map<String, dynamic> doc) {
    final id = _text(doc['id'], fallback: _text(doc['_id']));
    final status = _status(doc);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              _actionIcon(Icons.person_outline, size: 36),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _text(doc['customerName'], fallback: 'Customer'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_timeLabel(doc['slotStart'] ?? doc['time'])} - ${_text(doc['service'], fallback: 'Service')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF8B9BB0),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              _statusPill(status),
            ],
          ),
          if (id.isNotEmpty &&
              [
                'booked',
                'scheduled',
                'confirmed',
                'arrived',
                'in_progress',
              ].contains(status)) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                if (['booked', 'scheduled', 'confirmed'].contains(status))
                  Expanded(
                    child: OutlinedButton(
                      onPressed:
                          _updatingAppointments.contains(id)
                              ? null
                              : () =>
                                  _updateAppointment(id, {'status': 'arrived'}),
                      child: const Text('Arrived'),
                    ),
                  ),
                if (['arrived', 'in_progress'].contains(status))
                  Expanded(
                    child: ElevatedButton(
                      onPressed:
                          _updatingAppointments.contains(id)
                              ? null
                              : () => _updateAppointment(id, {
                                'status':
                                    status == 'arrived'
                                        ? 'in_progress'
                                        : 'completed',
                                if (status == 'in_progress') 'isDone': true,
                              }),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _ink,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        status == 'arrived'
                            ? 'Start service'
                            : 'Complete visit',
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w900,
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF0C192E),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.25),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  Widget _actionIcon(IconData icon, {double size = 44}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF132238),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Icon(icon, color: const Color(0xFFE5A93C), size: size * 0.5),
    );
  }

  Widget _statusPill(String status) {
    final done = ['completed', 'done', 'served'].contains(status);
    final cancelled = status == 'cancelled';
    final color =
        cancelled
            ? const Color(0xFFEF4444)
            : done
            ? const Color(0xFF10B981)
            : const Color(0xFFE5A93C);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        _titleCase(status),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Future<void> _updateAppointment(String id, Map<String, dynamic> data) async {
    if (_updatingAppointments.contains(id)) return;
    setState(() => _updatingAppointments.add(id));
    try {
      final result = await BedrockClient().updateDocument('appointments', id, {
        ...data,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      if (result == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Appointment was not updated. Please refresh and retry.',
              ),
            ),
          );
        }
        return;
      }
      await _loadTodayAppointments();
    } finally {
      if (mounted) setState(() => _updatingAppointments.remove(id));
    }
  }

  void _openProfile({bool promptForShopVerification = false}) {
    if (_shopId.isEmpty) return;
    Navigator.push(
      context,
      slideUpRoute(
        BarberProfileScreen(
          barberId: _shopId,
          promptForShopVerification: promptForShopVerification,
        ),
      ),
    );
  }

  void _openQueue() {
    if (_shopId.isEmpty) return;
    Navigator.push(
      context,
      slideUpRoute(QueueManagementScreen(shopId: _shopId)),
    );
  }

  Future<void> _openReceiptScanner() async {
    if (_shopId.isEmpty) return;
    final checkedIn = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => const BarberReceiptScannerScreen(),
      ),
    );
    if (checkedIn == true) await _loadTodayAppointments();
  }

  Future<void> _openSubscription() async {
    await Navigator.push(
      context,
      slideUpRoute(const BarberSubscriptionScreen()),
    );
    if (mounted) await _refreshSubscription();
  }

  Future<void> _openServices() async {
    if (_shopId.isEmpty) return;
    await Navigator.push(
      context,
      slideUpRoute(GroomingMenuScreen(barberId: _shopId)),
    );
    if (mounted) await _loadDashboard();
  }

  Future<void> _openSeats() async {
    await Navigator.push(context, slideUpRoute(const BarberSeatsScreen()));
    if (mounted) await _loadDashboard();
  }

  Future<void> _openAvailability() async {
    await Navigator.push(
      context,
      slideUpRoute(const BarberAvailabilityScreen()),
    );
    if (mounted) await _loadDashboard();
  }

  Map<String, dynamic> _unwrapData(dynamic row) {
    if (row is! Map) return {};
    final data = row['data'];
    if (data is Map) {
      return {
        ...Map<String, dynamic>.from(data),
        if (row['id'] != null) 'id': row['id'],
        if (row['_id'] != null) '_id': row['_id'],
      };
    }
    return Map<String, dynamic>.from(row);
  }

  String _status(Map<String, dynamic> doc) {
    return _text(
      doc['status'],
      fallback: doc['isDone'] == true ? 'completed' : 'booked',
    ).toLowerCase();
  }

  String _timeLabel(dynamic value) {
    final millis = _millis(value);
    if (millis <= 0) return 'Time pending';
    return DateFormat(
      'h:mm a',
    ).format(DateTime.fromMillisecondsSinceEpoch(millis));
  }

  int _millis(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return DateTime.tryParse(value?.toString() ?? '')?.millisecondsSinceEpoch ??
        0;
  }

  String _titleCase(String value) {
    final text = value.trim();
    if (text.isEmpty) return 'Booked';
    return text
        .split(RegExp(r'[_\s-]+'))
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase() + part.substring(1).toLowerCase())
        .join(' ');
  }

  String _text(dynamic value, {String fallback = ''}) {
    if (value == null) return fallback;
    final text = value.toString().trim();
    return text.isEmpty ? fallback : text;
  }
}

class _HomeAction {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool needsAttention;

  const _HomeAction(
    this.icon,
    this.label,
    this.onTap, {
    this.needsAttention = false,
  });
}

class _ShopSetupState {
  const _ShopSetupState({
    required this.hasServiceMenu,
    required this.hasActiveSeat,
    required this.hasAvailabilityHours,
  });

  final bool hasServiceMenu;
  final bool hasActiveSeat;
  final bool hasAvailabilityHours;
}
