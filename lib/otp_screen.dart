// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/access/role_landing.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/choose.dart';
import 'package:kesh_kart/commons.dart';
import 'package:kesh_kart/services/notification_service.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OTPScreen extends StatefulWidget {
  final String phoneNumber;
  final String verificationId;
  final int? initialRemainingRequests;
  final int? resendCooldownSeconds;
  final int? maxOtpRequests;

  const OTPScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
    this.initialRemainingRequests,
    this.resendCooldownSeconds,
    this.maxOtpRequests,
  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> with CodeAutoFill {
  final TextEditingController _otpController = TextEditingController();
  String otpCode = '';
  int _secondsRemaining = 25;
  int _resendCooldownSeconds = 25;
  int _remainingRequests = 2;
  int _maxOtpRequests = 3;
  int? _retryAfterSeconds;
  Timer? _timer;
  double _otpShakeOffset = 0.0;
  bool _isVerifying = false;
  bool _hasSubmittedOtp = false;

  @override
  void initState() {
    super.initState();
    _resendCooldownSeconds = widget.resendCooldownSeconds ?? 25;
    _secondsRemaining = _resendCooldownSeconds;
    _remainingRequests = widget.initialRemainingRequests ?? 2;
    _maxOtpRequests = widget.maxOtpRequests ?? 3;

    _startResendTimer();
    _startOtpListener();
  }

  void _startResendTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _startOtpListener() async {
    try {
      await SmsAutoFill().listenForCode();
    } catch (e) {
      debugPrint('SMS autofill listener failed: $e');
    }
  }

  @override
  void codeUpdated() {
    final smsCode = code;
    if (smsCode == null || smsCode.isEmpty) return;

    final digits = smsCode.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 6) return;

    final normalized = digits.substring(0, 6);
    _otpController.text = normalized;
    _onOtpChanged(normalized);
  }

  void _onOtpChanged(String value) {
    otpCode = value.trim();
    if (mounted) {
      setState(() {});
    }
    if (otpCode.length == 6) {
      _verifyOtp();
    }
  }

  Future<void> _verifyOtp({bool showLengthError = false}) async {
    if (_isVerifying || _hasSubmittedOtp) return;

    if (otpCode.length != 6) {
      if (showLengthError && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a valid 6-digit OTP')),
        );
      }
      return;
    }

    setState(() => _isVerifying = true);

    try {
      final bedrockResponse = await BedrockClient().verifyOtp(
        widget.phoneNumber,
        otpCode,
      );
      if (bedrockResponse == null) {
        throw Exception('OTP verification failed');
      }

      _hasSubmittedOtp = true;
      final bool isNewUser = bedrockResponse['is_new_user'] ?? false;
      final String bedrockUserId = bedrockResponse['user_id'] ?? '';

      if (!mounted) return;

      if (isNewUser) {
        _goToRegistration(bedrockUserId);
        return;
      }

      final users = await BedrockClient().queryCollection(
        'users',
        params: {'uid': bedrockUserId},
      );

      if (!mounted) return;

      if (users.isEmpty) {
        _goToRegistration(bedrockUserId);
        return;
      }

      final userDataWrapper = users.first;
      final userData = userDataWrapper['data'] ?? {};
      final userType = userData['userType'] ?? '';
      final profileCompleted = userData['profileCompleted'] == true;

      if (!profileCompleted) {
        _goToRegistration(bedrockUserId);
        return;
      }

      await _storeProfile(bedrockUserId, userType, userData);
      if (userType == 'barber' && !kIsWeb) {
        await NotificationService.requestPermissionAndSyncToken();
      }

      if (!mounted) return;

      if (userType == 'barber') {
        Navigator.pushReplacement(context, slideUpRoute(RoleLanding.barber()));
      } else if (userType == 'customer') {
        // Android is intentionally barber-only. Customer accounts are handed
        // off to keshkart.com rather than loading customer functionality.
        Navigator.pushReplacement(
          context,
          slideUpRoute(RoleLanding.customer()),
        );
      } else {
        _goToRegistration(bedrockUserId);
      }
    } catch (e) {
      _hasSubmittedOtp = false;
      if (!mounted) return;
      setState(() => _isVerifying = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('OTP verification failed: $e')));
      await _wrongOtpFeedback();
    }
  }

  Future<void> _wrongOtpFeedback() async {
    await HapticFeedback.mediumImpact();
    for (final offset in const [10.0, -10.0, 7.0, -7.0, 0.0]) {
      if (!mounted) return;
      setState(() => _otpShakeOffset = offset);
      await Future.delayed(const Duration(milliseconds: 45));
    }
  }

  Future<void> _storeProfile(
    String userId,
    String userType,
    Map<String, dynamic> userData,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', userId);
    await prefs.setString('role', userType);
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('name', userData['name'] ?? '');
    await prefs.setString('barberName', userData['name'] ?? '');
    await prefs.setString('phone', userData['phone'] ?? '');
    await prefs.setString('email', userData['email'] ?? '');
    await prefs.setString('shopName', userData['shopName'] ?? '');

    if (userData['location'] != null) {
      final location = userData['location'];
      await prefs.setDouble('lat', location['lat'] ?? 0.0);
      await prefs.setDouble('lng', location['lng'] ?? 0.0);
      final city = location['city']?.toString().trim() ?? '';
      final pincode = location['pincode']?.toString().trim() ?? '';
      final label = [
        city,
        pincode,
      ].where((part) => part.isNotEmpty).join(' - ');
      if (label.isNotEmpty) {
        await prefs.setString('locationLabel', label);
      } else if ((location['label']?.toString().trim() ?? '').isNotEmpty) {
        await prefs.setString('locationLabel', location['label'].toString());
      }
    }

    await prefs.setBool('isActive', userData['isActive'] ?? false);
    await prefs.setStringList(
      'shopPhotos',
      List<String>.from(userData['shopPhotos'] ?? []),
    );
  }

  void _goToRegistration(String userId) {
    Navigator.pushReplacement(
      context,
      slideUpRoute(Choose(phoneNumber: widget.phoneNumber, userId: userId)),
    );
  }

  Future<void> _resendOtp() async {
    if (_secondsRemaining > 0 || _isVerifying) return;
    if (_remainingRequests <= 0) {
      _showLimitMessage();
      return;
    }

    if (_remainingRequests == 1) {
      final shouldContinue = await _confirmLastOtpRequest();
      if (shouldContinue != true) return;
    }

    final response = await BedrockClient().requestOtp(widget.phoneNumber);
    if (!mounted) return;

    if (response == null || response['success'] != true) {
      _applyOtpRequestState(response);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_otpRequestError(response))));
      return;
    }

    _otpController.clear();
    _applyOtpRequestState(response);
    setState(() {
      otpCode = '';
      _hasSubmittedOtp = false;
      _isVerifying = false;
      _secondsRemaining = _resendCooldownSeconds;
    });
    _startResendTimer();
    _startOtpListener();
  }

  void _applyOtpRequestState(Map<String, dynamic>? response) {
    if (response == null) return;
    final remaining = response['remaining_requests'];
    final cooldown = response['cooldown_seconds'];
    final maxRequests = response['max_requests'];
    final retryAfter = response['retry_after_seconds'];

    if (remaining is int) _remainingRequests = remaining;
    if (cooldown is int) _resendCooldownSeconds = cooldown;
    if (maxRequests is int) _maxOtpRequests = maxRequests;
    if (retryAfter is int) _retryAfterSeconds = retryAfter;
  }

  String _otpRequestError(Map<String, dynamic>? response) {
    if (response == null) return 'Failed to resend OTP';
    final error = response['error']?.toString();
    if (error != null && error.isNotEmpty) return error;
    return 'Failed to resend OTP';
  }

  Future<bool?> _confirmLastOtpRequest() {
    return showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: Colors.white,
            title: const Text(
              'Last OTP request',
              style: TextStyle(color: Color(0xFF091426)),
            ),
            content: const Text(
              'This is your last OTP request. If you do not verify with this OTP, you will need to wait 4 hours before requesting another code.',
              style: TextStyle(color: Color(0xFF45474C)),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Send last OTP'),
              ),
            ],
          ),
    );
  }

  void _showLimitMessage() {
    final hours =
        _retryAfterSeconds == null
            ? '4 hours'
            : '${((_retryAfterSeconds! / 3600).ceil()).clamp(1, 4)} hours';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP request limit reached. Try again in $hours.'),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    cancel();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final totalHeight = constraints.maxHeight;
          final isSmallScreen = totalHeight < 620;

          return KeshKartDesktopFrame(
            maxWidth: 500,
            child: Stack(
              children: [
                // 1. Luxury Dark Barbershop Ambient Background
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/login_bg.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFF0D1017),
                    ),
                  ),
                ),

                // 2. Dark Vignette & Atmospheric Gradient Overlays
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.30, 0.70, 1.0],
                        colors: [
                          Color(0xF50A0D13),
                          Color(0xCC0D1017),
                          Color(0xEB0A0D13),
                          Color(0xFC07090E),
                        ],
                      ),
                    ),
                  ),
                ),

                // 3. Bottom Layered Golden Wave Ribbon & Watermark
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: isSmallScreen ? 100 : 130,
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _LuxuryBottomWavePainter(),
                    ),
                  ),
                ),

                // 4. Main Foreground Content (Fits all in ONE single page)
                SafeArea(
                  child: LayoutBuilder(
                    builder: (context, innerConstraints) {
                      return SingleChildScrollView(
                        physics: isSmallScreen
                            ? const BouncingScrollPhysics()
                            : const NeverScrollableScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: innerConstraints.maxHeight,
                            maxHeight: isSmallScreen ? double.infinity : innerConstraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(height: isSmallScreen ? 6 : 12),

                                  // Top Bar / Brand Header (Crossed scissors & comb + KESH KART)
                                  _buildBrandHeader(isSmallScreen),

                                  const Spacer(flex: 1),

                                  // Title: Verify OTP
                                  Text(
                                    'Verify OTP',
                                    style: TextStyle(
                                      fontFamily: 'Popins',
                                      fontSize: isSmallScreen ? 26 : 30,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -0.5,
                                      color: const Color(0xFFF6ECE0),
                                    ),
                                  ),
                                  const SizedBox(height: 4),

                                  // Subtitle
                                  const Text(
                                    "We've sent a 6-digit code to",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Popins',
                                      color: Color(0xFFADB3C0),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    widget.phoneNumber,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontFamily: 'Popins',
                                      color: Color(0xFFE5A93C),
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    ),
                                  ),

                                  const Spacer(flex: 1),

                                  // Center 3D Padlock & Keypad Graphic
                                  _LuxuryPadlockGraphic(isSmall: isSmallScreen),

                                  const Spacer(flex: 1),

                                  // OTP 6-Digit Pin Input & Timer
                                  buildOtpLoginUI(isSmallScreen),

                                  const Spacer(flex: 1),

                                  // Glowing Circular Verify / Next Button
                                  _buildVerifyButton(isSmallScreen),

                                  SizedBox(height: isSmallScreen ? 12 : 20),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Back button if navigation allows
                if (Navigator.canPop(context))
                  Positioned(
                    top: MediaQuery.of(context).padding.top + 4,
                    left: 8,
                    child: IconButton(
                      icon: const Icon(
                        CupertinoIcons.back,
                        color: Color(0xFFE5A93C),
                        size: 24,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBrandHeader(bool isSmall) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Crossed Scissors & Comb Golden Icon
        SizedBox(
          width: isSmall ? 38 : 44,
          height: isSmall ? 28 : 34,
          child: CustomPaint(
            painter: _GoldScissorsAndCombPainter(),
          ),
        ),
        const SizedBox(height: 5),
        // KESH KART Brand text
        Text(
          'KESH KART',
          style: TextStyle(
            fontFamily: 'Popins',
            fontSize: isSmall ? 17 : 19,
            fontWeight: FontWeight.w800,
            letterSpacing: 3.0,
            color: const Color(0xFFE5BC78),
          ),
        ),
        const SizedBox(height: 2),
        // Slogan
        const Text(
          'LOOK GOOD   FEEL BETTER',
          style: TextStyle(
            fontFamily: 'Popins',
            fontSize: 7.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.6,
            color: Color(0xFFC79E59),
          ),
        ),
        const SizedBox(height: 5),
        // Gold Divider Bar
        Container(
          width: 40,
          height: 1.8,
          decoration: BoxDecoration(
            color: const Color(0xFFC79E59),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildVerifyButton(bool isSmall) {
    final size = isSmall ? 52.0 : 58.0;
    return GestureDetector(
      onTap: _isVerifying ? null : () => _verifyOtp(showLengthError: true),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF0F131D),
          border: Border.all(
            color: const Color(0xFFE5A93C),
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE5A93C).withValues(alpha: 0.45),
              blurRadius: 16,
              spreadRadius: 1.5,
              offset: const Offset(0, 0),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: _isVerifying
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFFE5A93C),
                    ),
                  ),
                )
              : Icon(
                  CupertinoIcons.arrow_right,
                  color: Colors.white,
                  size: isSmall ? 22 : 24,
                ),
        ),
      ),
    );
  }

  Widget buildOtpLoginUI([bool isSmall = false]) {
    final fieldHeight = isSmall ? 46.0 : 50.0;
    final fieldWidth = isSmall ? 38.0 : 42.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 45),
          transform: Matrix4.translationValues(_otpShakeOffset, 0, 0),
          child: PinCodeTextField(
            appContext: context,
            controller: _otpController,
            autoDisposeControllers: false,
            length: 6,
            keyboardType: TextInputType.number,
            autoFocus: true,
            autoDismissKeyboard: true,
            enablePinAutofill: true,
            animationType: AnimationType.fade,
            textStyle: TextStyle(
              color: const Color(0xFFF7EEDF),
              fontSize: isSmall ? 19 : 21,
              fontWeight: FontWeight.bold,
              fontFamily: 'Popins',
            ),
            cursorColor: const Color(0xFFE5A93C),
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(12),
              fieldHeight: fieldHeight,
              fieldWidth: fieldWidth,
              fieldOuterPadding: const EdgeInsets.symmetric(horizontal: 2),
              borderWidth: 1.5,
              activeColor: const Color(0xFFE5A93C),
              selectedColor: const Color(0xFFE5A93C),
              inactiveColor: const Color(0xFF2B3242),
              activeFillColor: const Color(0x66181E2B),
              selectedFillColor: const Color(0x991C2433),
              inactiveFillColor: const Color(0x40131722),
            ),
            backgroundColor: Colors.transparent,
            enableActiveFill: true,
            onChanged: _onOtpChanged,
            onCompleted: (value) {
              otpCode = value.trim();
              _verifyOtp();
            },
          ),
        ),
        if (_isVerifying) ...[
          const SizedBox(height: 6),
          const Text(
            'Verifying OTP...',
            style: TextStyle(
              color: Color(0xFFE5A93C),
              fontSize: 12,
              fontFamily: 'Popins',
            ),
          ),
        ],
        SizedBox(height: isSmall ? 8 : 12),
        // Timer row: Resend OTP in 23 s
        _secondsRemaining > 0
            ? RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontFamily: 'Popins',
                    color: Color(0xFFB0B6C3),
                    fontSize: 13,
                  ),
                  children: [
                    const TextSpan(text: 'Resend OTP in '),
                    TextSpan(
                      text: '$_secondsRemaining s',
                      style: const TextStyle(
                        color: Color(0xFFE5A93C),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              )
            : _remainingRequests <= 0
                ? const Text(
                    'OTP request limit reached. Try again after 4 hours.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFE55D5D),
                      fontFamily: 'Popins',
                      fontSize: 12,
                    ),
                  )
                : TextButton(
                    onPressed: _resendOtp,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFE5A93C),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Resend OTP',
                      style: TextStyle(
                        fontFamily: 'Popins',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFE5A93C),
                      ),
                    ),
                  ),
        const SizedBox(height: 4),
        // Remaining requests count
        Text(
          _remainingRequests == 1
              ? 'Last OTP request remaining'
              : '$_remainingRequests of $_maxOtpRequests OTP requests remaining',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Popins',
            color: _remainingRequests <= 1
                ? const Color(0xFFE5A93C)
                : const Color(0xFF7E8696),
            fontSize: 11.5,
          ),
        ),
      ],
    );
  }
}

