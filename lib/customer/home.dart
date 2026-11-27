import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../bedrock_client.dart';
import 'customer_profile_page.dart';
import 'customer_bookings_page.dart';
import 'service_selection_screen.dart';
import 'discovery_view.dart';
import '../services/realtime_service.dart';
import '../services/notification_service.dart';

class CustomerHome extends StatefulWidget {
  const CustomerHome({super.key});
  @override
  State<CustomerHome> createState() => _CustomerHomeState();
}

class _CustomerHomeState extends State<CustomerHome> {
  static const _locationPromptSeenKey = 'customer_location_prompt_seen';
  static const _notificationPromptSeenKey = 'customer_notification_prompt_seen';

  final KeshKartRealtimeService _realtime = KeshKartRealtimeService();
  StreamSubscription<Map<String, dynamic>>? _realtimeSub;
  final Set<String> _subscribedBarberIds = <String>{};
  bool _loading = true;
  String? _error, _userId;
  String _name = '', _location = 'Use my location';
  double? _lat, _lng;
  List<Map<String, dynamic>> _barbers = [], _appointments = [];
  var _locationPromptVisible = false;
  var _notificationPromptVisible = false;
  var _locationAccessGranted = false;
  var _locationBlocked = false;
  @override
  void initState() {
    super.initState();
    _startRealtime();
    _load();
  }

  Future<void> _startRealtime() async {
    _realtimeSub = _realtime.events.listen(_handleRealtimeEvent);
    await _realtime.connect();
    if (mounted) _subscribeToBarbers();
  }

  void _subscribeToBarbers({bool force = false}) {
    if (!_realtime.isConnected) return;
    for (final barber in _barbers) {
      final id =
          '${barber['id'] ?? barber['_id'] ?? barber['uid'] ?? ''}'.trim();
      if (id.isEmpty || (!force && !_subscribedBarberIds.add(id))) continue;
      _subscribedBarberIds.add(id);
      _realtime.subscribeDocument(id);
    }
  }

  void _handleRealtimeEvent(Map<String, dynamic> event) {
    final type = event['type']?.toString();
    if (type == 'socket_reconnected') {
      _subscribeToBarbers(force: true);
      return;
    }
    if (type != 'document_change') return;

    final rawPayload = event['payload'];
    final payload =
        rawPayload is Map
            ? Map<String, dynamic>.from(rawPayload)
            : <String, dynamic>{};
    final rawDocument = payload['document'];
    final document =
        rawDocument is Map
            ? Map<String, dynamic>.from(rawDocument)
            : <String, dynamic>{};
    final collection =
        '${document['collection'] ?? payload['collection'] ?? ''}';
    if (collection != 'users') return;

    final documentId =
        '${document['id'] ?? payload['document_id'] ?? payload['id'] ?? ''}';
    final rawData = document['data'] ?? payload['data'];
    final delta =
        rawData is Map
            ? Map<String, dynamic>.from(rawData)
            : <String, dynamic>{};
    if (documentId.isEmpty ||
        (!delta.containsKey('isOpen') && !delta.containsKey('isActive'))) {
      return;
    }
    final index = _barbers.indexWhere(
      (barber) =>
          '${barber['id'] ?? barber['_id'] ?? barber['uid'] ?? ''}' ==
          documentId,
    );
    if (index < 0 || !mounted) return;

    final updated = List<Map<String, dynamic>>.from(_barbers);
    updated[index] = {...updated[index], ...delta};
    setState(() => _barbers = updated);
  }

