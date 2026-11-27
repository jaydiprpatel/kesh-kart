import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/customer/booking_receipt_page.dart';
import 'package:kesh_kart/services/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectSlotScreen extends StatefulWidget {
  final Map<String, dynamic> barber;
  final List<Map<String, dynamic>> selectedServices;

  const SelectSlotScreen({
    super.key,
    required this.barber,
    required this.selectedServices,
  });

  @override
  State<SelectSlotScreen> createState() => _SelectSlotScreenState();
}

class _SelectSlotScreenState extends State<SelectSlotScreen> {
  static const Color _primary = Color(0xFF091426);

  DateTime _selectedDate = DateTime.now();
  String? _selectedSlot;
  List<Map<String, dynamic>> _seats = const [];
  String? _selectedSeatId;
  bool _seatsLoading = true;
  String? _seatsError;
  bool _availabilityLoading = true;
  bool _dateIsBookable = true;
  String _availabilityReason = '';
  String? _availabilityWarning;
  Map<String, dynamic> _weeklySchedule = const {};
  int _slotBufferMinutes = 0;
  String _reminderChannel = 'calendar';
  bool _isBooking = false;
  Map<String, dynamic>? _festivalMode;

  bool _isDateInFestivalMode(DateTime date) {
    if (_festivalMode == null || _festivalMode!['enabled'] != true) return false;
    final startRaw = _festivalMode!['startDate'];
    final endRaw = _festivalMode!['endDate'];
    if (startRaw == null || endRaw == null) return false;
    final s = DateTime.tryParse(startRaw.toString());
    final e = DateTime.tryParse(endRaw.toString());
    if (s == null || e == null) return false;
    final dOnly = DateTime(date.year, date.month, date.day);
    final sOnly = DateTime(s.year, s.month, s.day);
    final eOnly = DateTime(e.year, e.month, e.day);
    return !dOnly.isBefore(sOnly) && !dOnly.isAfter(eOnly);
  }

  String get _shopId => _text(
    widget.barber['id'],
    fallback: _text(
      widget.barber['_id'],
      fallback: _text(widget.barber['uid']),
    ),
  );

  @override
  void initState() {
    super.initState();
    if (widget.barber['festivalMode'] is Map) {
      _festivalMode = Map<String, dynamic>.from(widget.barber['festivalMode'] as Map);
    }
    _loadSeats();
    _loadAvailability();
  }

  Future<void> _loadAvailability() async {
    final shopId = _shopId;
    if (shopId.isEmpty) return;
    if (mounted) {
      setState(() => _availabilityLoading = true);
    }
    final result = await BedrockClient.instance.typed.getPublicAvailability(
      shopId,
      date: DateFormat('yyyy-MM-dd').format(_selectedDate),
    );
    if (_festivalMode == null) {
      final shopDoc = await BedrockClient.instance.typed.getDocument('users', shopId);
      if (shopDoc != null) {
        final sData = shopDoc.data;
        if (sData['festivalMode'] is Map) {
          _festivalMode =
              Map<String, dynamic>.from(sData['festivalMode'] as Map);
        }
      }
    }
    if (!mounted) return;
    setState(() {
      final availabilityFailed = result == null || !result.isValid;
      _availabilityLoading = false;
      // Existing shops without a saved availability policy keep using their
      // published opening hours. A failed lookup must not be presented as a
      // real closure; the server remains authoritative when booking is sent.
      _dateIsBookable = availabilityFailed || result.isBookable;
      _availabilityReason = availabilityFailed ? '' : result.reason;
      _availabilityWarning =
          availabilityFailed
              ? 'We could not confirm this shop’s schedule right now. Choose a time and we will verify it before booking.'
              : null;
      _weeklySchedule =
          availabilityFailed ? const {} : result.weeklySchedule;
      _slotBufferMinutes =
          availabilityFailed ? 0 : result.slotBufferMinutes;
      if (!_dateIsBookable) _selectedSlot = null;
    });
  }

  Future<void> _loadSeats() async {
    final shopId = _shopId;
    if (shopId.isEmpty) {
      setState(() {
        _seatsLoading = false;
        _seatsError = 'This shop is unavailable.';
      });
      return;
    }
    final typedSeats = await BedrockClient.instance.typed.getBookableSeats(shopId);
    if (!mounted) return;
    final seats = typedSeats.map((seat) => seat.toMap()).toList();
    setState(() {
      _seats = seats;
      _seatsLoading = false;
      _seatsError = null;
      if (seats.length == 1) _selectedSeatId = _text(seats.first['id']);
    });
  }