/// 3D-styled Padlock & Keypad plate with radiating sparks & stars
class _LuxuryPadlockGraphic extends StatelessWidget {
  final bool isSmall;
  const _LuxuryPadlockGraphic({this.isSmall = false});

  @override
  Widget build(BuildContext context) {
    final scale = isSmall ? 0.82 : 0.95;

    return Transform.scale(
      scale: scale,
      child: SizedBox(
        width: 150,
        height: 116,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Soft golden ambient glow behind the lock
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE5A93C).withValues(alpha: 0.25),
                    blurRadius: 30,
                    spreadRadius: 6,
                  ),
                ],
              ),
            ),

            // Radiating spark rays on top right
            Positioned(
              top: 14,
              right: 14,
              child: SizedBox(
                width: 26,
                height: 26,
                child: CustomPaint(
                  painter: _SparkRaysPainter(),
                ),
              ),
            ),

            // Metallic Padlock & Keypad plate
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Padlock
                SizedBox(
                  width: 66,
                  height: 58,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      // Metallic Gold Shackle (U-shape with hollow inside)
                      Positioned(
                        top: 0,
                        child: Container(
                          width: 36,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(18),
                              topRight: Radius.circular(18),
                            ),
                            border: Border.all(
                              color: const Color(0xFFE5BA76),
                              width: 5,
                            ),
                          ),
                        ),
                      ),

                      // Dark Glossy Lock Body with Beveled Edge
                      Positioned(
                        bottom: 0,
                        child: Container(
                          width: 66,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFF2E3442),
                                Color(0xFF141720),
                              ],
                            ),
                            border: Border.all(
                              color: const Color(0xFF4C5568),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.6),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Center(
                            // Golden Keyhole
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFE5A93C),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Transform.translate(
                                  offset: const Offset(0, -1.5),
                                  child: Container(
                                    width: 4,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE5A93C),
                                      borderRadius: BorderRadius.circular(1.5),
                                    ),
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

                const SizedBox(height: 6),

                // Keypad plate with brushed gold rim and 5 gold asterisks
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF131722),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFFC79E59),
                      width: 1.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFC79E59).withValues(alpha: 0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.7),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      5,
                      (i) => const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 2.5),
                        child: Text(
                          '★',
                          style: TextStyle(
                            color: Color(0xFFE5A93C),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Radiating light spark rays painter
class _SparkRaysPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE5BA76)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(const Offset(3, 22), const Offset(14, 15), paint);
    canvas.drawLine(const Offset(8, 10), const Offset(22, 8), paint);
    canvas.drawLine(const Offset(5, 3), const Offset(15, 0), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Golden Crossed Scissors and Comb Logo
class _GoldScissorsAndCombPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final goldPaint = Paint()
      ..color = const Color(0xFFE5BA76)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    final fillGold = Paint()
      ..color = const Color(0xFFE5BA76)
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Comb (vertical spine with horizontal teeth on right)
    final spineX = w * 0.76;
    canvas.drawLine(
      Offset(spineX, h * 0.08),
      Offset(spineX, h * 0.92),
      goldPaint..strokeWidth = 2.4,
    );

    for (var i = 0; i < 6; i++) {
      final y = h * 0.18 + i * (h * 0.12);
      canvas.drawLine(
        Offset(spineX, y),
        Offset(spineX + w * 0.18, y),
        goldPaint..strokeWidth = 1.5,
      );
    }

    // Scissors (crossing blades and rings at bottom)
    final ringRadius = 4.2;
    canvas.drawCircle(Offset(w * 0.24, h * 0.78), ringRadius, goldPaint..strokeWidth = 1.8);
    canvas.drawCircle(Offset(w * 0.48, h * 0.78), ringRadius, goldPaint..strokeWidth = 1.8);

    // Blade 1: from left ring crossing to top right
    canvas.drawLine(
      Offset(w * 0.28, h * 0.72),
      Offset(w * 0.54, h * 0.12),
      goldPaint..strokeWidth = 1.8,
    );
    // Blade 2: from right ring crossing to top left
    canvas.drawLine(
      Offset(w * 0.44, h * 0.72),
      Offset(w * 0.18, h * 0.12),
      goldPaint..strokeWidth = 1.8,
    );

    // Center screw/pivot
    canvas.drawCircle(Offset(w * 0.36, h * 0.46), 1.8, fillGold);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Luxury flowing curved golden ribbons at bottom with faint shears watermark
class _LuxuryBottomWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Base dark wave curve
    final darkWave = Path()
      ..moveTo(0, h * 0.50)
      ..quadraticBezierTo(w * 0.35, h * 0.82, w, h * 0.35)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final darkPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xDD121620),
          Color(0xFF090B10),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(darkWave, darkPaint);

    // 2. Gold Ribbon Wave 1 (Upper stroke)
    final goldRibbon1 = Path()
      ..moveTo(0, h * 0.54)
      ..quadraticBezierTo(w * 0.36, h * 0.86, w, h * 0.40);

    final goldStrokePaint1 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFB37B29),
          Color(0xFFF7DE9B),
          Color(0xFFD49F44),
          Color(0xFF94621A),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(goldRibbon1, goldStrokePaint1);

    // 3. Lower Gold Ribbon
    final goldRibbon2 = Path()
      ..moveTo(0, h * 0.70)
      ..quadraticBezierTo(w * 0.42, h * 1.00, w, h * 0.58)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final goldFillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0x44B37B29),
          Color(0x18F7DE9B),
          Color(0x558A5817),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(goldRibbon2, goldFillPaint);

    final goldStrokePaint2 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF8A5817),
          Color(0xFFF7DE9B),
          Color(0xFFB37B29),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(
      Path()
        ..moveTo(0, h * 0.70)
        ..quadraticBezierTo(w * 0.42, h * 1.00, w, h * 0.58),
      goldStrokePaint2,
    );

    // 4. Subtle Scissors & Comb Watermark on the bottom right
    final watermarkPaint = Paint()
      ..color = const Color(0xFFF7DE9B).withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final cx = w * 0.84;
    final cy = h * 0.74;

    canvas.drawCircle(Offset(cx - 18, cy + 18), 12, watermarkPaint);
    canvas.drawCircle(Offset(cx + 8, cy + 18), 12, watermarkPaint);
    canvas.drawLine(Offset(cx - 12, cy + 10), Offset(cx + 26, cy - 32), watermarkPaint);
    canvas.drawLine(Offset(cx + 4, cy + 10), Offset(cx - 30, cy - 32), watermarkPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
