import 'dart:convert';
import 'directions_icon.dart';

import 'package:flutter/material.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/customer/customer_barber_profile_page.dart';
import 'package:kesh_kart/theme/kesh_widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

int appointmentMillis(dynamic value) =>
    value is num
        ? value.toInt()
        : DateTime.tryParse('$value')?.millisecondsSinceEpoch ?? 0;

String shopId(Map<String, dynamic> row) =>
    '${row['shopId'] ?? row['barberId'] ?? row['id'] ?? row['_id'] ?? ''}';

/// Only completed visits create a regular relationship; cancelled/future visits do not.
Map<String, dynamic>? regularBarber(
  List<Map<String, dynamic>> shops,
  List<Map<String, dynamic>> appointments, {
  DateTime? now,
}) {
  final end = (now ?? DateTime.now()).millisecondsSinceEpoch;
  final visits = <String, int>{}, latest = <String, int>{};
  for (final a in appointments) {
    final time = appointmentMillis(a['slotStart']);
    if (a['status'] != 'completed' || time <= 0 || time > end) continue;
    final id = shopId(a);
    visits[id] = (visits[id] ?? 0) + 1;
    if (time > (latest[id] ?? 0)) latest[id] = time;
  }
  final matched =
      shops.where((s) => visits.containsKey(shopId(s))).toList()..sort((a, b) {
        final count = visits[shopId(b)]!.compareTo(visits[shopId(a)]!);
        return count != 0
            ? count
            : latest[shopId(b)]!.compareTo(latest[shopId(a)]!);
      });
  return matched.isEmpty
      ? null
      : {...matched.first, 'completedVisits': visits[shopId(matched.first)]};
}

class CustomerDiscoveryView extends StatefulWidget {
  const CustomerDiscoveryView({
    super.key,
    required this.name,
    required this.location,
    required this.loading,
    required this.hasLocation,
    required this.locationBlocked,
    this.error,
    required this.barbers,
    required this.appointments,
    required this.onRefresh,
    required this.onLocation,
    required this.onHistory,
    required this.onProfile,
    required this.onBook,
    this.onPrivacy,
    this.onTerms,
  });

  final String name, location;
  final bool loading, hasLocation, locationBlocked;
  final String? error;
  final List<Map<String, dynamic>> barbers, appointments;
  final Future<void> Function() onRefresh;
  final VoidCallback onLocation, onHistory, onProfile;
  final void Function(Map<String, dynamic>) onBook;
  final VoidCallback? onPrivacy, onTerms;

  @override
  State<CustomerDiscoveryView> createState() => _CustomerDiscoveryViewState();
}

