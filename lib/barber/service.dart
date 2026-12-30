import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';
import 'package:kesh_kart/bedrock_client.dart';

class GroomingMenuScreen extends StatefulWidget {
  final String barberId;
  const GroomingMenuScreen({super.key, required this.barberId});

  @override
  State<GroomingMenuScreen> createState() => _GroomingMenuScreenState();
}

class _GroomingMenuScreenState extends State<GroomingMenuScreen> {
  List<Map<String, dynamic>> services = [];
  bool isLoading = true;
  bool isSaving = false;

  final List<String> predefinedServices = [
    'Haircut',
    'Beard Trim',
    'Facial',
    'Head Massage',
    'Shave',
    'Hair Color',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _loadServices();
  }

  Future<void> _loadServices() async {
    setState(() => isLoading = true);
    final doc = await BedrockClient().getDocument('users', widget.barberId);
    if (!mounted) return;

    if (doc != null) {
      final data = doc['data'] ?? {};
      if (data.containsKey('services')) {
        final serviceList = List<Map<String, dynamic>>.from(data['services']);
        setState(() {
          services = serviceList;
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } else {
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveServices() async {
    setState(() => isSaving = true);
    final saved = await BedrockClient().updateDocument(
      'users',
      widget.barberId,
      {'services': services},
    );
    if (!mounted) return;
    setState(() => isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF0C192E),
        content: Text(
          saved == null
              ? 'Could not save the menu. Please retry.'
              : 'Grooming menu saved successfully',
          style: const TextStyle(
            color: Color(0xFFE5A93C),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Future<void> _editService(int? index) async {
    final isNew = index == null;

    final predefinedServices =
        <String>{
          ...this.predefinedServices.map((service) => service.trim()),
        }.toList();
    final savedName = isNew ? '' : '${services[index]['name'] ?? ''}'.trim();
    final isSavedPreset = predefinedServices.contains(savedName);
    String selectedService = isNew ? '' : (isSavedPreset ? savedName : 'Other');
    bool isOther = !isNew && !isSavedPreset;

    final TextEditingController nameController = TextEditingController(
      text: isOther ? savedName : '',
    );
    final TextEditingController priceController = TextEditingController(
      text: isNew ? '' : services[index]['price'].toString(),
    );
    final TextEditingController durationController = TextEditingController(
      text:
          isNew
              ? '30'
              : (services[index]['durationMinutes'] ??
                      services[index]['duration'] ??
                      30)
                  .toString(),
    );

    final alreadyUsed =
        services
            .asMap()
            .entries
            .where((entry) => entry.key != index)
            .map((entry) => '${entry.value['name'] ?? ''}'.trim())
            .toSet();
    final availableOptions =
        <String>{
          if (selectedService.isNotEmpty &&
              predefinedServices.contains(selectedService))
            selectedService,
          ...predefinedServices.where(
            (service) =>
                service == selectedService || !alreadyUsed.contains(service),
          ),
        }.toList();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0C192E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        side: BorderSide(color: Color(0xFFCAA052), width: 1),
      ),
      builder:
          (_) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 20,
              right: 20,
              top: 24,
            ),
            child: SingleChildScrollView(
              child: StatefulBuilder(
                builder:
                    (context, setModalState) => Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              isNew ? 'Add service' : 'Edit service',
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'serif',
                                fontWeight: FontWeight.w800,
                                fontSize: 22,
                              ),
                            ),
                            Container(
                              width: 32,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Service type',
                          style: TextStyle(
                            color: Color(0xFFCAA052),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF071426),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12),
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              value:
                                  selectedService.isNotEmpty && !isOther
                                      ? selectedService
                                      : null,
                              hint: const Text(
                                'Choose service preset',
                                style: TextStyle(color: Color(0xFF556578)),
                              ),
                              dropdownColor: const Color(0xFF0C192E),
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Color(0xFFE5A93C),
                              ),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                              items: availableOptions.map((name) {
                                return DropdownMenuItem(
                                  value: name,
                                  child: Text(name),
                                );
                              }).toList(),
                              onChanged: (val) {
                                setModalState(() {
                                  selectedService = val ?? '';
                                  isOther = selectedService == 'Other';
                                });
                              },
                            ),
                          ),
                        ),
                        if (isOther) ...[
                          const SizedBox(height: 14),
                          const Text(
                            'Custom service name',
                            style: TextStyle(
                              color: Color(0xFFCAA052),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: nameController,
                            style: const TextStyle(color: Colors.white, fontSize: 14),
                            decoration: _dialogInputDecoration('e.g. Royal Beard Spa'),
                          ),
                        ],
                        const SizedBox(height: 14),
                        const Text(
                          'Price (₹)',
                          style: TextStyle(
                            color: Color(0xFFCAA052),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: priceController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          decoration: _dialogInputDecoration('e.g. 250'),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Time required (minutes)',
                          style: TextStyle(
                            color: Color(0xFFCAA052),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: durationController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          decoration: _dialogInputDecoration('e.g. 30'),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () async {
                              final newService = {
                                'name':
                                    isOther
                                        ? nameController.text.trim()
                                        : selectedService,
                                'price': priceController.text.trim(),
                                'durationMinutes': durationController.text.trim(),
                              };

                              if (newService['name']!.isEmpty ||
                                  newService['price']!.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please enter service name and price'),
                                  ),
                                );
                                return;
                              }

                              final parsedPrice = double.tryParse(
                                newService['price']!,
                              );
                              final duration = int.tryParse(
                                newService['durationMinutes']!,
                              );
                              if (parsedPrice == null ||
                                  !parsedPrice.isFinite ||
                                  parsedPrice < 0 ||
                                  duration == null ||
                                  duration < 5 ||
                                  duration > 360) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Enter a valid price and duration (5–360 min).',
                                    ),
                                  ),
                                );
                                return;
                              }
                              newService['durationMinutes'] = duration.toString();
                              final previousServices =
                                  List<Map<String, dynamic>>.from(services);
                              setState(() {
                                if (isNew) {
                                  services.add(newService);
                                } else {
                                  services[index] = newService;
                                }
                              });

                              final saved = await BedrockClient().updateDocument(
                                'users',
                                widget.barberId,
                                {'services': services},
                              );
                              if (saved == null) {
                                if (mounted) {
                                  setState(() => services = previousServices);
                                }
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Could not save this service. Please retry.',
                                      ),
                                    ),
                                  );
                                }
                                return;
                              }

                              if (context.mounted) {
                                Navigator.pop(context);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE5A93C),
                              foregroundColor: const Color(0xFF071426),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              'Save service',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
              ),
            ),
          ),
    );
    nameController.dispose();
    priceController.dispose();
    durationController.dispose();
  }

  InputDecoration _dialogInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF556578)),
      filled: true,
      fillColor: const Color(0xFF071426),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE5A93C), width: 1.5),
      ),
    );
  }

  IconData _getServiceIcon(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('beard') || lower.contains('shave')) {
      return Icons.face_retouching_natural_rounded;
    } else if (lower.contains('facial') || lower.contains('spa')) {
      return Icons.spa_rounded;
    } else if (lower.contains('massage')) {
      return Icons.self_improvement_rounded;
    } else if (lower.contains('color')) {
      return Icons.palette_rounded;
    }
    return Icons.content_cut_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final totalCount = services.length;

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
              onRefresh: _loadServices,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  _buildTopBar(),
                  const SizedBox(height: 20),
                  _buildTitleSection(),
                  const SizedBox(height: 18),
                  _buildStatusStrip(totalCount),
                  const SizedBox(height: 20),
                  if (isLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFE5A93C),
                        ),
                      ),
                    )
                  else if (services.isEmpty)
                    _buildEmptyState()
                  else
                    for (int i = 0; i < services.length; i++) ...[
                      _buildServiceCard(services[i], i),
                      const SizedBox(height: 14),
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
                  'G R O O M I N G  M E N U',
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
            icon: isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFFE5A93C),
                    ),
                  )
                : const Icon(
                    Icons.save_outlined,
                    color: Color(0xFFE5A93C),
                    size: 20,
                  ),
            onPressed: isSaving ? null : _saveServices,
            tooltip: 'Save menu',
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
              'Grooming menu',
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
              'Salon services, prices & duration',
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
              'QUALITY\nCRAFT',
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

  Widget _buildStatusStrip(int totalCount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.design_services_rounded,
                color: Color(0xFFCAA052),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                '$totalCount services',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: () => _editService(null),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE5A93C),
              foregroundColor: const Color(0xFF071426),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.add_rounded, size: 16),
            label: const Text(
              'Add service',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(Map<String, dynamic> service, int index) {
    final name = service['name']?.toString() ?? 'Service';
    final price = service['price']?.toString() ?? '0';
    final duration = service['durationMinutes'] ?? service['duration'] ?? 30;

    return Container(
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
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF071426),
              border: Border.all(
                color: const Color(0xFFCAA052),
                width: 1.5,
              ),
            ),
            child: Icon(
              _getServiceIcon(name),
              color: const Color(0xFFE5A93C),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF071426),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFCAA052).withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '₹$price',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF8C5D00),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF071426).withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.schedule_rounded, size: 12, color: Color(0xFF556578)),
                          const SizedBox(width: 4),
                          Text(
                            '$duration mins',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF556578),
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
          IconButton(
            tooltip: 'Edit service',
            icon: const Icon(Icons.edit_outlined, color: Color(0xFF556578), size: 20),
            onPressed: () => _editService(index),
          ),
          IconButton(
            tooltip: 'Delete service',
            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
            onPressed: () {
              setState(() => services.removeAt(index));
              _saveServices();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF0C192E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF132238),
              border: Border.all(color: const Color(0xFFCAA052), width: 1.5),
            ),
            child: const Icon(
              Icons.content_cut_rounded,
              color: Color(0xFFE5A93C),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No grooming services added yet',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'serif',
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Tap "+ Add service" to configure haircuts, beard styling, and packages for your customers.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF8C9BB0), fontSize: 13),
          ),
        ],
      ),
    );
  }
}
