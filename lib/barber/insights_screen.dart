import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kesh_kart/barber/home.dart';
import 'package:kesh_kart/barber/profile.dart';
import 'package:kesh_kart/commons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../bedrock_client.dart';
import '../layout/keshkart_desktop_frame.dart';

typedef InsightsLoader =
    Future<Map<String, dynamic>?> Function(
      int days,
      int page,
      String search,
      String segment,
    );

class BarberInsightsScreen extends StatefulWidget {
  const BarberInsightsScreen({
    super.key,
    this.customersFirst = false,
    this.loader,
  });
  final bool customersFirst;
  final InsightsLoader? loader;

  @override
  State<BarberInsightsScreen> createState() => _BarberInsightsScreenState();
}

class _BarberInsightsScreenState extends State<BarberInsightsScreen> {
  int _days = 30;
  int _page = 1;
  int _request = 0;
  late bool _customers;
  String _search = '';
  String _segment = '';
  final _searchController = TextEditingController();
  Map<String, dynamic>? _data;
  bool _loading = true;
  String? _error;
  String _shopId = '';
  String _shopName = 'Barber';
  String? _profileUrl;

  @override
  void initState() {
    super.initState();
    _customers = widget.customersFirst;
    _loadShopInfo();
    _load();
  }

  Future<void> _loadShopInfo() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _shopId = prefs.getString('shop_id') ?? prefs.getString('user_id') ?? '';
      _shopName = prefs.getString('shop_name') ?? 'Barber';
      _profileUrl = prefs.getString('shop_image_url');
    });
  }

  Future<void> _load() async {
    final request = ++_request;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data =
          await (widget.loader?.call(_days, _page, _search, _segment) ??
              BedrockClient().barberAnalytics(
                days: _days,
                page: _page,
                search: _search,
                segment: _segment,
              ));
      if (!mounted || request != _request) return;
      if (data == null || data['summary'] is! Map) {
        throw StateError('Insights unavailable');
      }
      setState(() {
        _data = data;
        _loading = false;
      });
    } catch (_) {
      if (mounted && request == _request) {
        setState(() {
          _loading = false;
          _error = 'We could not load your shop insights. Please retry.';
        });
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Map<String, dynamic> _map(String key) =>
      Map<String, dynamic>.from(_data?[key] as Map? ?? {});

  List<Map<String, dynamic>> _rows(String key) =>
      (_data?[key] as List? ?? [])
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();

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
            maxWidth: 800,
            child: RefreshIndicator(
              color: const Color(0xFFE5A93C),
              backgroundColor: const Color(0xFF132238),
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  _buildTopBar(canPop),
                  const SizedBox(height: 20),
                  _buildTitleSection(),
                  const SizedBox(height: 18),
                  _buildControlsStrip(),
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
                    _buildErrorPanel()
                  else ...[
                    if (_map('data_quality')['truncated'] == true) ...[
                      _notice(
                        'Partial history: latest records included. Totals may be approximate.',
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (_customers) ..._customerContent() else ..._overview(),
                    const SizedBox(height: 20),
                    _buildDefinitionsPanel(),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Top branding bar matching Home & Live Queue
  Widget _buildTopBar(bool canPop) {
    return LayoutBuilder(
      builder:
          (context, constraints) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (canPop) ...[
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
                  ],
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
                        textScaler: TextScaler.noScaling,
                        style: TextStyle(
                          color: Color(0xFFE5A93C),
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.3,
                        ),
                      ),
                      Text(
                        'B A R B E R',
                        textScaler: TextScaler.noScaling,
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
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
                      tooltip: 'Refresh',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFCAA052),
                            width: 2,
                          ),
                          color: const Color(0xFF132238),
                          image:
                              _profileUrl != null
                                  ? DecorationImage(
                                    image: NetworkImage(_profileUrl!),
                                    fit: BoxFit.cover,
                                  )
                                  : null,
                        ),
                        child:
                            _profileUrl == null
                                ? const Icon(
                                  Icons.storefront_rounded,
                                  size: 18,
                                  color: Color(0xFFCAA052),
                                )
                                : null,
                      ),
                      if (constraints.maxWidth >= 420) ...[
                        const SizedBox(width: 6),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 120),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Good day!',
                                textScaler: TextScaler.noScaling,
                                style: TextStyle(
                                  color: Color(0xFF8C9BB0),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                _shopName,
                                textScaler: TextScaler.noScaling,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ],
          ),
    );
  }

  /// Big Serif Title Section
  Widget _buildTitleSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _customers ? 'Customer book' : 'Shop insights',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Playfair',
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _customers
                    ? 'People & relationships · Real history'
                    : 'Business metrics · Last $_days days',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF8C9BB0),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'MEASURED\nDATA ONLY',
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
            Container(width: 32, height: 2, color: const Color(0xFFCAA052)),
          ],
        ),
      ],
    );
  }

  /// Strip with Tab Switcher (Overview vs Customers) & Period Filters
  Widget _buildControlsStrip() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Mode selector
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF0C192E),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _customers = false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color:
                          !_customers
                              ? const Color(0xFFE5A93C)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.insights_rounded,
                          size: 16,
                          color:
                              !_customers
                                  ? const Color(0xFF071426)
                                  : const Color(0xFF8C9BB0),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Overview',
                          textScaler: TextScaler.noScaling,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color:
                                !_customers
                                    ? const Color(0xFF071426)
                                    : const Color(0xFF8C9BB0),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _customers = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color:
                          _customers
                              ? const Color(0xFFE5A93C)
                              : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.groups_rounded,
                          size: 16,
                          color:
                              _customers
                                  ? const Color(0xFF071426)
                                  : const Color(0xFF8C9BB0),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Customers',
                          textScaler: TextScaler.noScaling,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color:
                                _customers
                                    ? const Color(0xFF071426)
                                    : const Color(0xFF8C9BB0),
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
        const SizedBox(height: 12),
        // Days pills
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final days in [7, 30, 90, 365]) ...[
                GestureDetector(
                  onTap:
                      _loading
                          ? null
                          : () {
                            setState(() {
                              _days = days;
                              _page = 1;
                            });
                            _load();
                          },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color:
                          _days == days
                              ? const Color(0xFFCAA052).withValues(alpha: 0.22)
                              : const Color(0xFF132238),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color:
                            _days == days
                                ? const Color(0xFFE5A93C)
                                : Colors.white.withValues(alpha: 0.08),
                        width: _days == days ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      days == 365 ? '1 year' : '$days days',
                      textScaler: TextScaler.noScaling,
                      style: TextStyle(
                        color:
                            _days == days
                                ? const Color(0xFFE5A93C)
                                : const Color(0xFF8C9BB0),
                        fontSize: 12,
                        fontWeight:
                            _days == days ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorPanel() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF132238),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 40,
            color: Colors.redAccent,
          ),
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

  List<Widget> _overview() {
    final s = _map('summary');
    final changes = _map('change_percent');

    return [
      // Grid of 4 Key Metrics in Ivory Cards
      LayoutBuilder(
        builder: (context, c) {
          final columns = c.maxWidth >= 600 ? 2 : 1;
          final width = (c.maxWidth - (columns - 1) * 12) / columns;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final item in [
                ('bookings', 'Appointments', Icons.calendar_month_rounded),
                ('completed', 'Completed visits', Icons.task_alt_rounded),
                ('customers', 'Booking customers', Icons.people_alt_rounded),
                (
                  'revenue_paise',
                  'Recorded sales',
                  Icons.currency_rupee_rounded,
                ),
              ])
                SizedBox(
                  width: width,
                  child: _metricCard(
                    title: item.$2,
                    value:
                        item.$1 == 'revenue_paise'
                            ? _money(s[item.$1])
                            : '${s[item.$1] ?? 0}',
                    change: changes[item.$1],
                    icon: item.$3,
                  ),
                ),
            ],
          );
        },
      ),
      const SizedBox(height: 20),

      // Activity Chart in Ivory Card
      _ivoryCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'APPOINTMENT ACTIVITY',
                        textScaler: TextScaler.noScaling,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xFFCAA052),
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Daily momentum',
                        textScaler: TextScaler.noScaling,
                        style: TextStyle(
                          color: Color(0xFF071426),
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF071426).withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Scrollable',
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF556578),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _activityChart(),
            const SizedBox(height: 14),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5A93C),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Bookings',
                  textScaler: TextScaler.noScaling,
                  style: TextStyle(fontSize: 11, color: Color(0xFF556578)),
                ),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFF071426),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Completed',
                  textScaler: TextScaler.noScaling,
                  style: TextStyle(fontSize: 11, color: Color(0xFF556578)),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),

      // Customer Relationships breakdown
      _ivoryCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CUSTOMER RELATIONSHIPS',
              textScaler: TextScaler.noScaling,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Color(0xFFCAA052),
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Retention & repeats',
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                color: Color(0xFF071426),
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 14),
            _valueRow('New completed customers', '${s['new_customers'] ?? 0}'),
            _valueRow(
              'Returning completed customers',
              '${s['returning_customers'] ?? 0}',
            ),
            _valueRow(
              'Returning share',
              _percent(s['returning_customer_rate']),
            ),
            _valueRow(
              'Regulars (3+ completed visits)',
              '${_map('customer_totals')['regular'] ?? 0}',
            ),
            _valueRow(
              'Inactive (60+ days without visit)',
              '${_map('customer_totals')['inactive'] ?? 0}',
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () => setState(() => _customers = true),
              child: Wrap(
                spacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: const [
                  Text(
                    'Explore your customers',
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(
                      color: Color(0xFF9E7022),
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 14,
                    color: Color(0xFF9E7022),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),

      // Operations breakdown
      _ivoryCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'OPERATIONS',
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                color: Color(0xFFCAA052),
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Fulfillment & efficiency',
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                color: Color(0xFF071426),
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 14),
            _valueRow('Completion rate', _percent(s['completion_rate'])),
            _valueRow('Cancellation rate', _percent(s['cancellation_rate'])),
            _valueRow('No-show rate', _percent(s['no_show_rate'])),
            _valueRow('No-shows in period', '${s['no_shows'] ?? 0}'),
            _valueRow('Upcoming active bookings', '${s['upcoming'] ?? 0}'),
            _valueRow('Recorded sales', _money(s['revenue_paise'])),
            _valueRow('Average ticket', _money(s['average_ticket_paise'])),
          ],
        ),
      ),
      const SizedBox(height: 16),

      // Weekday Distribution
      _ivoryCard(child: _bars('Visits by weekday', _rows('weekdays'))),
    ];
  }

  List<Widget> _customerContent() {
    return [
      // Search Bar styled dark navy with gold border
      Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0C192E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFCAA052).withValues(alpha: 0.4),
          ),
        ),
        child: TextField(
          controller: _searchController,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          textInputAction: TextInputAction.search,
          onSubmitted: (v) {
            _search = v;
            _page = 1;
            _load();
          },
          decoration: InputDecoration(
            hintText: 'Search customer name...',
            hintStyle: const TextStyle(color: Color(0xFF8C9BB0)),
            prefixIcon: IconButton(
              tooltip: 'Search',
              icon: const Icon(Icons.search_rounded, color: Color(0xFFE5A93C)),
              onPressed: () {
                _search = _searchController.text;
                _page = 1;
                _load();
              },
            ),
            suffixIcon:
                _searchController.text.isNotEmpty
                    ? IconButton(
                      tooltip: 'Clear',
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.white60,
                      ),
                      onPressed: () {
                        _searchController.clear();
                        _search = '';
                        _page = 1;
                        _load();
                      },
                    )
                    : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
      const SizedBox(height: 12),

      // Segment filters
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final segment in [
              ('', 'All customers'),
              ('regular', 'Regulars'),
              ('inactive', 'Inactive 60+ days'),
            ]) ...[
              GestureDetector(
                onTap: () {
                  setState(() {
                    _segment = segment.$1;
                    _page = 1;
                  });
                  _load();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color:
                        _segment == segment.$1
                            ? const Color(0xFFE5A93C)
                            : const Color(0xFF132238),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color:
                          _segment == segment.$1
                              ? const Color(0xFFE5A93C)
                              : Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Text(
                    segment.$2,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          _segment == segment.$1
                              ? FontWeight.w800
                              : FontWeight.w500,
                      color:
                          _segment == segment.$1
                              ? const Color(0xFF071426)
                              : const Color(0xFF8C9BB0),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ],
        ),
      ),
      const SizedBox(height: 16),

      // Customer Cards List
      if (_rows('customers').isEmpty)
        _notice(
          'No customers match this view. Customer insights appear after appointments are recorded.',
        )
      else
        for (final c in _rows('customers')) ...[
          _customerCard(c),
          const SizedBox(height: 12),
        ],

      // Pagination
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed:
                _page > 1
                    ? () {
                      _page--;
                      _load();
                    }
                    : null,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFE5A93C),
            ),
            child: const Text('Previous'),
          ),
          Text(
            'Page $_page · ${_map('pagination')['total'] ?? 0} total',
            style: const TextStyle(color: Color(0xFF8C9BB0), fontSize: 12),
          ),
          TextButton(
            onPressed:
                _map('pagination')['has_next'] == true
                    ? () {
                      _page++;
                      _load();
                    }
                    : null,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFE5A93C),
            ),
            child: const Text('Next'),
          ),
        ],
      ),
    ];
  }

  Widget _customerCard(Map<String, dynamic> c) {
    final name = c['name']?.toString() ?? 'Customer';
    final initials =
        name
            .trim()
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
            .toUpperCase();
    final visits = c['completed'] ?? 0;
    final reliability = c['reliability']?.toString() ?? 'Active';
    final segment = c['segment']?.toString() ?? '';

    return _ivoryCard(
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF071426),
              border: Border.all(color: const Color(0xFFCAA052), width: 1.5),
            ),
            alignment: Alignment.center,
            child: Text(
              initials.isNotEmpty ? initials : 'C',
              style: const TextStyle(
                color: Color(0xFFE5A93C),
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
          title: Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF071426),
            ),
          ),
          subtitle: Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              Text(
                '$visits completed visits',
                style: const TextStyle(color: Color(0xFF556578), fontSize: 12),
              ),
              _customerPill(reliability),
              if (c['rebook_due'] == true) _customerPill('Rebook due'),
              if (segment.isNotEmpty) _customerPill(segment),
            ],
          ),
          children: [
            const Divider(color: Color(0xFFE8E0D2)),
            _valueRow(
              'Completed visits in period',
              '${c['period_visits'] ?? 0}',
            ),
            _valueRow('Total bookings', '${c['bookings'] ?? 0}'),
            _valueRow('First visit', _date(c['first_visit'])),
            _valueRow('Last visit', _date(c['last_visit'])),
            _valueRow(
              'Avg gap between visits',
              c['average_gap_days'] == null
                  ? 'First visit'
                  : '${c['average_gap_days']} days',
            ),
            _valueRow('Cancellations', '${c['cancelled'] ?? 0}'),
            _valueRow('No-shows', '${c['no_shows'] ?? 0}'),
          ],
        ),
      ),
    );
  }

  Widget _customerPill(String label) {
    Color bg = const Color(0xFFE5A93C).withValues(alpha: 0.18);
    Color textColor = const Color(0xFF8C5D00);
    if (label.toLowerCase().contains('inactive')) {
      bg = Colors.red.withValues(alpha: 0.12);
      textColor = Colors.red.shade800;
    } else if (label.toLowerCase().contains('regular')) {
      bg = const Color(0xFF4CAF50).withValues(alpha: 0.15);
      textColor = const Color(0xFF2E7D32);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }

  Widget _metricCard({
    required String title,
    required String value,
    required dynamic change,
    required IconData icon,
  }) {
    return _ivoryCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  textScaler: TextScaler.noScaling,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFCAA052),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(icon, color: const Color(0xFFCAA052), size: 18),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              fontFamily: 'Playfair',
              color: Color(0xFF071426),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            change == null
                ? 'Current period'
                : '${(change as num) >= 0 ? '+' : ''}$change% vs prior period',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color:
                  change == null
                      ? const Color(0xFF7E8B9B)
                      : (change as num) >= 0
                      ? const Color(0xFF2E7D32)
                      : Colors.red.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _ivoryCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8E0D2), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      // ExpansionTile/ListTile paints its ink effects on its nearest Material.
      // Keep that layer inside the card so taps remain visible on the ivory
      // surface rather than being hidden by this decorated container.
      child: Material(
        color: const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(20),
        child: child,
      ),
    );
  }

  Widget _activityChart() {
    final rows = _rows('daily');
    final max = rows.fold<num>(
      1,
      (m, r) => (r['bookings'] as num? ?? 0) > m ? r['bookings'] as num : m,
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  Text(
                    '${r['bookings']}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF556578),
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 80,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: 8,
                          height:
                              (2 + 76 * (r['bookings'] as num) / max)
                                  .toDouble(),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5A93C),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Container(
                          width: 8,
                          height:
                              (2 + 76 * (r['completed'] as num) / max)
                                  .toDouble(),
                          decoration: BoxDecoration(
                            color: const Color(0xFF071426),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${r['date']}'.length > 5
                        ? '${r['date']}'.substring(5)
                        : '${r['date']}',
                    style: const TextStyle(
                      fontSize: 9,
                      color: Color(0xFF7E8B9B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _bars(String title, List<Map<String, dynamic>> rows) {
    final max = rows.fold<num>(
      1,
      (m, r) => (r['count'] as num) > m ? r['count'] as num : m,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF071426),
          ),
        ),
        const SizedBox(height: 16),
        if (rows.isEmpty)
          const Text(
            'No activity in this period.',
            style: TextStyle(color: Color(0xFF7E8B9B)),
          ),
        for (final r in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${r['label']}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF071426),
                      ),
                    ),
                    Text(
                      '${r['count']}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF071426),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: (r['count'] as num) / max,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(5),
                  backgroundColor: const Color(0xFFECE4D6),
                  color: const Color(0xFFE5A93C),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _notice(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF132238),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFCAA052).withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white70, fontSize: 12),
      ),
    );
  }

  Widget _valueRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF556578),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF071426),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefinitionsPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Material(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: const Text(
              'How these numbers are calculated',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            children: [
              for (final text in (_data?['definitions'] as List? ?? []))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    '• $text',
                    style: const TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _percent(dynamic value) =>
      value == null ? 'Not enough data' : '$value%';

  String _money(dynamic paise) {
    final amount = paise is num ? paise : num.tryParse('$paise');
    if (amount == null) return '₹0';
    return NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    ).format(amount / 100);
  }

  String _date(dynamic value) {
    final date = DateTime.tryParse('$value');
    return date == null
        ? 'No record'
        : DateFormat(
          'd MMM y',
        ).format(date.toUtc().add(const Duration(hours: 5, minutes: 30)));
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
                isSelected: false,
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
                isSelected: !_customers,
                onTap: () {
                  if (_customers) {
                    setState(() => _customers = false);
                  }
                },
              ),
              _buildDarkNavItem(
                icon: Icons.groups_rounded,
                label: 'Customers',
                isSelected: _customers,
                onTap: () {
                  if (!_customers) {
                    setState(() => _customers = true);
                  }
                },
              ),
              _buildDarkNavItem(
                icon: Icons.storefront_rounded,
                label: 'My shop',
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    slideUpRoute(BarberProfileScreen(barberId: _shopId)),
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
    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: const Color(0xFFE5A93C).withValues(alpha: 0.1),
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color:
                  isSelected
                      ? const Color(0xFFE5A93C)
                      : const Color(0xFF8A99AD),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              textScaler: TextScaler.noScaling,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color:
                    isSelected
                        ? const Color(0xFFE5A93C)
                        : const Color(0xFF8A99AD),
              ),
            ),
            if (isSelected) ...[
              const SizedBox(height: 2),
              Container(
                width: 14,
                height: 2,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5A93C),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
