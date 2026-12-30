import 'package:flutter/material.dart';
import 'package:kesh_kart/layout/keshkart_desktop_frame.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kesh_kart/barber/barber_subscription_screen.dart';
import 'package:kesh_kart/barber/service.dart';
import 'package:kesh_kart/commons.dart';
import 'package:kesh_kart/login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/theme/keshkart_theme.dart';

class BarberProfileScreen extends StatefulWidget {
  final String barberId;
  final bool promptForShopVerification;
  const BarberProfileScreen({
    super.key,
    required this.barberId,
    this.promptForShopVerification = false,
  });

  @override
  State<BarberProfileScreen> createState() => _BarberProfileScreenState();
}

class _BarberProfileScreenState extends State<BarberProfileScreen> {
  static const _maxShopPhotos = 5;

  String? name;
  String? address;
  String? profileUrl;
  double rating = 0.0;
  int totalReviews = 0;
  List<String> shopPhotos = [];
  String verificationStatus = 'unverified';
  String? verificationNote;
  bool isUploading = false;
  bool isLoading = true;
  bool imageLoading = false;
  bool isSubmittingVerification = false;
  bool whatsappAddonActive = false;
  String? instagramHandle;
  List<String> amenities = [];
  bool festivalModeEnabled = false;
  DateTime? festivalStartDate;
  DateTime? festivalEndDate;
  String festivalPolicy = 'require_approval';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final doc = await BedrockClient().getDocument('users', widget.barberId);
      if (doc == null) {
        debugPrint(
          '[KeshKartUpload] profile load failed: document not found for ${widget.barberId}',
        );
        return;
      }

      final data = doc['data'] ?? {};
      final rawShopPhotos = List<String>.from(data['shopPhotos'] ?? []);
      final resolvedShopPhotos = await _resolveShopPhotos(rawShopPhotos);
      debugPrint(
        '[KeshKartUpload] profile loaded barberId=${widget.barberId} '
        'rawPhotos=${rawShopPhotos.length} resolvedPhotos=${resolvedShopPhotos.length}',
      );
      debugPrint('Barber Profile: $data');
      if (!mounted) return;
      setState(() {
        name = data['name'];
        address = data['shopAddress'];
        profileUrl = data['profileUrl'];
        rating = _toDouble(data['averageRating']) ?? 0.0;
        totalReviews = _toInt(data['totalReviews']) ?? 0;
        shopPhotos = resolvedShopPhotos;
        verificationStatus =
            data['verificationStatus']?.toString() ?? 'unverified';
        verificationNote = data['shopVerificationNote']?.toString();
        instagramHandle =
            data['instagram']?.toString() ??
            data['instagramHandle']?.toString();
        amenities = List<String>.from(data['amenities'] ?? []);
        final fest =
            data['festivalMode'] is Map
                ? data['festivalMode'] as Map
                : <String, dynamic>{};
        festivalModeEnabled = fest['enabled'] == true;
        festivalStartDate = DateTime.tryParse(
          fest['startDate']?.toString() ?? '',
        );
        festivalEndDate = DateTime.tryParse(fest['endDate']?.toString() ?? '');
        festivalPolicy = fest['policy']?.toString() ?? 'require_approval';
        whatsappAddonActive =
            data['whatsapp_addon_active'] == true ||
            data['whatsappUpdatesEnabled'] == true ||
            (data['subscriptionStatus'] == 'active' &&
                (data['plan']?.toString() ?? '').contains('whatsapp'));
        isLoading = false;
      });