  Map<String, dynamic> _unwrap(dynamic row) {
    if (row is! Map) return {};
    return {
      ...Map<String, dynamic>.from(row['data'] is Map ? row['data'] : row),
      if (row['id'] != null) 'id': row['id'],
    };
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final prefs = await SharedPreferences.getInstance();
      _userId = prefs.getString('bedrock_user_id') ?? prefs.getString('userId');
      _name = prefs.getString('name') ?? '';
      _lat = prefs.getDouble('lat');
      _lng = prefs.getDouble('lng');
      _location = prefs.getString('locationLabel') ?? 'Use my location';
      _locationAccessGranted = await _hasUsableLocationPermission();
      if (!_locationAccessGranted) {
        final permission = await Geolocator.checkPermission();
        _locationBlocked =
            permission == LocationPermission.deniedForever ||
            (permission == LocationPermission.denied &&
                prefs.getBool(_locationPromptSeenKey) == true);
        _lat = null;
        _lng = null;
        _location = 'Use my location';
      } else {
        _locationBlocked = false;
      }
      if (_userId == null || _userId!.isEmpty) {
        throw StateError('Please sign in again.');
      }
      if (_locationAccessGranted && _cityFromLabel(_location).isEmpty) {
        // Migrate the generic label saved by earlier releases. The profile
        // already owns the city, so customers do not need to allow location
        // again just to see it here.
        final savedCity = await _savedCity();
        if (!mounted) return;
        if (savedCity.isNotEmpty) {
          _location = savedCity;
          await prefs.setString('locationLabel', savedCity);
        }
      }
      final results = await Future.wait([
        if (_locationAccessGranted)
          BedrockClient().discoverKeshKartBarbers(throwOnError: true)
        else
          Future.value(<dynamic>[]),
        BedrockClient().queryCollection(
          'appointments',
          params: {'customerId': _userId!},
          throwOnError: true,
        ),
      ]);
      final barbers =
          results[0]
              .map(_unwrap)
              .where((b) => b['profileCompleted'] == true)
              .toList();
      for (final barber in barbers) {
        final location = barber['location'];
        final lat =
            location is Map ? double.tryParse('${location['lat']}') : null;
        final lng =
            location is Map ? double.tryParse('${location['lng']}') : null;
        if (_lat != null && _lng != null && lat != null && lng != null) {
          final a =
              math.pow(math.sin((lat - _lat!) * math.pi / 360), 2) +
              math.cos(_lat! * math.pi / 180) *
                  math.cos(lat * math.pi / 180) *
                  math.pow(math.sin((lng - _lng!) * math.pi / 360), 2);
          barber['distanceKm'] = 12742 * math.asin(math.sqrt(a.clamp(0, 1)));
        }
      }
      barbers.sort(
        (a, b) => ((a['distanceKm'] as num?) ?? double.infinity).compareTo(
          (b['distanceKm'] as num?) ?? double.infinity,
        ),
      );
      if (!mounted) return;
      setState(() {
        _barbers = barbers;
        _appointments = results[1].map(_unwrap).toList();
        _loading = false;
      });
      _maybePromptForLocation();
      await Future.wait(barbers.map(_resolveDisplayShopPhoto));
      if (!mounted) return;
      setState(() => _barbers = List<Map<String, dynamic>>.from(barbers));
      _subscribeToBarbers();
      unawaited(_maybePromptForNotifications());
    } catch (_) {
      if (mounted) {
        setState(() {
          _error =
              'We could not load your barbers and appointments. Please try again.';
          _loading = false;
        });
      }
    }
  }

  Future<bool> _hasUsableLocationPermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) return false;
    final permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  /// The browser can only show its permission dialog after a customer action.
  /// This one-time explainer makes that action explicit while keeping "Not now"
  /// a valid choice; the location pill remains available to retry later.
  Future<void> _maybePromptForLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final alreadyHasLocation =
        _locationAccessGranted &&
        prefs.getDouble('lat') != null &&
        prefs.getDouble('lng') != null;
    if (alreadyHasLocation ||
        prefs.getBool(_locationPromptSeenKey) == true ||
        _locationPromptVisible ||
        !mounted) {
      return;
    }

    _locationPromptVisible = true;
    try {
      final reduceMotion =
          MediaQuery.maybeOf(context)?.disableAnimations ?? false;
      final useLocation = await showGeneralDialog<bool>(
        context: context,
        barrierDismissible: false,
        barrierLabel: 'Location permission',
        barrierColor: Colors.black.withValues(alpha: 0.48),
        transitionDuration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 280),
        pageBuilder:
            (context, _, __) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _LocationPermissionPopup(
                  onAllow: () async {
                    // This call must begin inside the button's tap handler.
                    // Waiting for the dialog to close first loses the browser
                    // user gesture, so Chrome correctly refuses to show its
                    // location permission prompt.
                    final granted =
                        await _requestLocationPermissionFromUserGesture();
                    if (context.mounted) {
                      Navigator.pop(context, granted);
                    }
                  },
                  onNotNow: () => Navigator.pop(context, false),
                ),
              ),
            ),
        transitionBuilder: (context, animation, _, child) {
          final scale = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutBack,
          );
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(scale: scale, child: child),
          );
        },
      );

      await prefs.setBool(_locationPromptSeenKey, true);
      if (useLocation == true && mounted) {
        await _useLocation(permissionAlreadyGranted: true);
      }
    } finally {
      _locationPromptVisible = false;
    }
  }

  Future<bool> _requestLocationPermissionFromUserGesture() async {
    try {
      // Do not await any service or permission check before this call. On the
      // web, requestPermission must be initiated directly by a user gesture.
      final permission = await Geolocator.requestPermission();
      return permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse;
    } catch (_) {
      return false;
    }
  }

  Future<void> _maybePromptForNotifications() async {
    if (!_locationAccessGranted ||
        _lat == null ||
        _lng == null ||
        _notificationPromptVisible ||
        !NotificationService.canRequestPushAlerts ||
        !mounted) {
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_notificationPromptSeenKey) == true || !mounted) return;

    if (await NotificationService.hasPushPermission()) {
      await prefs.setBool(_notificationPromptSeenKey, true);
      return;
    }
    if (!mounted) return;

    _notificationPromptVisible = true;
    try {
      final reduceMotion =
          MediaQuery.maybeOf(context)?.disableAnimations ?? false;
      final result = await showGeneralDialog<PushAlertSetupResult?>(
        context: context,
        barrierDismissible: false,
        barrierLabel: 'Notification permission',
        barrierColor: Colors.black.withValues(alpha: 0.48),
        transitionDuration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 280),
        pageBuilder:
            (dialogContext, _, __) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _NotificationPermissionPopup(
                  onAllow: () async {
                    // This must begin in the customer's button tap so Chrome
                    // can show its own notifications Allow / Block prompt.
                    final setup = await NotificationService.enablePushAlerts();
                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext, setup);
                    }
                  },
                  onNotNow: () => Navigator.pop(dialogContext),
                ),
              ),
            ),
        transitionBuilder: (context, animation, _, child) {
          final scale = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutBack,
          );
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(scale: scale, child: child),
          );
        },
      );

      await prefs.setBool(_notificationPromptSeenKey, true);
      if (result != null && result != PushAlertSetupResult.enabled && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_notificationSetupMessage(result))),
        );
      }
    } finally {
      _notificationPromptVisible = false;
    }
  }

  String _notificationSetupMessage(PushAlertSetupResult result) {
    switch (result) {
      case PushAlertSetupResult.permissionDenied:
        return 'Notifications are blocked. Allow them in your browser settings to receive appointment updates.';
      case PushAlertSetupResult.vapidKeyMissing:
        return 'Notifications are not configured for this release yet.';
      case PushAlertSetupResult.tokenUnavailable:
      case PushAlertSetupResult.failed:
        return 'We could not enable notifications. Please try again later.';
      case PushAlertSetupResult.enabled:
        return '';
    }
  }

  /// Used by every visible "Allow location" button. Starting the browser
  /// request before any other await is essential: Chrome otherwise ignores it
  /// as a non-user-initiated permission request.
  Future<void> _requestLocationFromCustomerAction() async {
    final granted = await _requestLocationPermissionFromUserGesture();
    if (!granted) {
      if (mounted) {
        setState(() => _locationBlocked = true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Location is needed to view nearby shops. If it is blocked, allow it in browser site settings.',
            ),
          ),
        );
      }
      return;
    }
    await _useLocation(permissionAlreadyGranted: true);
  }

  Future<void> _resolveDisplayShopPhoto(Map<String, dynamic> barber) async {
    final barberId =
        '${barber['id'] ?? barber['_id'] ?? barber['uid'] ?? ''}'.trim();
    if (barberId.isNotEmpty &&
        ('${barber['verifiedShopPhotoUrl'] ?? barber['shopVerificationPhotoUrl'] ?? ''}'
            .trim()
            .isNotEmpty)) {
      final approvedUrl = await BedrockClient().getApprovedShopPhotoUrl(
        barberId,
      );
      if (approvedUrl != null && approvedUrl.isNotEmpty) {
        barber['displayShopPhotoUrl'] = approvedUrl;
        return;
      }
    }
    for (final candidate in _photoCandidates(barber)) {
      final value = _photoValue(candidate);
      if (value.isEmpty) continue;
      try {
        final signedUrl = await BedrockClient().getDownloadUrl(value);
        if (signedUrl != null && signedUrl.isNotEmpty) {
          barber['displayShopPhotoUrl'] = signedUrl;
          return;
        }
      } catch (_) {
        // A missing gallery image must not prevent discovery from loading.
      }
    }
  }

  Iterable<dynamic> _photoCandidates(Map<String, dynamic> barber) sync* {
    final gallery = barber['shopPhotos'];
    if (gallery is List) {
      yield* gallery;
    } else if (gallery != null) {
      yield gallery;
    }
    yield barber['verifiedShopPhotoUrl'];
    yield barber['shopVerificationPhotoUrl'];
    yield barber['profileUrl'];
  }

  String _photoValue(dynamic candidate) {
    if (candidate is Map) {
      candidate =
          candidate['url'] ??
          candidate['downloadUrl'] ??
          candidate['download_url'] ??
          candidate['path'] ??
          candidate['storagePath'];
    }
    return candidate?.toString().trim() ?? '';
  }

  String _cityFromLocation(dynamic location) {
    if (location is! Map) return '';
    for (final field in const ['city', 'locality', 'area', 'district']) {
      final value = location[field]?.toString().trim() ?? '';
      if (value.isNotEmpty) return value;
    }
    return '';
  }

  String _cityFromLabel(String label) {
    final normalized = label.trim();
    if (normalized.isEmpty ||
        normalized == 'Use my location' ||
        normalized == 'Location saved' ||
        normalized == 'Near your saved location') {
      return '';
    }
    return normalized.split(RegExp(r'\\s*[-,]\\s*')).first.trim();
  }

  Future<String> _savedCity() async {
    final labelCity = _cityFromLabel(_location);
    if (labelCity.isNotEmpty) return labelCity;
    if (_userId == null || _userId!.isEmpty) return '';

    try {
      final document = await BedrockClient().getDocument('users', _userId!);
      final profile = _unwrap(document ?? const <String, dynamic>{});
      return _cityFromLocation(profile['location']);
    } catch (_) {
      return '';
    }
  }

  Future<void> _useLocation({bool permissionAlreadyGranted = false}) async {
    try {
      if (!permissionAlreadyGranted) {
        final granted = await _requestLocationPermissionFromUserGesture();
        if (!granted) {
          throw StateError(
            'Allow location access to sort barbers by distance.',
          );
        }
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );
      // A city is not part of the browser GPS response. Resolve it only after
      // the customer has granted location access; the Google key stays on the
      // backend and an existing saved city remains the offline fallback.
      final city =
          await BedrockClient().resolveKeshKartCity(
            latitude: position.latitude,
            longitude: position.longitude,
          ) ??
          await _savedCity();
      final label = city.isEmpty ? 'Location saved' : city;
      final location = {
        'lat': position.latitude,
        'lng': position.longitude,
        'label': label,
        if (city.isNotEmpty) 'city': city,
      };
      if (_userId == null ||
          await BedrockClient().updateDocument('users', _userId!, {
                'location': location,
              }) ==
              null) {
        throw StateError('Location could not be saved. Please retry.');
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('lat', position.latitude);
      await prefs.setDouble('lng', position.longitude);
      await prefs.setString('locationLabel', label);
      if (mounted) await _load();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              error is StateError
                  ? error.message
                  : 'Location unavailable. You can still search by shop or area.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _open(Widget page) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => page));
    if (mounted) _load();
  }

  @override
  void dispose() {
    _realtimeSub?.cancel();
    _realtime.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomerDiscoveryView(
    name: _name,
    location: _location,
    loading: _loading,
    error: _error,
    barbers: _barbers,
    appointments: _appointments,
    hasLocation: _locationAccessGranted && _lat != null && _lng != null,
    locationBlocked: _locationBlocked,
    onRefresh: _load,
    onLocation: () {
      _requestLocationFromCustomerAction();
    },
    onHistory: () => _open(const CustomerBookingsPage()),
    onProfile: () => _open(const CustomerProfilePage()),
    onBook: (barber) => _open(ServiceSelectionScreen(barber: barber)),
    onPrivacy:
        kIsWeb ? () => Navigator.of(context).pushNamed('/privacy') : null,
    onTerms: kIsWeb ? () => Navigator.of(context).pushNamed('/terms') : null,
  );
}

class _LocationPermissionPopup extends StatefulWidget {
  const _LocationPermissionPopup({
    required this.onAllow,
    required this.onNotNow,
  });

  final Future<void> Function() onAllow;
  final VoidCallback onNotNow;

  @override
  State<_LocationPermissionPopup> createState() =>
      _LocationPermissionPopupState();
}

class _LocationPermissionPopupState extends State<_LocationPermissionPopup> {
  var _requesting = false;

  Future<void> _allowLocation() async {
    setState(() => _requesting = true);
    await widget.onAllow();
    if (mounted) setState(() => _requesting = false);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 390),
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 18),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDF9),
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33091426),
              blurRadius: 30,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              duration:
                  reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 520),
              curve: Curves.easeOutBack,
              tween: Tween(begin: reduceMotion ? 1.0 : 0.68, end: 1.0),
              builder:
                  (context, value, child) =>
                      Transform.scale(scale: value, child: child),
              child: Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  color: Color(0xFFF7E8D1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.location_on_rounded,
                  color: Color(0xFFD48B38),
                  size: 36,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Find barbers near you',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF101827),
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Allow location access to sort barbers by distance and show nearby shops first.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF5F6673),
                fontSize: 15,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _requesting ? null : _allowLocation,
                icon:
                    _requesting
                        ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                        : const Icon(Icons.near_me_rounded),
                label: Text(
                  _requesting ? 'Requesting permission…' : 'Allow location',
                ),
              ),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: _requesting ? null : widget.onNotNow,
              child: const Text('Not now'),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationPermissionPopup extends StatefulWidget {
  const _NotificationPermissionPopup({
    required this.onAllow,
    required this.onNotNow,
  });

  final Future<void> Function() onAllow;
  final VoidCallback onNotNow;

  @override
  State<_NotificationPermissionPopup> createState() =>
      _NotificationPermissionPopupState();
}