class _CustomerDiscoveryViewState extends State<CustomerDiscoveryView> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedFilter =
      'Open now'; // 'Open now', 'Near me', 'Top rated', 'More'
  String? _selectedCategory;
  bool _moreOpenNowOnly = false;
  bool _savedOnly = false;
  double? _maximumDistanceKm;
  double? _minimumRating;
  String? _moreService;
  final Set<String> _favoriteShopIds = <String>{};
  Map<String, Map<String, dynamic>> _discoverOffers =
      <String, Map<String, dynamic>>{};

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _loadDiscoverOffers();
  }

  @override
  void didUpdateWidget(covariant CustomerDiscoveryView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.barbers != widget.barbers) _loadDiscoverOffers();
  }

  Future<void> _loadDiscoverOffers() async {
    final ids = widget.barbers.map(shopId).where((id) => id.isNotEmpty);
    if (ids.isEmpty) {
      if (mounted && _discoverOffers.isNotEmpty) {
        setState(() => _discoverOffers = <String, Map<String, dynamic>>{});
      }
      return;
    }
    try {
      final response = await BedrockClient.instance.keshKartDiscoverPromotions(
        ids,
      );
      final rawOffers = response?['offers'];
      final offers = <String, Map<String, dynamic>>{};
      if (rawOffers is Map) {
        rawOffers.forEach((id, offer) {
          if (offer is Map) {
            offers[id.toString()] = Map<String, dynamic>.from(offer);
          }
        });
      }
      if (mounted) setState(() => _discoverOffers = offers);
    } catch (_) {
      // Offers are an enhancement; discovery remains usable when unavailable.
    }
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favourite_barbers') ?? const <String>[];
    final ids = <String>{};
    for (final encoded in saved) {
      try {
        final decoded = jsonDecode(encoded);
        if (decoded is Map) {
          final id = '${decoded['id'] ?? ''}'.trim();
          if (id.isNotEmpty) ids.add(id);
        }
      } catch (_) {
        // One old or malformed favourite must not hide the rest of Discover.
      }
    }
    if (mounted) setState(() => _favoriteShopIds.addAll(ids));
  }

  Future<void> _toggleFavorite(Map<String, dynamic> barber) async {
    final id = shopId(barber);
    if (id.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final entries = prefs.getStringList('favourite_barbers') ?? <String>[];
    final byId = <String, Map<String, dynamic>>{};
    for (final encoded in entries) {
      try {
        final decoded = jsonDecode(encoded);
        if (decoded is Map) {
          final savedId = '${decoded['id'] ?? ''}'.trim();
          if (savedId.isNotEmpty) {
            byId[savedId] = Map<String, dynamic>.from(decoded);
          }
        }
      } catch (_) {
        // Remove malformed entries on the next successful save.
      }
    }

    final willSave = !_favoriteShopIds.contains(id);
    setState(() {
      if (willSave) {
        _favoriteShopIds.add(id);
      } else {
        _favoriteShopIds.remove(id);
      }
    });

    if (willSave) {
      byId[id] = <String, dynamic>{
        'id': id,
        'name': _name(barber),
        'area': _areaOrAddress(barber),
        'photoUrl': _shopPhoto(barber),
      };
    } else {
      byId.remove(id);
    }
    await prefs.setStringList(
      'favourite_barbers',
      byId.values.map(jsonEncode).toList(),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _isOpen(Map<String, dynamic> b) =>
      b.containsKey('isOpen') ? b['isOpen'] == true : b['isActive'] == true;

  String _name(Map<String, dynamic> b) =>
      '${b['shopName'] ?? b['name'] ?? 'Barber shop'}';

  List<String> _services(Map<String, dynamic> b) =>
      (b['services'] as List? ?? [])
          .map((s) => s is Map ? '${s['name'] ?? ''}' : '$s')
          .where((s) => s.isNotEmpty)
          .toList();

  String _shopPhoto(Map<String, dynamic> barber) {
    if (barber['photoUrl'] != null &&
        '${barber['photoUrl']}'.startsWith('http')) {
      return '${barber['photoUrl']}';
    }
    final gallery = barber['shopPhotos'];
    final candidates = <dynamic>[
      barber['displayShopPhotoUrl'],
      if (gallery is List) ...gallery,
      barber['verifiedShopPhotoUrl'],
      barber['shopVerificationPhotoUrl'],
      barber['profileUrl'],
    ];
    for (final candidate in candidates) {
      final url = candidate?.toString().trim() ?? '';
      if (url.startsWith('http://') || url.startsWith('https://')) {
        return url;
      }
    }
    return '';
  }

  String _areaOrAddress(Map<String, dynamic> b) {
    if (b['area'] != null && '${b['area']}'.isNotEmpty) {
      return '${b['area']}';
    }
    final addr = '${b['shopAddress'] ?? ''}'.trim();
    if (addr.isNotEmpty) {
      final parts = addr.split(',');
      return parts.isNotEmpty ? parts.first.trim() : addr;
    }
    final loc = b['location'];
    if (loc is Map && loc['city'] != null) {
      return '${loc['city']}';
    }
    return 'Ahmedabad';
  }

  String _fullAddress(Map<String, dynamic> barber) {
    final direct = '${barber['shopAddress'] ?? barber['address'] ?? ''}'.trim();
    if (direct.isNotEmpty) return direct;
    final location = barber['location'];
    if (location is Map) {
      final savedAddress =
          '${location['address'] ?? location['label'] ?? ''}'.trim();
      if (savedAddress.isNotEmpty) return savedAddress;
      final city = '${location['city'] ?? ''}'.trim();
      final state = '${location['state'] ?? ''}'.trim();
      return [city, state].where((part) => part.isNotEmpty).join(', ');
    }
    return '';
  }

  String _navigationDestination(Map<String, dynamic> barber) {
    for (final candidate in [barber['location'], barber['verifiedLocation']]) {
      if (candidate is Map) {
        final lat = num.tryParse(
          '${candidate['lat'] ?? candidate['latitude'] ?? ''}',
        );
        final lng = num.tryParse(
          '${candidate['lng'] ?? candidate['longitude'] ?? ''}',
        );
        if (lat != null && lng != null) return '$lat,$lng';
      }
    }
    return _fullAddress(barber);
  }

  Future<void> _openDirections(Map<String, dynamic> barber) async {
    final destination = _navigationDestination(barber);
    if (destination.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This shop has not added its address yet.'),
        ),
      );
      return;
    }
    final opened = await launchUrl(
      Uri.https('www.google.com', '/maps/dir/', {
        'api': '1',
        'destination': destination,
      }),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open directions.')),
      );
    }
  }

  double _rating(Map<String, dynamic> b) {
    if (b['rating'] is num) return (b['rating'] as num).toDouble();
    if (b['averageRating'] is num) {
      return (b['averageRating'] as num).toDouble();
    }
    return 4.8;
  }

  int _reviews(Map<String, dynamic> b) {
    if (b['reviewsCount'] is num) return (b['reviewsCount'] as num).toInt();
    if (b['reviewCount'] is num) return (b['reviewCount'] as num).toInt();
    return 120;
  }

  List<Map<String, dynamic>> _getProcessedBarbers() {
    final list = widget.barbers;
    return list.where((b) {
        final nameStr = _name(b).toLowerCase();
        final addrStr =
            '${b['shopAddress'] ?? ''} ${_areaOrAddress(b)}'.toLowerCase();
        final servStr = _services(b).join(' ').toLowerCase();
        final matchesQuery =
            _query.isEmpty ||
            nameStr.contains(_query.toLowerCase()) ||
            addrStr.contains(_query.toLowerCase()) ||
            servStr.contains(_query.toLowerCase());

        final matchesCategory =
            _selectedCategory == null ||
            servStr.contains(_selectedCategory!.toLowerCase()) ||
            nameStr.contains(_selectedCategory!.toLowerCase());

        final distance = (b['distanceKm'] as num?)?.toDouble();
        final matchesQuickFilter = _selectedFilter != 'Open now' || _isOpen(b);
        final matchesMoreFilters =
            (!_moreOpenNowOnly || _isOpen(b)) &&
            (!_savedOnly || _favoriteShopIds.contains(shopId(b))) &&
            (_maximumDistanceKm == null ||
                (distance != null && distance <= _maximumDistanceKm!)) &&
            (_minimumRating == null || _rating(b) >= _minimumRating!) &&
            (_moreService == null ||
                servStr.contains(_moreService!.toLowerCase()));

        return matchesQuery &&
            matchesCategory &&
            matchesQuickFilter &&
            matchesMoreFilters;
      }).toList()
      ..sort((a, b) {
        if (_selectedFilter == 'Top rated') {
          return _rating(b).compareTo(_rating(a));
        }
        if (_selectedFilter == 'Near me') {
          final distA = (a['distanceKm'] as num?) ?? double.infinity;
          final distB = (b['distanceKm'] as num?) ?? double.infinity;
          return distA.compareTo(distB);
        }
        return 0;
      });
  }

  @override
  Widget build(BuildContext context) {
    final regular = regularBarber(widget.barbers, widget.appointments);
    final displayedBarbers = _getProcessedBarbers();

    final firstName =
        widget.name.trim().isNotEmpty
            ? widget.name.trim().split(' ').first
            : 'Jaydip';

    final locationDisplay =
        widget.location.trim().isNotEmpty &&
                widget.location != 'Use my location'
            ? widget.location
            : 'Ahmedabad, Gujarat';

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F5),
      bottomNavigationBar: _buildBottomNav(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: RefreshIndicator(
              color: const Color(0xFFD48B38),
              onRefresh: widget.onRefresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Top Header Bar (Logo + Location pill, Notifications, Profile)
                          _buildTopHeader(locationDisplay),

                          const SizedBox(height: 20),

                          // 2. Hero Banner Card (Your next great haircut, Jaydip.)
                          _buildHeroBanner(
                            firstName,
                            regular,
                            locationAvailable: widget.hasLocation,
                          ),

                          const SizedBox(height: 26),

                          if (_discoverOffers.isNotEmpty) ...[
                            _buildOffersNearYou(),
                            const SizedBox(height: 26),
                          ],

                          // 3. Category Circles Row (Haircut, Beard, Facial, Hair Styling)
                          _buildCategoryRow(),

                          const SizedBox(height: 30),

                          // 4. Section Header (02 ── FIND YOUR NEXT CHAIR / Discover barbers)
                          _buildSectionHeader(),

                          const SizedBox(height: 16),

                          // 5. Search Field
                          _buildSearchBar(),

                          const SizedBox(height: 14),

                          // 6. Filter Chips Row (Open now, Near me, Top rated, More)
                          _buildFilterChips(),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),

                  // 7. Barber List Items
                  if (widget.loading)
                    const SliverPadding(
                      padding: EdgeInsets.all(40),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFFD48B38),
                          ),
                        ),
                      ),
                    )
                  else if (!widget.hasLocation)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 30,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.location_off_outlined,
                                size: 50,
                                color: Color(0xFFB0A798),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                widget.locationBlocked
                                    ? 'Location is blocked in browser settings'
                                    : 'Allow location to view shops',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2C2F36),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                widget.locationBlocked
                                    ? 'Use the site controls beside the address bar to allow Location for keshkart.com, then try again.'
                                    : 'We use your location to show nearby barber shops.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF888E9B),
                                ),
                              ),
                              const SizedBox(height: 14),
                              ElevatedButton.icon(
                                onPressed: widget.onLocation,
                                icon: const Icon(Icons.location_on_outlined),
                                label: Text(
                                  widget.locationBlocked
                                      ? 'Try location again'
                                      : 'Allow location',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (displayedBarbers.isEmpty)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 30,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.search_rounded,
                                size: 48,
                                color: Color(0xFFB0A798),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'No barbers found',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2C2F36),
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Try clearing your search query or filters',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF888E9B),
                                ),
                              ),
                              const SizedBox(height: 14),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _searchController.clear();
                                    _query = '';
                                    _selectedCategory = null;
                                    _selectedFilter = 'All';
                                  });
                                },
                                child: const Text(
                                  'Clear all filters',
                                  style: TextStyle(
                                    color: Color(0xFFE2613B),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                      sliver: SliverList.builder(
                        itemCount: displayedBarbers.length,
                        itemBuilder: (context, index) {
                          final barber = displayedBarbers[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _buildBarberCard(barber),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Top header with KeshKart logo, location selector, bell and profile
  Widget _buildTopHeader(String locationDisplay) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Brand logo & location pill
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Rich typography KeshKart
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.8,
                ),
                children: [
                  TextSpan(
                    text: 'Kesh',
                    style: TextStyle(color: Color(0xFF13161D)),
                  ),
                  TextSpan(
                    text: 'Kart',
                    style: TextStyle(color: Color(0xFFD48B38)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            // Location dropdown pill
            InkWell(
              onTap: widget.onLocation,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFE9DE),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: Color(0xFF383C46),
                    ),
                    const SizedBox(width: 4),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 170),
                      child: Text(
                        locationDisplay,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Popins',
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF282C35),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 16,
                      color: Color(0xFF383C46),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // Action icons: Notifications & Profile
        Row(
          children: [
            // Bell
            InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No new notifications'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                  border: Border.all(
                    color: const Color(0xFFE5DFD4),
                    width: 1.2,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: Color(0xFF161920),
                    size: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Profile
            InkWell(
              onTap: widget.onProfile,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                  border: Border.all(
                    color: const Color(0xFFE5DFD4),
                    width: 1.2,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.person_outline_rounded,
                    color: Color(0xFF161920),
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Hero Card Carousel Item
  Widget _buildHeroBanner(
    String firstName,
    Map<String, dynamic>? regular, {
    required bool locationAvailable,
  }) {
    return Container(
      width: double.infinity,
      height: 235,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF11141C),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Barbershop Man Haircut image
          Image.asset(
            'assets/images/login_bg.jpg',
            fit: BoxFit.cover,
            alignment: const Alignment(0.3, -0.3),
            errorBuilder:
                (_, __, ___) => Container(color: const Color(0xFF181C26)),
          ),

          // Deep Dark gradient overlay on the left for contrast
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: [0.0, 0.58, 1.0],
                colors: [
                  Color(0xF50D1016),
                  Color(0xB30D1016),
                  Color(0x330D1016),
                ],
              ),
            ),
          ),

          // Bottom shade for indicators
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: [0.0, 0.3],
                colors: [Color(0x880D1016), Colors.transparent],
              ),
            ),
          ),

          // Content inside Hero card
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      textScaler: TextScaler.noScaling,
                      text: TextSpan(
                        style: const TextStyle(
                          fontFamily: 'Popins',
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          height: 1.18,
                          letterSpacing: -0.4,
                        ),
                        children: [
                          const TextSpan(
                            text: 'Your next\ngreat haircut,\n',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: '$firstName.',
                            style: const TextStyle(color: Color(0xFFE5A93C)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Your familiar chair.\nOr a fresh find.',
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        fontFamily: 'Popins',
                        fontSize: 13,
                        color: Color(0xFFDFE2EA),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),

                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  runSpacing: 8,
                  children: [
                    // Golden "Book your next visit" pill button
                    InkWell(
                      onTap: () {
                        if (!locationAvailable) {
                          widget.onLocation();
                        } else if (regular != null) {
                          widget.onBook(regular);
                        } else if (widget.barbers.isNotEmpty) {
                          widget.onBook(widget.barbers.first);
                        }
                      },
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2A048),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFE2A048,
                              ).withValues(alpha: 0.35),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              locationAvailable
                                  ? Icons.arrow_forward_rounded
                                  : Icons.location_on_outlined,
                              color: Color(0xFF13161E),
                              size: 16,
                            ),
                            SizedBox(width: 8),
                            Text(
                              locationAvailable
                                  ? 'Book your next visit'
                                  : 'Allow location',
                              textScaler: TextScaler.noScaling,
                              style: const TextStyle(
                                fontFamily: 'Popins',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF13161E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Carousel page indicator dots at bottom center/right
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 4.5,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2A048),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Container(
                          width: 14,
                          height: 4.5,
                          decoration: BoxDecoration(
                            color: const Color(0x66BDB7AA),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Container(
                          width: 14,
                          height: 4.5,
                          decoration: BoxDecoration(
                            color: const Color(0x66BDB7AA),
                            borderRadius: BorderRadius.circular(3),
                          ),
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
    );
  }

  // Row of 4 Circular Category Icons
  Widget _buildCategoryRow() {
    final categories = [
      {'label': 'Haircut', 'icon': Icons.content_cut_rounded},
      {'label': 'Beard', 'icon': Icons.face_6_rounded},
      {'label': 'Facial', 'icon': Icons.face_3_rounded},
      {'label': 'Hair Styling', 'icon': Icons.waves_rounded},
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final diameter =
            ((constraints.maxWidth / categories.length) - 8)
                .clamp(48.0, 66.0)
                .toDouble();
        return Row(
          children:
              categories.map((cat) {
                final label = cat['label'] as String;
                final icon = cat['icon'] as IconData;
                final isSelected = _selectedCategory == label;

                return Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (_selectedCategory == label) {
                          _selectedCategory = null;
                        } else {
                          _selectedCategory = label;
                        }
                      });
                    },
                    borderRadius: BorderRadius.circular(35),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: diameter,
                          height: diameter,
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? const Color(
                                      0xFFE5A93C,
                                    ).withValues(alpha: 0.25)
                                    : const Color(0xFFF1EAE0),
                            shape: BoxShape.circle,
                            border:
                                isSelected
                                    ? Border.all(
                                      color: const Color(0xFFD48B38),
                                      width: 2,
                                    )
                                    : null,
                          ),
                          child: Center(
                            child: Icon(
                              icon,
                              size: 26,
                              color:
                                  isSelected
                                      ? const Color(0xFFB56A1E)
                                      : const Color(0xFF1A1D24),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              label,
                              textScaler: TextScaler.noScaling,
                              style: TextStyle(
                                fontFamily: 'Popins',
                                fontSize: 12.5,
                                fontWeight:
                                    isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                color: const Color(0xFF191C23),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
        );
      },
    );
  }

  // Section Header: 02 ── FIND YOUR NEXT CHAIR / Discover barbers / View all ➔
  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '02 ── FIND YOUR NEXT CHAIR',
                style: TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: Color(0xFF888E9B),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Discover barbers',
                style: TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: Color(0xFF11141A),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.bottomRight,
          child: InkWell(
            onTap: () {
              setState(() {
                _selectedFilter = 'All';
                _selectedCategory = null;
                _searchController.clear();
                _query = '';
              });
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Text(
                    'View all',
                    style: TextStyle(
                      fontFamily: 'Popins',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFC86F36),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 14,
                    color: Color(0xFFC86F36),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOffersNearYou() {
    final shopsById = <String, Map<String, dynamic>>{
      for (final shop in widget.barbers) shopId(shop): shop,
    };
    final entries = _discoverOffers.entries
        .where((entry) => shopsById.containsKey(entry.key))
        .take(6)
        .toList(growable: false);
    if (entries.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'OFFERS NEAR YOU',
          style: TextStyle(
            fontFamily: 'Popins',
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
            color: Color(0xFF888E9B),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: entries.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final entry = entries[index];
              final barber = shopsById[entry.key]!;
              final offer = entry.value;
              return Semantics(
                button: true,
                label:
                    'View ${offer['offer_label']} offer from ${_name(barber)}',
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap:
                      () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder:
                              (_) => CustomerBarberProfilePage(barber: barber),
                        ),
                      ),
                  child: Container(
                    width: 218,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0D8),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFFFD38D)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.local_offer_rounded,
                              size: 16,
                              color: Color(0xFFE05A35),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${offer['offer_label']}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Popins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFFE05A35),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          _name(barber),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Popins',
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF171A20),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${offer['title']}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Popins',
                            fontSize: 12,
                            color: Color(0xFF5F6878),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Search input bar
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5DFD4), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (q) => setState(() => _query = q),
        style: const TextStyle(
          fontFamily: 'Popins',
          fontSize: 14.5,
          color: Color(0xFF161920),
        ),
        decoration: InputDecoration(
          hintText: 'Search shop, area or service',
          hintStyle: const TextStyle(
            fontFamily: 'Popins',
            fontSize: 14.5,
            color: Color(0xFF8E94A0),
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF161920),
            size: 20,
          ),
          suffixIcon:
              _query.isNotEmpty
                  ? IconButton(
                    icon: const Icon(
                      Icons.clear,
                      size: 18,
                      color: Color(0xFF8E94A0),
                    ),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  )
                  : null,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 15,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: false,
        ),
      ),
    );
  }

  int get _moreFilterCount =>
      (_moreOpenNowOnly ? 1 : 0) +
      (_savedOnly ? 1 : 0) +
      (_maximumDistanceKm == null ? 0 : 1) +
      (_minimumRating == null ? 0 : 1) +
      (_moreService == null ? 0 : 1);

  List<String> get _availableServices {
    final services = <String>{};
    for (final barber in widget.barbers) {
      services.addAll(_services(barber));
    }
    final result = services.toList()..sort();
    return result.take(8).toList(growable: false);
  }

  Future<void> _showMoreFilters() async {
    var openNowOnly = _moreOpenNowOnly;
    var savedOnly = _savedOnly;
    var maximumDistance = _maximumDistanceKm;
    var minimumRating = _minimumRating;
    var service = _moreService;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => StatefulBuilder(
            builder:
                (context, setSheetState) => SafeArea(
                  top: false,
                  child: Container(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * 0.86,
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFAF8F5),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        Center(
                          child: Container(
                            width: 42,
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(0xFFD6D0C5),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Refine your search',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Choose what matters for this visit.',
                          style: TextStyle(color: Color(0xFF737A88)),
                        ),
                        const SizedBox(height: 20),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          value: openNowOnly,
                          onChanged:
                              (value) =>
                                  setSheetState(() => openNowOnly = value),
                          title: const Text('Open now'),
                          subtitle: const Text(
                            'Only show shops accepting appointments now',
                          ),
                        ),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          value: savedOnly,
                          onChanged:
                              (value) => setSheetState(() => savedOnly = value),
                          title: const Text('Saved shops'),
                          subtitle: const Text(
                            'See your favourite barbers first',
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Distance',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _filterChoice(
                              label: 'Any distance',
                              selected: maximumDistance == null,
                              onSelected:
                                  () => setSheetState(
                                    () => maximumDistance = null,
                                  ),
                            ),
                            for (final distance in const [2.0, 5.0, 10.0])
                              _filterChoice(
                                label: '${distance.toStringAsFixed(0)} km',
                                selected: maximumDistance == distance,
                                onSelected:
                                    () => setSheetState(
                                      () => maximumDistance = distance,
                                    ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Rating',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _filterChoice(
                              label: 'Any rating',
                              selected: minimumRating == null,
                              onSelected:
                                  () =>
                                      setSheetState(() => minimumRating = null),
                            ),
                            for (final rating in const [4.0, 4.5])
                              _filterChoice(
                                label: '$rating+',
                                selected: minimumRating == rating,
                                onSelected:
                                    () => setSheetState(
                                      () => minimumRating = rating,
                                    ),
                              ),
                          ],
                        ),
                        if (_availableServices.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          const Text(
                            'Service',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _filterChoice(
                                label: 'Any service',
                                selected: service == null,
                                onSelected:
                                    () => setSheetState(() => service = null),
                              ),
                              for (final item in _availableServices)
                                _filterChoice(
                                  label: item,
                                  selected: service == item,
                                  onSelected:
                                      () => setSheetState(() => service = item),
                                ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 26),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    _moreOpenNowOnly = false;
                                    _savedOnly = false;
                                    _maximumDistanceKm = null;
                                    _minimumRating = null;
                                    _moreService = null;
                                  });
                                  Navigator.pop(context);
                                },
                                child: const Text('Reset'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    _moreOpenNowOnly = openNowOnly;
                                    _savedOnly = savedOnly;
                                    _maximumDistanceKm = maximumDistance;
                                    _minimumRating = minimumRating;
                                    _moreService = service;
                                  });
                                  Navigator.pop(context);
                                },
                                child: const Text('Show shops'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
          ),
    );
  }

  Widget _filterChoice({
    required String label,
    required bool selected,
    required VoidCallback onSelected,
  }) => ChoiceChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => onSelected(),
    selectedColor: const Color(0xFFFFE4CF),
    side: BorderSide(
      color: selected ? const Color(0xFFE05A35) : const Color(0xFFE2DDD3),
    ),
  );

  // Filter chips: Open now, Near me, Top rated, More
  Widget _buildFilterChips() {
    final filters = ['Open now', 'Near me', 'Top rated'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          ...filters.map((filter) {
            final isSelected = _selectedFilter == filter;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedFilter = isSelected ? 'All' : filter;
                  });
                },
                borderRadius: BorderRadius.circular(20),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF12151D) : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color:
                          isSelected
                              ? const Color(0xFF12151D)
                              : const Color(0xFFE2DDD3),
                      width: 1.2,
                    ),
                  ),
                  child: Text(
                    filter,
                    style: TextStyle(
                      fontFamily: 'Popins',
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color:
                          isSelected ? Colors.white : const Color(0xFF181B22),
                    ),
                  ),
                ),
              ),
            );
          }),

          // Advanced discovery filters: distance, rating, service and saved shops.
          InkWell(
            onTap: _showMoreFilters,
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color:
                    _moreFilterCount > 0
                        ? const Color(0xFFFFE4CF)
                        : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color:
                      _moreFilterCount > 0
                          ? const Color(0xFFE05A35)
                          : const Color(0xFFE2DDD3),
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.tune_rounded,
                    size: 15,
                    color: Color(0xFF181B22),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _moreFilterCount == 0 ? 'More' : 'More ($_moreFilterCount)',
                    style: const TextStyle(
                      fontFamily: 'Popins',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF181B22),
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

  // Barber Shop Card
  Widget _buildBarberCard(Map<String, dynamic> b) {
    final photo = _shopPhoto(b);
    final distance = b['distanceKm'] as num?;
    final isOpen = _isOpen(b);
    final name = _name(b);
    final area = _areaOrAddress(b);
    final address = _fullAddress(b);
    final rating = _rating(b);
    final reviews = _reviews(b);
    final id = shopId(b);
    final isFavorite = _favoriteShopIds.contains(id);
    final offer = _discoverOffers[id];

    final usefulDistance =
        distance != null &&
        distance.isFinite &&
        distance >= 0 &&
        distance <= 100;
    final location =
        usefulDistance
            ? '${distance.toStringAsFixed(1)} km away · ${address.isNotEmpty ? address : area}'
            : address.isNotEmpty
            ? address
            : area;

    Widget shopImage({required double width, required double height}) =>
        Container(
          width: width,
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: const Color(0xFFEDE8DE),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (photo.isNotEmpty)
                Image.network(
                  photo,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _shopPhotoFallback(),
                )
              else
                _shopPhotoFallback(),
              Positioned(
                left: 6,
                bottom: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.68),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color:
                              isOpen
                                  ? const Color(0xFF22C55E)
                                  : const Color(0xFFEF4444),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isOpen ? 'Open now' : 'Closed',
                        style: const TextStyle(
                          fontFamily: 'Popins',
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF11141A),
                  letterSpacing: -0.2,
                ),
              ),
            ),
            IconButton(
              tooltip: isFavorite ? 'Remove favourite' : 'Save favourite',
              visualDensity: VisualDensity.compact,
              onPressed: () => _toggleFavorite(b),
              icon: Icon(
                isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                size: 19,
                color:
                    isFavorite
                        ? const Color(0xFFE25C38)
                        : const Color(0xFF1E2129),
              ),
            ),
          ],
        ),
        if (offer != null) ...[
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE8D2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.local_offer_rounded,
                  size: 13,
                  color: Color(0xFFE05A35),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    '${offer['offer_label']}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Popins',
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFE05A35),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xFFF5A623), size: 16),
            const SizedBox(width: 4),
            Text(
              rating.toStringAsFixed(1),
              style: const TextStyle(
                fontFamily: 'Popins',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF181B22),
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                '$reviews reviews',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 13,
                  color: Color(0xFF737A88),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 16,
              color: Color(0xFF787E8C),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                location,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 13,
                  color: Color(0xFF5F6878),
                  fontWeight: FontWeight.w500,
                  height: 1.25,
                ),
              ),
            ),
          ],
        ),
      ],
    );

    final action = SizedBox(
      width: double.infinity,
      height: 44,
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: isOpen ? () => widget.onBook(b) : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE05A35),
                disabledBackgroundColor: const Color(0xFF9E9E9E),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                elevation: isOpen ? 2 : 0,
                minimumSize: const Size.fromHeight(44),
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: Icon(
                isOpen ? Icons.calendar_month_outlined : Icons.lock_outline,
                size: 17,
              ),
              label: Text(
                isOpen ? 'Choose a time' : 'Shop closed',
                style: const TextStyle(
                  fontFamily: 'Popins',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          if (_navigationDestination(b).isNotEmpty) ...[
            const SizedBox(width: 8),
            Tooltip(
              message: 'Get directions',
              child: OutlinedButton(
                onPressed: () => _openDirections(b),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE05A35),
                  side: const BorderSide(color: Color(0xFFF0C4B8)),
                  minimumSize: const Size(44, 44),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const DirectionsIcon(),
              ),
            ),
          ],
        ],
      ),
    );

    return KeshEntrance(
      key: ValueKey<String>('barber-card-$id'),
      child: InkWell(
        onTap:
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CustomerBarberProfilePage(barber: b),
              ),
            ),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFECE7DE), width: 1.1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 380;
              if (compact) {
                return Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        shopImage(width: 90, height: 94),
                        const SizedBox(width: 12),
                        Expanded(child: details),
                      ],
                    ),
                    const SizedBox(height: 12),
                    action,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  shopImage(width: 104, height: 108),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [details, const SizedBox(height: 10), action],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _shopPhotoFallback() {
    return Container(
      color: const Color(0xFFEDE8DE),
      child: const Center(
        child: Icon(
          Icons.storefront_rounded,
          size: 44,
          color: Color(0xFFC2BAAE),
        ),
      ),
    );
  }

  // Floating / Curved Bottom Navigation Bar (Discover, Appointments, You)
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F5),
        border: Border(
          top: BorderSide(
            color: const Color(0xFFE8E2D6).withValues(alpha: 0.8),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // 1. Discover (Selected pill)
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1E6D8),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.content_cut_rounded,
                      size: 21,
                      color: Color(0xFF13161D),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Discover',
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        fontFamily: 'Popins',
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF13161D),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. Appointments
            Expanded(
              child: InkWell(
                onTap: widget.onHistory,
                borderRadius: BorderRadius.circular(16),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 22,
                        color: Color(0xFF484D58),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Appointments',
                        textScaler: TextScaler.noScaling,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Popins',
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF484D58),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 3. You (Profile)
            Expanded(
              child: InkWell(
                onTap: widget.onProfile,
                borderRadius: BorderRadius.circular(16),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 22,
                        color: Color(0xFF484D58),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'You',
                        textScaler: TextScaler.noScaling,
                        style: TextStyle(
                          fontFamily: 'Popins',
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF484D58),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