  bool get _shopIsOpen =>
      widget.barber.containsKey('isOpen')
          ? widget.barber['isOpen'] == true
          : widget.barber['isActive'] == true;

  int get _totalDurationMinutes => widget.selectedServices.fold(
    0,
    (total, service) => total + _serviceDuration(service),
  );

  double get _totalPrice => widget.selectedServices.fold(
    0,
    (total, service) => total + _servicePrice(service['price']),
  );

  bool get _canConfirmBooking =>
      _selectedSeatId != null &&
      _selectedSlot != null &&
      !_isBooking &&
      !_availabilityLoading &&
      _dateIsBookable &&
      _shopIsOpen;

  String get _bookingPrompt {
    if (!_shopIsOpen) return 'This shop is closed for bookings.';
    if (_availabilityLoading) return 'Checking shop availability…';
    if (!_dateIsBookable) {
      return _availabilityReason.isEmpty
          ? 'This shop is unavailable on the selected date.'
          : _availabilityReason;
    }
    if (_seatsLoading) return 'Loading bookable seats…';
    if (_selectedSeatId == null) return 'Select a seat to continue.';
    if (_selectedSlot == null) return 'Select a time to continue.';
    return 'Your seat and time are ready to confirm.';
  }

  List<String> _getAvailableSlots() {
    if (_availabilityLoading || !_dateIsBookable) return const [];
    final opening = widget.barber['openingTime']?.toString() ?? '09:00 AM';
    final closing = widget.barber['closingTime']?.toString() ?? '08:00 PM';
    final rawInterval = widget.barber['slotIntervalMinutes'];
    final slotInterval =
        rawInterval is num
            ? rawInterval.toInt().clamp(5, 60).toInt()
            : int.tryParse('$rawInterval')?.clamp(5, 60).toInt() ?? 15;
    final durationMinutes =
        (_totalDurationMinutes + _slotBufferMinutes).clamp(5, 420).toInt();
    const weekdayKeys = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];
    final rule = _weeklySchedule[weekdayKeys[_selectedDate.weekday - 1]];
    final scheduleRule =
        rule is Map
            ? Map<String, dynamic>.from(rule)
            : const <String, dynamic>{};
    if (_weeklySchedule.isNotEmpty && scheduleRule['enabled'] != true) {
      return const [];
    }
    final openMinutes = _minutesFromTime(
      scheduleRule['start']?.toString() ?? opening,
      fallback: 9 * 60,
    );
    final closeMinutes = _minutesFromTime(
      scheduleRule['end']?.toString() ?? closing,
      fallback: 20 * 60,
    );

    final List<String> slots = [];
    final isToday = _sameDay(_selectedDate, DateTime.now());
    final now = DateTime.now();