class _NotificationPermissionPopupState
    extends State<_NotificationPermissionPopup> {
  var _requesting = false;

  Future<void> _allowNotifications() async {
    setState(() => _requesting = true);
    await widget.onAllow();
    if (mounted) setState(() => _requesting = false);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 390),
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 18),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDF9),
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33091426),
              blurRadius: 30,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              duration:
                  reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 520),
              curve: Curves.easeOutBack,
              tween: Tween(begin: reduceMotion ? 1.0 : 0.68, end: 1.0),
              builder:
                  (context, value, child) =>
                      Transform.scale(scale: value, child: child),
              child: Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  color: Color(0xFFE7EFFB),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: Color(0xFF2768B3),
                  size: 34,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Stay updated about your booking',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF101827),
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Allow notifications for appointment reminders, queue updates, and booking changes.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF5F6673),
                fontSize: 15,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _requesting ? null : _allowNotifications,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2768B3),
                  foregroundColor: Colors.white,
                ),
                icon:
                    _requesting
                        ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                        : const Icon(Icons.notifications_none_rounded),
                label: Text(
                  _requesting
                      ? 'Requesting permission…'
                      : 'Allow notifications',
                ),
              ),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: _requesting ? null : widget.onNotNow,
              child: const Text('Not now'),
            ),
          ],
        ),
      ),
    );
  }
}
