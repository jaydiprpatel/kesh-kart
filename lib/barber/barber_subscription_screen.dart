import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';

import 'razorpay_checkout.dart';
import 'subscription_offer_dialog.dart';

class BarberSubscriptionScreen extends StatefulWidget {
  const BarberSubscriptionScreen({super.key});

  @override
  State<BarberSubscriptionScreen> createState() =>
      _BarberSubscriptionScreenState();
}

class _BarberSubscriptionScreenState extends State<BarberSubscriptionScreen> {
  bool _loading = true;
  bool _startingCheckout = false;
  List<Map<String, dynamic>> _plans = [];
  Map<String, dynamic>? _subscription;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final plans = await BedrockClient.instance.getKeshKartSubscriptionPlans();
    final subscription = await BedrockClient.instance.getKeshKartSubscription();
    if (!mounted) return;
    setState(() {
      _plans = plans;
      _subscription = subscription;
      _loading = false;
    });
  }

  Future<void> _startCheckout(Map<String, dynamic> plan) async {
    if (_startingCheckout) return;
    final quote = await showDialog<Map<String, dynamic>>(
      context: context,
      builder:
          (_) => SubscriptionOfferDialog(
            plan: plan['code'].toString(),
            planName: plan['name']?.toString() ?? 'KeshKart Pro',
            regularAmountPaise: (plan['amount_paise'] as num?)?.toInt(),
          ),
    );
    if (!mounted || quote == null) return;
    setState(() => _startingCheckout = true);
    try {
      final order = await BedrockClient.instance.createKeshKartRazorpayOrder(
        plan['code']?.toString() ?? '',
        quote: quote,
      );
      if (order == null) {
        throw Exception(
          'We could not start secure checkout. Please try again.',
        );
      }

      if (order['error'] != null) throw Exception(order['error']);
      if (order['free_access'] == true && order['status'] == 'active') {
        await _load();
        if (mounted) {
          _message('Your free access is active. No payment was taken.');
        }
        return;
      }

      final subscriptionId = order['subscription_id']?.toString() ?? '';
      final orderId = order['order_id']?.toString() ?? '';
      final keyId = order['key_id']?.toString() ?? '';
      final amount = (order['amount'] as num?)?.toInt() ?? 0;
      if (subscriptionId.isEmpty ||
          orderId.isEmpty ||
          keyId.isEmpty ||
          amount < 100) {
        throw Exception('The payment order is incomplete. Please try again.');
      }

      final response = await openKeshKartRazorpayCheckout({
        'key': keyId,
        'amount': amount,
        'currency': order['currency']?.toString() ?? 'INR',
        'name': order['name']?.toString() ?? 'KeshKart',
        'description':
            order['description']?.toString() ?? 'KeshKart Pro subscription',
        'order_id': orderId,
        'prefill':
            order['prefill'] is Map
                ? Map<String, dynamic>.from(order['prefill'] as Map)
                : const <String, dynamic>{},
        'notes': {'keshkart_subscription': subscriptionId},
        'theme': {'color': '#071426'},
      });

      if (!mounted) return;
      _message('Payment submitted. Verifying activation with server...');
      await BedrockClient.instance.verifyKeshKartRazorpayPayment(
        subscriptionId: subscriptionId,
        orderId: response['razorpay_order_id'] ?? orderId,
        paymentId: response['razorpay_payment_id'] ?? '',
        signature: response['razorpay_signature'] ?? '',
      );
      await _load();
    } catch (e) {
      if (mounted) {
        _message(e.toString().replaceAll('Exception: ', ''));
      }
    } finally {
      if (mounted) setState(() => _startingCheckout = false);
    }
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C192E),
        content: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final active = _subscription?['is_access_active'] == true;
    final pendingConfirmation =
        !active &&
        (_subscription?['status']?.toString() == 'pending' ||
            _subscription?['last_payment']?.toString() ==
                'captured_awaiting_webhook');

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
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFE5A93C),
                    ),
                  )
                : RefreshIndicator(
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
                        _buildHeroBanner(active, pendingConfirmation),
                        const SizedBox(height: 20),
                        if (pendingConfirmation)
                          _buildPendingCard()
                        else ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                active ? 'CURRENT PLAN' : 'AVAILABLE TIERS',
                                style: const TextStyle(
                                  color: Color(0xFFCAA052),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              if (_subscription?['next_billing'] != null)
                                Text(
                                  'Renews ${DateTime.tryParse(_subscription!['next_billing'].toString())?.toLocal().toString().split(' ').first ?? _subscription!['next_billing']}',
                                  style: const TextStyle(
                                    color: Color(0xFF8C9BB0),
                                    fontSize: 11,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (_plans.isEmpty)
                            const Text(
                              'Plans are temporarily unavailable.',
                              style: TextStyle(color: Colors.white70),
                            )
                          else
                            ..._plans.map((plan) {
                              final planCode = plan['code']?.toString() ?? '';
                              final isPlanActive = active &&
                                  (_subscription?['plan']?.toString() == planCode);
                              return _buildPlanCard(plan, isPlanActive);
                            }),
                        ],
                        const SizedBox(height: 16),
                        _buildCheckoutDisclaimer(),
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
                  'P R O  M E M B E R S H I P',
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
            onPressed: _loading ? null : _load,
            tooltip: 'Refresh subscription',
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
              'KeshKart Pro',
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
              'Grow your salon with priority discovery',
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
              'PRO\nTIER',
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

  Widget _buildHeroBanner(bool active, bool pendingConfirmation) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: active ? const Color(0xFFCAA052) : Colors.white.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF071426),
                  border: Border.all(color: const Color(0xFFCAA052), width: 1.5),
                ),
                child: Icon(
                  active
                      ? Icons.verified_rounded
                      : pendingConfirmation
                          ? Icons.hourglass_top_rounded
                          : Icons.workspace_premium_rounded,
                  color: const Color(0xFFE5A93C),
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      active
                          ? 'Pro Subscription Active'
                          : pendingConfirmation
                              ? 'Payment Awaiting Confirmation'
                              : 'Upgrade to KeshKart Pro',
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'serif',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      active
                          ? 'Verified Partner · Unlimited Bookings'
                          : 'Unlock verified discovery & queue tools',
                      style: const TextStyle(color: Color(0xFF8C9BB0), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            active
                ? 'Your salon storefront and online booking link remain in top placement across local searches.'
                : pendingConfirmation
                    ? 'Payment was captured via Razorpay. KeshKart will confirm activation momentarily.'
                    : 'Get featured in local salon search, enable real-time queue management, and accept client appointments 24/7.',
            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(Map<String, dynamic> plan, bool isPlanActive) {
    final amountPaise = (plan['amount_paise'] as num?)?.toInt() ?? 0;
    final amount = (amountPaise / 100).toStringAsFixed(0);
    final interval = plan['interval']?.toString() ?? 'monthly';
    final benefits =
        (plan['benefits'] as List?)?.whereType<String>().toList() ??
        const <String>[];
    final planName = plan['name']?.toString() ?? 'KeshKart Pro';
    final isWhatsapp = (plan['code']?.toString() ?? '').contains('whatsapp');

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isWhatsapp ? const Color(0xFFF7FAF8) : const Color(0xFFFAF8F5),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isPlanActive
              ? const Color(0xFF2E7D32)
              : isWhatsapp
                  ? const Color(0xFF25D366)
                  : const Color(0xFFE8E0D2),
          width: (isPlanActive || isWhatsapp) ? 2 : 1,
        ),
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
            children: [
              if (isWhatsapp) ...[
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.chat_bubble_rounded,
                    color: Color(0xFF198754),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  planName,
                  style: const TextStyle(
                    color: Color(0xFF071426),
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'serif',
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isWhatsapp
                      ? const Color(0xFF198754).withValues(alpha: 0.15)
                      : const Color(0xFFCAA052).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '₹$amount / $interval',
                  style: TextStyle(
                    color: isWhatsapp ? const Color(0xFF0F5132) : const Color(0xFF8C5D00),
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          if ((plan['description']?.toString() ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              plan['description'].toString(),
              style: const TextStyle(color: Color(0xFF556578), fontSize: 13),
            ),
          ],
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFE8E0D2), height: 1),
          const SizedBox(height: 10),
          for (final benefit in benefits.take(4))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: isWhatsapp ? const Color(0xFF198754) : const Color(0xFF2E7D32),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      benefit,
                      style: const TextStyle(
                        color: Color(0xFF071426),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed:
                  isPlanActive || _startingCheckout
                      ? null
                      : () => _startCheckout(plan),
              style: ElevatedButton.styleFrom(
                backgroundColor: isPlanActive
                    ? const Color(0xFF2E7D32)
                    : isWhatsapp
                        ? const Color(0xFF0F5132)
                        : const Color(0xFF071426),
                foregroundColor: isPlanActive
                    ? Colors.white
                    : isWhatsapp
                        ? Colors.white
                        : const Color(0xFFE5A93C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: _startingCheckout
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Color(0xFFE5A93C),
                      ),
                    )
                  : Text(
                      isPlanActive
                          ? 'Currently Active'
                          : isWhatsapp
                              ? 'Activate WhatsApp Updates (₹$amount/mo)'
                              : 'Subscribe with Razorpay (₹$amount)',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFCAA052)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.hourglass_top_rounded, color: Color(0xFFE5A93C), size: 20),
              SizedBox(width: 10),
              Text(
                'Verification in progress',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'We are confirming your payment with Razorpay. Please allow a minute or tap Refresh.',
            style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5A93C),
              foregroundColor: const Color(0xFF071426),
            ),
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: const Text('Check status', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: const Text(
        'Razorpay Secure Checkout supports UPI, credit/debit cards, and netbanking. One-time payment for selected period.',
        style: TextStyle(
          color: Color(0xFF8C9BB0),
          fontSize: 12,
          height: 1.4,
        ),
      ),
    );
  }
}