    final closesAt = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      0,
      closeMinutes,
    );
    for (
      int minuteOfDay = openMinutes;
      minuteOfDay < closeMinutes;
      minuteOfDay += slotInterval
    ) {
      final slotDt = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        0,
        minuteOfDay,
      );
      if (isToday && slotDt.isBefore(now.add(const Duration(minutes: 10)))) {
        continue;
      }
      if (slotDt.add(Duration(minutes: durationMinutes)).isAfter(closesAt)) {
        continue;
      }
      slots.add(DateFormat('hh:mm a').format(slotDt));
    }

    return slots;
  }

  int _minutesFromTime(String value, {required int fallback}) {
    try {
      final clean = value.trim().toUpperCase();
      final isPm = clean.contains('PM');
      final isAm = clean.contains('AM');
      final parts = clean
          .replaceAll('AM', '')
          .replaceAll('PM', '')
          .trim()
          .split(':');
      var hour = int.parse(parts[0]);
      final minute = parts.length > 1 ? int.parse(parts[1]) : 0;
      if (isPm && hour < 12) hour += 12;
      if (isAm && hour == 12) hour = 0;
      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
        return fallback;
      }
      return hour * 60 + minute;
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    final shopName = _text(
      widget.barber['shopName'],
      fallback: _text(widget.barber['name'], fallback: 'Barber Shop'),
    );
    final photo = _firstPhoto(widget.barber);
    final availableSlots = _getAvailableSlots();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        foregroundColor: _primary,
        elevation: 0,
        title: const Text(
          'Choose a time',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x1A091426),
                blurRadius: 18,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _bookingPrompt,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color:
                      _canConfirmBooking
                          ? const Color(0xFF26744C)
                          : const Color(0xFF667085),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _canConfirmBooking ? _createBooking : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFFE1E3E4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:
                      _isBooking
                          ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : Text(
                            !_shopIsOpen
                                ? 'Shop is closed'
                                : (_isDateInFestivalMode(_selectedDate) &&
                                        _festivalMode?['policy'] ==
                                            'require_approval')
                                    ? 'Request Slot (Approval Required)'
                                    : 'Confirm booking',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          _BookingProgress(
            hasServices: widget.selectedServices.isNotEmpty,
            hasSeat: _selectedSeatId != null,
            hasTime: _selectedSlot != null,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE1E3E4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child:
                      photo == null
                          ? Image.asset(
                            'assets/images/barber.png',
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          )
                          : Image.network(
                            photo,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (_, __, ___) => Image.asset(
                                  'assets/images/barber.png',
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                          ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shopName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _primary,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${widget.selectedServices.map((service) => _text(service['name'])).join(' · ')} · $_totalDurationMinutes min · ₹${_totalPrice.toStringAsFixed(_totalPrice.truncateToDouble() == _totalPrice ? 0 : 2)}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF54647A),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _text(
                          widget.barber['shopAddress'],
                          fallback: 'Choose your preferred time',
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Color(0xFF8590A6)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Choose a seat',
            style: TextStyle(
              color: _primary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your selected seat is reserved for the full service time.',
            style: TextStyle(color: Color(0xFF54647A), height: 1.35),
          ),
          const SizedBox(height: 12),
          if (_seatsLoading)
            const LinearProgressIndicator()
          else if (_seatsError != null)
            Row(
              children: [
                Expanded(
                  child: Text(
                    _seatsError!,
                    style: const TextStyle(color: Color(0xFFB42318)),
                  ),
                ),
                TextButton(onPressed: _loadSeats, child: const Text('Retry')),
              ],
            )
          else if (_seats.isEmpty)
            const Text(
              'This shop has not added a bookable seat yet. Please contact the barber.',
              style: TextStyle(color: Color(0xFF54647A), height: 1.35),
            )
          else
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
                  _seats.map((seat) {
                    final seatId = _text(seat['id']);
                    final selected = _selectedSeatId == seatId;
                    return ChoiceChip(
                      selected: selected,
                      showCheckmark: false,
                      avatar: Icon(
                        Icons.chair_outlined,
                        size: 18,
                        color: selected ? Colors.white : _primary,
                      ),
                      label: Text(_text(seat['name'])),
                      selectedColor: _primary,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: selected ? _primary : const Color(0xFFE1E3E4),
                      ),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : _primary,
                        fontWeight: FontWeight.w800,
                      ),
                      onSelected:
                          (_) => setState(() {
                            _selectedSeatId = seatId;
                            _selectedSlot = null;
                          }),
                    );
                  }).toList(),
            ),
          const SizedBox(height: 22),
          Text(
            'Choose date',
            style: TextStyle(
              color: _primary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 76,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 7,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final date = DateTime.now().add(Duration(days: index));
                final selected = _sameDay(date, _selectedDate);
                return ChoiceChip(
                  selected: selected,
                  showCheckmark: false,
                  selectedColor: _primary,
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected ? _primary : const Color(0xFFE1E3E4),
                  ),
                  label: SizedBox(
                    width: 68,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('EEE').format(date),
                          style: TextStyle(
                            color:
                                selected
                                    ? Colors.white
                                    : const Color(0xFF8590A6),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateFormat('d MMM').format(date),
                          style: TextStyle(
                            color: selected ? Colors.white : _primary,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onSelected: (_) {
                    setState(() {
                      _selectedDate = date;
                      _selectedSlot = null;
                    });
                    _loadAvailability();
                  },
                );
              },
            ),
          ),
          if (_isDateInFestivalMode(_selectedDate)) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFDE68A)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.celebration_rounded,
                    color: Color(0xFFD97706),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _festivalMode?['policy'] == 'regular_clients_only'
                          ? 'Festival Rush: Slots on this date are reserved for regular clients only.'
                          : 'Festival Rush: Appointments on this date require barber confirmation.',
                      style: const TextStyle(
                        color: Color(0xFF92400E),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 22),
          Text(
            'Available slots · $_totalDurationMinutes min',
            style: TextStyle(
              color: _primary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          if (_availabilityLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(),
              ),
            )
          else ...[
            if (_availabilityWarning != null)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3D9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFF8A5A00),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _availabilityWarning!,
                        style: const TextStyle(
                          color: Color(0xFF735000),
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            if (availableSlots.isEmpty)
              Text(
                _dateIsBookable
                    ? 'No time today fits this service length. Choose another date or ask the shop to update its hours.'
                    : (_availabilityReason.isEmpty
                        ? 'This shop is unavailable on the selected date.'
                        : _availabilityReason),
                style: const TextStyle(color: Color(0xFF54647A), height: 1.35),
              )
            else
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children:
                    availableSlots.map((slot) {
                      final selected = _selectedSlot == slot;
                      return ChoiceChip(
                        selected: selected,
                        showCheckmark: false,
                        label: Text(slot),
                        selectedColor: _primary,
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: selected ? _primary : const Color(0xFFE1E3E4),
                        ),
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : _primary,
                          fontWeight: FontWeight.w800,
                        ),
                        onSelected: (_) => setState(() => _selectedSlot = slot),
                      );
                    }).toList(),
              ),
          ],
          const SizedBox(height: 22),
          const Text(
            'Reminder preference',
            style: TextStyle(
              color: _primary,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: _reminderChannel,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE1E3E4)),
              ),
            ),
            items: const [
              DropdownMenuItem(
                value: 'push',
                child: Text('Browser push alerts'),
              ),
              DropdownMenuItem(
                value: 'calendar',
                child: Text('Calendar reminder'),
              ),
              DropdownMenuItem(value: 'email', child: Text('Email reminder')),
              DropdownMenuItem(
                value: 'whatsapp',
                child: Text('WhatsApp reminder'),
              ),
              DropdownMenuItem(value: 'sms', child: Text('SMS reminder')),
              DropdownMenuItem(
                value: 'none',
                child: Text('No direct reminder'),
              ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _reminderChannel = value);
            },
          ),
          const SizedBox(height: 8),
          Text(
            _reminderChannel == 'whatsapp'
                ? '💬 You will receive your booking confirmation, Google Maps directions, and reminders directly on WhatsApp.'
                : 'Browser alerts keep you updated about this appointment, even when KeshKart is closed. Calendar reminders are available; WhatsApp and SMS are sent only after you opt in and KeshKart enables an approved provider.',
            style: TextStyle(
              color: _reminderChannel == 'whatsapp'
                  ? const Color(0xFF075E54)
                  : const Color(0xFF54647A),
              fontSize: 12,
              fontWeight: _reminderChannel == 'whatsapp'
                  ? FontWeight.w600
                  : FontWeight.normal,
              height: 1.35,
            ),
          ),

          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1EA),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFFC4AD)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.payments_outlined, color: Color(0xFFE85D39)),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pay at the shop',
                        style: TextStyle(
                          color: _primary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Pay your barber directly when you visit. KeshKart does not collect payment for this appointment.',
                        style: TextStyle(
                          color: Color(0xFF54647A),
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'By confirming, you agree to the ',
                style: TextStyle(color: Color(0xFF54647A), fontSize: 12),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed('/terms'),
                style: TextButton.styleFrom(
                  minimumSize: const Size(44, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
                child: const Text('Terms', style: TextStyle(fontSize: 12)),
              ),
              const Text(
                ' and ',
                style: TextStyle(color: Color(0xFF54647A), fontSize: 12),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed('/privacy'),
                style: TextButton.styleFrom(
                  minimumSize: const Size(44, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
                child: const Text(
                  'Privacy Policy',
                  style: TextStyle(fontSize: 12),
                ),
              ),
              const Text(
                '.',
                style: TextStyle(color: Color(0xFF54647A), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _createBooking() async {
    final slot = _selectedSlot;
    final seatId = _selectedSeatId;
    if (slot == null || seatId == null) return;
    if (!_shopIsOpen) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'This shop is currently closed and cannot take bookings.',
          ),
        ),
      );
      return;
    }

    if (_reminderChannel == 'push') {
      final pushResult = await NotificationService.enablePushAlerts();
      if (!mounted) return;
      if (pushResult != PushAlertSetupResult.enabled) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_pushAlertMessage(pushResult))));
        return;
      }
    }

    setState(() => _isBooking = true);
    final prefs = await SharedPreferences.getInstance();
    final userId =
        prefs.getString('bedrock_user_id') ?? prefs.getString('userId');
    final customerName = prefs.getString('name') ?? 'Customer';
    final customerPhone = prefs.getString('phone') ?? '';

    if (userId == null || userId.isEmpty) {
      if (!mounted) return;
      setState(() => _isBooking = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login again to book a slot.')),
      );
      return;
    }

    final start = _slotDateTime(_selectedDate, slot);
    final end = start.add(Duration(minutes: _totalDurationMinutes));
    final shopId = _shopId;

    final liveShop = await BedrockClient.instance.typed.getDocument('users', shopId);
    final liveData = liveShop?.data ?? <String, dynamic>{};
    final liveOpen =
        liveData.containsKey('isOpen')
            ? liveData['isOpen'] == true
            : liveData['isActive'] == true;
    if (!liveOpen) {
      if (!mounted) return;
      setState(() => _isBooking = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'This shop just closed. Please choose another time later.',
          ),
        ),
      );
      return;
    }

    // Festival Rush Mode Check
    final festivalData = liveData['festivalMode'];
    final festivalMap =
        festivalData is Map ? Map<String, dynamic>.from(festivalData) : null;
    final bool festivalEnabled = festivalMap?['enabled'] == true;
    final String festivalPolicy =
        festivalMap?['policy']?.toString() ?? 'require_approval';
    final DateTime? fStart =
        festivalMap?['startDate'] != null
            ? DateTime.tryParse(festivalMap!['startDate'].toString())
            : null;
    final DateTime? fEnd =
        festivalMap?['endDate'] != null
            ? DateTime.tryParse(festivalMap!['endDate'].toString())
            : null;

    bool isWithinFestivalRange = false;
    if (festivalEnabled && fStart != null && fEnd != null) {
      final sel = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
      );
      final s = DateTime(fStart.year, fStart.month, fStart.day);
      final e = DateTime(fEnd.year, fEnd.month, fEnd.day);
      isWithinFestivalRange = !sel.isBefore(s) && !sel.isAfter(e);
    }

    if (isWithinFestivalRange) {
      if (festivalPolicy == 'regular_clients_only') {
        final pastVisits = await BedrockClient.instance.typed.queryCollection(
          'appointments',
          params: {'customerId': userId, 'shopId': shopId},
        );
        final hasCompletedPastVisit = pastVisits.any((appt) {
          final st = appt.data['status']?.toString().toLowerCase();
          return st == 'completed';
        });

        if (!hasCompletedPastVisit) {
          if (!mounted) return;
          setState(() => _isBooking = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Color(0xFFC0392B),
              content: Text(
                'Festival Rush: This shop accepts bookings only from regular clients during peak dates.',
              ),
              duration: Duration(seconds: 4),
            ),
          );
          return;
        }
      }
    }

    final initialStatus =
        (isWithinFestivalRange && festivalPolicy == 'require_approval')
            ? 'pending_approval'
            : 'booked';

    final bookingResult = await BedrockClient.instance.typed.createAppointment({
      'customerId': userId,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'shopId': shopId,
      'shopName': _text(
        widget.barber['shopName'],
        fallback: _text(widget.barber['name'], fallback: 'Barber Shop'),
      ),
      'barberId': shopId,
      'seatId': seatId,
      'services':
          widget.selectedServices
              .map((service) => {'name': _text(service['name'])})
              .toList(),
      'service': widget.selectedServices
          .map((service) => _text(service['name']))
          .join(' · '),
      'totalDurationMinutes': _totalDurationMinutes,
      'totalPrice': _totalPrice,
      'slotStart': start.millisecondsSinceEpoch,
      'slotEnd': end.millisecondsSinceEpoch,
      'shopAddress': _text(widget.barber['shopAddress']),
      'reminderChannel': _reminderChannel,
      'status': initialStatus,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
    });

    if (!mounted) return;
    setState(() => _isBooking = false);
    if (!bookingResult.success || bookingResult.document == null) {
      final error = bookingResult.error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error == null || error.isEmpty
                ? 'Could not create booking. Try again.'
                : error,
          ),
        ),
      );
      return;
    }

    final createdDoc = bookingResult.document!;
    final booking = Map<String, dynamic>.from(createdDoc.data);
    booking['id'] = createdDoc.id.isNotEmpty ? createdDoc.id : booking['id'];
    booking['status'] = initialStatus;
    if (initialStatus == 'pending_approval') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFFD97706),
          content: Text(
            'Booking requested! The barber will review your slot and confirm shortly.',
          ),
          duration: Duration(seconds: 4),
        ),
      );
    }
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => BookingReceiptPage(appointment: booking),
      ),
    );
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  String _pushAlertMessage(PushAlertSetupResult result) {
    switch (result) {
      case PushAlertSetupResult.vapidKeyMissing:
        return 'Browser alerts are not configured yet. Choose calendar reminders for now.';
      case PushAlertSetupResult.permissionDenied:
        return 'Browser alerts are blocked. Allow notifications in your browser settings, or choose calendar reminders.';
      case PushAlertSetupResult.tokenUnavailable:
      case PushAlertSetupResult.failed:
        return 'We could not enable browser alerts. Please retry or choose calendar reminders.';
      case PushAlertSetupResult.enabled:
        return '';
    }
  }

  DateTime _slotDateTime(DateTime date, String slot) {
    final parsed = DateFormat('hh:mm a').parse(slot);
    return DateTime(
      date.year,
      date.month,
      date.day,
      parsed.hour,
      parsed.minute,
    );
  }

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static String _text(dynamic value, {String fallback = ''}) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  static int _serviceDuration(Map<String, dynamic> service) {
    final value = service['durationMinutes'] ?? service['duration'];
    final duration = value is num ? value.toInt() : int.tryParse('$value');
    return (duration == null || duration < 5)
        ? 30
        : duration.clamp(5, 360).toInt();
  }

  static double _servicePrice(dynamic value) =>
      value is num ? value.toDouble() : double.tryParse('$value') ?? 0;

  static String? _firstPhoto(Map<String, dynamic> barber) {
    final photos = barber['shopPhotos'];
    final candidates = <dynamic>[
      if (photos is List) ...photos,
      barber['verifiedShopPhotoUrl'],
      barber['shopVerificationPhotoUrl'],
      barber['profileUrl'],
    ];
    for (final candidate in candidates) {
      final photo = candidate?.toString().trim() ?? '';
      if (photo.startsWith('http://') || photo.startsWith('https://')) {
        return photo;
      }
    }
    return null;
  }
}