      if (widget.promptForShopVerification &&
          verificationStatus != 'approved' &&
          verificationStatus != 'pending') {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Color(0xFF091426),
              content: Text(
                'Please capture a live shop-front photo to complete verification.',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        });
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('barber_profile', doc['data'].toString());
    } catch (e) {
      debugPrint('[KeshKartUpload] profile load error: $e');
    } finally {
      if (mounted && isLoading) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _submitShopVerification() async {
    if (isSubmittingVerification) return;

    setState(() => isSubmittingVerification = true);
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception(
          'Location permission is required for shop verification.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final image = await ImagePicker().pickImage(
        // Shop verification evidence must be captured live in the app. The
        // gallery is intentionally unavailable for this verification flow.
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (image == null) {
        return;
      }

      final bytes = await image.readAsBytes();
      if (bytes.isEmpty) {
        throw Exception('The selected verification image is empty.');
      }
      final filename =
          image.name.isEmpty ? 'shop-verification.jpg' : image.name;
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final photoPath =
          'shop_verifications/${widget.barberId}/${timestamp}_$filename';
      final photoUrl = await BedrockClient().uploadBytes(
        bytes,
        photoPath,
        filename: filename,
        contentType: _contentType(filename),
      );
      if (photoUrl == null) {
        throw Exception('Failed to upload verification photo.');
      }

      final response = await BedrockClient().submitShopVerification(
        photoUrl: photoUrl,
        photoPath: photoPath,
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracy,
      );
      if (response == null || response['success'] != true) {
        throw Exception(
          response?['error'] ?? 'Verification submission failed.',
        );
      }

      setState(() {
        verificationStatus = 'pending';
        verificationNote = null;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop verification submitted for review.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString().replaceFirst('Exception: ', '')),
        ),
      );
    } finally {
      if (mounted) setState(() => isSubmittingVerification = false);
    }
  }

  void _removeShopPhoto(int index) async {
    final confirmed = await showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text(
              'Remove this photo?',
              style: TextStyle(
                color: KeshColors.navyPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
            content: const Text(
              'It will no longer appear on your public shop profile.',
              style: TextStyle(color: KeshColors.textSecondary),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Keep photo'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Remove',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ],
          ),
    );

    if (confirmed == true) {
      shopPhotos.removeAt(index);
      await BedrockClient().updateDocument('users', widget.barberId, {
        'shopPhotos': _persistentShopPhotoPaths(),
      });
      if (!mounted) return;
      setState(() {});
    }
  }

  void _addShopPhoto() async {
    if (shopPhotos.length >= _maxShopPhotos) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('You can upload up to 5 shop photos.')),
        );
      }
      return;
    }
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 86,
      maxWidth: 1800,
    );
    if (image == null) {
      return;
    }

    final bytes = await image.readAsBytes();
    if (bytes.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('The selected image could not be read.'),
          ),
        );
      }
      return;
    }

    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    final filename =
        image.name.isEmpty ? '$tempId-shop.jpg' : '${tempId}_${image.name}';
    final storagePath = 'shop_photos/${widget.barberId}/$filename';
    setState(() => shopPhotos.add('shimmer_$tempId'));

    try {
      final newUrl = await BedrockClient().uploadBytes(
        bytes,
        storagePath,
        filename: filename,
        contentType: _contentType(filename),
      );
      if (newUrl == null) throw Exception('Bedrock upload failed.');

      final index = shopPhotos.indexOf('shimmer_$tempId');
      if (index != -1) shopPhotos[index] = newUrl;
      final updated = await BedrockClient().updateDocument(
        'users',
        widget.barberId,
        {'shopPhotos': _persistentShopPhotoPaths()},
      );
      if (updated == null) throw Exception('Shop profile update failed.');
      if (mounted) setState(() {});
    } catch (_) {
      shopPhotos.removeWhere((photo) => photo == 'shimmer_$tempId');
      if (mounted) {
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Photo upload failed. Please try again.'),
          ),
        );
      }
    }
  }

  String _contentType(String filename) {
    final lower = filename.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  Future<List<String>> _resolveShopPhotos(List<String> photos) async {
    final resolved = <String>[];
    for (final photo in photos) {
      if (!_isUsableShopPhoto(photo)) {
        debugPrint('[KeshKartUpload] profile dropped legacy photo=$photo');
        continue;
      }
      try {
        final refreshed = await BedrockClient().getDownloadUrl(photo);
        if (refreshed != null && refreshed.isNotEmpty) resolved.add(refreshed);
      } catch (e) {
        debugPrint('[KeshKartUpload] profile photo refresh failed: $e');
      }
    }
    return resolved;
  }

  /// Download URLs are deliberately short-lived. Persist their underlying
  /// storage paths so customer gallery images can always receive a fresh URL.
  List<String> _persistentShopPhotoPaths() =>
      shopPhotos
          .where((photo) => _isUsableShopPhoto(photo))
          .map(_storagePathFromPhoto)
          .toSet()
          .toList();

  String _storagePathFromPhoto(String photo) {
    final value = photo.trim();
    if (value.startsWith('shop_photos/${widget.barberId}/')) return value;
    final uri = Uri.tryParse(value);
    if (uri == null) return value;
    final segments = uri.pathSegments;
    final bucketIndex = segments.indexOf('bucket');
    if (bucketIndex != -1 && segments.length > bucketIndex + 2) {
      return segments.skip(bucketIndex + 2).join('/');
    }
    return value;
  }

  bool _isUsableShopPhoto(String photo) {
    final value = photo.trim();
    if (value.isEmpty || value.startsWith('shimmer_')) return false;
    return value.contains('/shop_photos/${widget.barberId}/') ||
        value.contains('/shop_verifications/${widget.barberId}/') ||
        value.startsWith('shop_photos/${widget.barberId}/') ||
        value.startsWith('shop_verifications/${widget.barberId}/');
  }

  Future<void> _editAddress() async {
    final controller = TextEditingController(text: address ?? '');
    final updated = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Edit Shop Address',
          style: TextStyle(
            color: Color(0xFF091426),
            fontWeight: FontWeight.w800,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 3,
          minLines: 2,
          maxLength: 200,
          decoration: InputDecoration(
            hintText: 'Enter full shop address',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF091426),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                Navigator.pop(dialogContext, value);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (!mounted || updated == null || updated == address) return;

    final result = await BedrockClient().updateDocument(
      'users',
      widget.barberId,
      {'shopAddress': updated},
    );
    if (!mounted) return;
    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not update shop address. Please try again.'),
        ),
      );
      return;
    }
    setState(() => address = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Shop address updated.')),
    );
  }

  double? _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "Your Profile",
          style: TextStyle(
            color: Color(0xFF091426),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFF8F9FA),
        iconTheme: const IconThemeData(color: Color(0xFF091426)),
        elevation: 0,
      ),
      body: KeshKartDesktopFrame(
        maxWidth: 920,
        child:
            isLoading
                ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFF091426)),
                )
                : RefreshIndicator(
                  color: const Color(0xFF091426),
                  onRefresh: _loadProfile,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipOval(
                        child:
                            (isUploading || imageLoading || profileUrl == null)
                                ? Shimmer.fromColors(
                                  baseColor: Colors.grey[700]!,
                                  highlightColor: Colors.grey[500]!,
                                  child: Container(
                                    height: 100,
                                    width: 100,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.grey,
                                    ),
                                  ),
                                )
                                : Image.network(
                                  profileUrl!,
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    if (imageLoading) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                            if (mounted) {
                                              setState(
                                                () => imageLoading = false,
                                              );
                                            }
                                          });
                                    }
                                    return Container(
                                      height: 100,
                                      width: 100,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey,
                                      ),
                                      child: const Icon(
                                        Icons.person,
                                        size: 50,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                  loadingBuilder: (
                                    context,
                                    child,
                                    loadingProgress,
                                  ) {
                                    if (loadingProgress == null) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                            if (mounted && imageLoading) {
                                              setState(
                                                () => imageLoading = false,
                                              );
                                            }
                                          });
                                      return child;
                                    } else {
                                      return Shimmer.fromColors(
                                        baseColor: Colors.grey[700]!,
                                        highlightColor: Colors.grey[500]!,
                                        child: Container(
                                          height: 100,
                                          width: 100,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name ?? '',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF091426),
                        ),
                      ),
                      const SizedBox(height: 6),
                      totalReviews == 0
                          ? const Text(
                            '⭐ No reviews yet — your experience matters!',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF54647A),
                            ),
                          )
                          : Text(
                            '⭐ ${rating.toStringAsFixed(1)} from $totalReviews reviews',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF54647A),
                            ),
                          ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 20,
                            color: Color(0xFF091426),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              address ?? '',
                              style: const TextStyle(color: Color(0xFF091426)),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Edit shop address',
                            icon: const Icon(
                              Icons.edit,
                              size: 20,
                              color: Color(0xFF091426),
                            ),
                            onPressed: _editAddress,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildVerificationCard(),
                      const SizedBox(height: 16),
                      _buildWhatsAppAddonCard(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 20.0, bottom: 10),
                            child: Text(
                              'Your Shop Gallery (${shopPhotos.length}/$_maxShopPhotos)',
                              style: const TextStyle(
                                color: Color(0xFF091426),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 100,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount:
                                  shopPhotos.length +
                                  (shopPhotos.length < _maxShopPhotos ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == shopPhotos.length) {
                                  return GestureDetector(
                                    onTap: _addShopPhoto,
                                    child: Container(
                                      width: 100,
                                      height: 100,
                                      margin: const EdgeInsets.only(right: 10),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[800],
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(
                                        Icons.add_a_photo,
                                        color: Colors.white,
                                      ),
                                    ),
                                  );
                                }
                                final url = shopPhotos[index];
                                return Stack(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child:
                                            url.startsWith('shimmer_')
                                                ? Shimmer.fromColors(
                                                  baseColor: Colors.grey[700]!,
                                                  highlightColor:
                                                      Colors.grey[500]!,
                                                  child: Container(
                                                    height: 100,
                                                    width: 100,
                                                    margin:
                                                        const EdgeInsets.only(
                                                          right: 10,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                  ),
                                                )
                                                : ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  child: Image.network(
                                                    url,
                                                    height: 100,
                                                    width: 100,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) {
                                                      return _buildBrokenPhoto();
                                                    },
                                                    loadingBuilder: (
                                                      context,
                                                      child,
                                                      loadingProgress,
                                                    ) {
                                                      if (loadingProgress ==
                                                          null) {
                                                        return child;
                                                      }
                                                      return Shimmer.fromColors(
                                                        baseColor:
                                                            Colors.grey[700]!,
                                                        highlightColor:
                                                            Colors.grey[500]!,
                                                        child: Container(
                                                          height: 100,
                                                          width: 100,
                                                          color: Colors.grey,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 2,
                                      right: 2,
                                      child: GestureDetector(
                                        onTap: () => _removeShopPhoto(index),
                                        child: const CircleAvatar(
                                          radius: 12,
                                          backgroundColor: Colors.black87,
                                          child: Icon(
                                            Icons.close,
                                            size: 14,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF091426),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            slideUpRoute(
                              GroomingMenuScreen(barberId: widget.barberId),
                            ),
                          );
                        },
                        icon: const Icon(Icons.miscellaneous_services),
                        label: const Text('Manage Services'),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: _logout,
                        child: const Text(
                          'Logout',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: Colors.white,
            title: const Text(
              'Log out?',
              style: TextStyle(
                color: Color(0xFF091426),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: const Text(
              'You will need OTP verification to sign in again.',
              style: TextStyle(color: Color(0xFF45474C)),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Log out',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ],
          ),
    );
    if (confirm != true) return;

    final client = BedrockClient.instance;
    await client.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LogInScreen()),
      (_) => false,
    );
  }

  Widget _buildBrokenPhoto() {
    return Container(
      height: 100,
      width: 100,
      color: Colors.grey[850],
      child: const Icon(
        Icons.broken_image_outlined,
        color: Colors.white70,
        size: 32,
      ),
    );
  }

  Widget _buildVerificationCard() {
    final status = verificationStatus.toLowerCase();
    final isApproved = status == 'approved';
    final isPending = status == 'pending';
    final isRejected = status == 'rejected';
    final color =
        isApproved
            ? const Color(0xFF00D084)
            : isPending
            ? Colors.orange
            : isRejected
            ? Colors.red
            : const Color(0xFF54647A);
    final title =
        isApproved
            ? 'Shop verified'
            : isPending
            ? 'Verification under review'
            : isRejected
            ? 'Verification rejected'
            : 'Verify your shop';
    final subtitle =
        isApproved
            ? 'Your shop can be shown to customers when subscription and live status are active.'
            : isPending
            ? 'We are reviewing your live shop photo and location.'
            : isRejected
            ? (verificationNote?.isNotEmpty == true
                ? verificationNote!
                : 'Capture a clear shop-front photo from your shop location and submit again.')
            : 'Use your phone camera to capture a live shop-front photo. We record your current GPS location; gallery images are not accepted.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE1E3E4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isApproved ? Icons.verified : Icons.storefront,
                color: color,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Color(0xFF54647A))),
          if (!isApproved) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF091426),
                  foregroundColor: Colors.white,
                ),
                onPressed:
                    isSubmittingVerification || isPending
                        ? null
                        : _submitShopVerification,
                icon:
                    isSubmittingVerification
                        ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                        : const Icon(Icons.camera_alt),
                label: Text(
                  isSubmittingVerification
                      ? 'Submitting...'
                      : isPending
                      ? 'Under review'
                      : isRejected
                      ? 'Submit again'
                      : 'Capture shop-front photo',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWhatsAppAddonCard() {
    final bool active = whatsappAddonActive;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFF2F9F4) : const Color(0xFFFAFBF9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: active ? const Color(0xFF25D366) : const Color(0xFFD6E3D8),
          width: active ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF25D366).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.chat_bubble_rounded,
                  color: Color(0xFF198754),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      active ? 'WhatsApp Alerts Active' : 'WhatsApp Client Alerts',
                      style: const TextStyle(
                        color: Color(0xFF091426),
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      active ? 'Add-on Enabled' : '₹99 / month add-on',
                      style: TextStyle(
                        color: active ? const Color(0xFF198754) : const Color(0xFF54647A),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (active)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF198754).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'ACTIVE',
                    style: TextStyle(
                      color: Color(0xFF0F5132),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            active
                ? 'Your clients automatically receive WhatsApp booking confirmations, 10-minute turn reminders, and live rescheduling updates.'
                : 'Send automated booking confirmations and queue turn alerts directly to your clients on WhatsApp. Reduces no-shows by 60%.',
            style: const TextStyle(color: Color(0xFF54647A), fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: active ? const Color(0xFF198754) : const Color(0xFF091426),
                side: BorderSide(
                  color: active ? const Color(0xFF198754) : const Color(0xFF091426),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  slideUpRoute(const BarberSubscriptionScreen()),
                ).then((_) => _loadProfile());
              },
              icon: Icon(active ? Icons.settings : Icons.arrow_forward_rounded, size: 16),
              label: Text(active ? 'Manage Subscription' : 'Activate for ₹99/month'),
            ),
          ),
        ],
      ),
    );
  }
}