class _BookingProgress extends StatelessWidget {
  const _BookingProgress({
    required this.hasServices,
    required this.hasSeat,
    required this.hasTime,
  });

  final bool hasServices;
  final bool hasSeat;
  final bool hasTime;

  @override
  Widget build(BuildContext context) {
    final steps = <({String label, bool complete})>[
      (label: 'Services', complete: hasServices),
      (label: 'Seat', complete: hasSeat),
      (label: 'Time', complete: hasTime),
      (label: 'Confirm', complete: hasTime),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: hasTime ? const Color(0xFFE8F7EF) : const Color(0xFFEFF3F8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (var index = 0; index < steps.length; index++) ...[
            Expanded(
              child: Column(
                children: [
                  AnimatedSwitcher(
                    duration:
                        MediaQuery.maybeOf(context)?.disableAnimations ?? false
                            ? Duration.zero
                            : const Duration(milliseconds: 180),
                    transitionBuilder:
                        (child, animation) => ScaleTransition(
                          scale: animation,
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        ),
                    child: Icon(
                      steps[index].complete
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      key: ValueKey<bool>(steps[index].complete),
                      size: 18,
                      color:
                          steps[index].complete
                              ? const Color(0xFF26744C)
                              : const Color(0xFF7A879A),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    steps[index].label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFF334155),
                      fontSize: 11,
                      fontWeight:
                          steps[index].complete
                              ? FontWeight.w800
                              : FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (index != steps.length - 1)
              Container(height: 1, width: 10, color: const Color(0xFFB7C3D0)),
          ],
        ],
      ),
    );
  }
}
