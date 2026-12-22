import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../l10n/app_localizations.dart';
import '../theme.dart';
import '../services/api_service.dart';
import '../services/health_connect_service.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/health_provider.dart';
import 'terms_policy_screen.dart';
import 'user_guide_screen.dart';
import 'records_screen.dart';
import 'predict_screen.dart';
import 'admin_screen.dart';
import '../utils/health_calc.dart';
import '../widgets/app_toast.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  final String name;
  final String email;

  const ProfileScreen({Key? key, required this.name, required this.email}) : super(key: key);

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  // Dùng cho việc đăng nhập lại Google Fit khi phiên hết hạn
  final dynamic _googleSignIn = GoogleSignIn(
    clientId: '457112627312-8hv3dglmk2eulk8ahl1ib3sg0hor1c1s.apps.googleusercontent.com',
    scopes: [
      'email',
      'https://www.googleapis.com/auth/fitness.activity.read',
      'https://www.googleapis.com/auth/fitness.body.read',
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final authState = ref.watch(authProvider);
    final userData = authState.userData;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final themeMode = ref.watch(themeProvider);
    final isDarkEnabled = themeMode == ThemeMode.dark;
    final currentLocale = ref.watch(localeProvider);
    final isEnglish = currentLocale.languageCode == 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text(l.profileTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
        elevation: 0,
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  // Đệm dưới thêm để không bị thanh nav liquid glass nổi che (MainScreen dùng extendBody).
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12 + 96),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProfileHeader(userData, isDark),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.profileSectionBiometrics),
                      _buildBiometricDetailsCard(userData, isDark, theme),
                      const SizedBox(height: 24),
                      if (userData?['role'] == 'admin') ...[
                        _buildSectionTitle(l.profileSectionAdmin),
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.redAccent.withOpacity(isDark ? 0.12 : 0.07),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                            leading: const Icon(LucideIcons.shieldCheck, color: Colors.redAccent, size: 22),
                            title: Text(l.profileAdminPage,
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.redAccent)),
                            trailing: const Icon(LucideIcons.chevronRight, size: 20, color: Colors.redAccent),
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminScreen())),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                      _buildSectionTitle(l.profileSectionHealthGoals),
                      _buildListTile(
                        icon: LucideIcons.heartPulse,
                        title: l.profileHealthRecord,
                        isDark: isDark,
                        theme: theme,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const RecordsScreen()),
                          );
                        },
                      ),
                      _buildListTile(
                        icon: LucideIcons.flag,
                        title: l.profileGoalsActivity,
                        isDark: isDark,
                        theme: theme,
                        onTap: () => _showGoalDialog(userData, isDark, theme),
                      ),
                      _buildListTile(
                        icon: LucideIcons.trendingUp,
                        title: l.profilePredict,
                        isDark: isDark,
                        theme: theme,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const PredictScreen()),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.profileSectionDevices),
                      _buildListTile(
                        icon: LucideIcons.refreshCw,
                        title: l.profileSyncGoogleFit,
                        isDark: isDark,
                        theme: theme,
                        onTap: _handleGoogleFitSync,
                      ),
                      _buildListTile(
                        icon: LucideIcons.stethoscope,
                        title: l.profileTestHealthConnect,
                        isDark: isDark,
                        theme: theme,
                        onTap: _testHealthConnect,
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.profileSectionOptions),
                      _buildListTile(
                        icon: LucideIcons.globe,
                        title: l.settingsLanguage,
                        isDark: isDark,
                        theme: theme,
                        trailing: _LanguageToggle(
                          isEnglish: isEnglish,
                          onChanged: (toEnglish) {
                            ref.read(localeProvider.notifier).setLocale(
                                  Locale(toEnglish ? 'en' : 'vi'),
                                );
                          },
                        ),
                        onTap: () {
                          ref.read(localeProvider.notifier).toggleLocale();
                        },
                      ),
                      _buildListTile(
                        icon: LucideIcons.moon,
                        title: l.profileDarkMode,
                        isDark: isDark,
                        theme: theme,
                        trailing: Switch(
                          value: isDarkEnabled,
                          onChanged: (val) {
                            ref.read(themeProvider.notifier).toggleTheme();
                          },
                          activeColor: AppTheme.primary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.profileSectionAccount),
                      _buildListTile(
                        icon: LucideIcons.lock,
                        title: l.profileChangePassword,
                        isDark: isDark,
                        theme: theme,
                        onTap: () => _showChangePasswordDialog(isDark, theme),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.profileSectionSupport),
                      _buildListTile(
                        icon: LucideIcons.circleHelp,
                        title: l.profileUserGuide,
                        isDark: isDark,
                        theme: theme,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const UserGuideScreen()),
                          );
                        },
                      ),
                      _buildListTile(
                        icon: LucideIcons.fileText,
                        title: l.profileTermsPolicy,
                        isDark: isDark,
                        theme: theme,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const TermsPolicyScreen()),
                          );
                        },
                      ),
                      _buildListTile(
                        icon: LucideIcons.messageSquare,
                        title: l.profileFeedback,
                        isDark: isDark,
                        theme: theme,
                        onTap: () => _showFeedbackDialog(isDark, theme),
                      ),
                      _buildListTile(
                        icon: LucideIcons.info,
                        title: l.profileAppVersion,
                        isDark: isDark,
                        theme: theme,
                        trailing: Text(
                          "v1.2.0",
                          style: TextStyle(
                            color: isDark ? const Color(0xFF949BA4) : Colors.grey[600],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle(l.profileSectionDanger),
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.redAccent.withOpacity(isDark ? 0.12 : 0.07),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          leading: const Icon(LucideIcons.trash2, color: Colors.redAccent, size: 22),
                          title: Text(l.profileDeleteAccount,
                              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: Colors.redAccent)),
                          trailing: const Icon(LucideIcons.chevronRight, size: 20, color: Colors.redAccent),
                          onTap: _showDeleteAccountDialog,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildLogoutButton(theme),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(Map<String, dynamic>? userData, bool isDark) {
    final displayName = userData?['name'] ?? widget.name;
    final displayEmail = userData?['email'] ?? widget.email;
    final avatarUrl = userData?['avatarUrl']?.toString() ?? '';

    return InkWell(
      onTap: () => _showEditProfileDialog(userData, isDark),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.30 : 0.10),
              blurRadius: 24,
              offset: const Offset(0, 10),
              spreadRadius: -6,
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: AppTheme.primary,
              backgroundImage: (avatarUrl.startsWith('data:image/'))
                  ? MemoryImage(base64Decode(avatarUrl.split(',').last))
                  : null,
              child: avatarUrl.startsWith('data:image/')
                  ? null
                  : const Icon(LucideIcons.user, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    displayName,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    displayEmail,
                    style: TextStyle(
                      color: isDark ? const Color(0xFF949BA4) : Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.pencil, color: AppTheme.primary, size: 18),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBiometricDetailsCard(Map<String, dynamic>? userData, bool isDark, ThemeData theme) {
    final l = AppLocalizations.of(context);
    final height = (userData?['height'] ?? 0.0).toDouble();
    final weight = (userData?['weight'] ?? 0.0).toDouble();
    final gender = userData?['gender'] ?? 'Chưa xác định';

    int age = 0;
    if (userData?['dob'] != null) {
      try {
        final dob = DateTime.parse(userData!['dob'].toString());
        age = DateTime.now().year - dob.year;
      } catch (_) {}
    }

    final heightM = height / 100.0;
    final bmi = (height > 0 && weight > 0) ? weight / (heightM * heightM) : 0.0;

    String genderText = l.profileGenderUndefined;
    if (gender == 'male' || gender == 'Nam') {
      genderText = l.profileGenderMale;
    } else if (gender == 'female' || gender == 'Nữ') {
      genderText = l.profileGenderFemale;
    } else if (gender == 'other' || gender == 'Khác') {
      genderText = l.profileGenderOther;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.30 : 0.10),
            blurRadius: 24,
            offset: const Offset(0, 10),
            spreadRadius: -6,
          ),
        ],
      ),
      child: Column(
        children: [
          _buildBiometricRow(LucideIcons.ruler, l.profileHeight, height > 0 ? "${height.toStringAsFixed(0)} cm" : "-- cm", isDark),
          Divider(height: 24, color: theme.dividerColor),
          _buildBiometricRow(LucideIcons.scale, l.profileWeight, weight > 0 ? "${weight.toStringAsFixed(1)} kg" : "-- kg", isDark),
          Divider(height: 24, color: theme.dividerColor),
          _buildBiometricRow(LucideIcons.calendar, l.profileAge, age > 0 ? l.profileAgeValue(age) : "--", isDark),
          Divider(height: 24, color: theme.dividerColor),
          _buildBiometricRow(LucideIcons.users, l.profileGender, genderText, isDark),
          Divider(height: 24, color: theme.dividerColor),
          _buildBiometricRow(LucideIcons.heart, l.profileBmi, bmi > 0 ? bmi.toStringAsFixed(1) : "--", isDark, valueColor: Colors.blueAccent),
        ],
      ),
    );
  }

  Widget _buildBiometricRow(IconData icon, String label, String value, bool isDark, {Color? valueColor}) {
    return Row(
      children: [
        Icon(icon, color: isDark ? const Color(0xFF949BA4) : Colors.grey[600], size: 20),
        const SizedBox(width: 14),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: isDark ? const Color(0xFFB5BAC1) : Colors.black54,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: valueColor ?? (isDark ? const Color(0xFFF2F3F5) : Colors.black87),
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: isDark ? const Color(0xFF949BA4) : Colors.black54,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required bool isDark,
    required ThemeData theme,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.30 : 0.10),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: -6,
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Icon(icon, color: isDark ? const Color(0xFF949BA4) : Colors.grey[600], size: 22),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
          ),
        ),
        trailing: trailing ?? Icon(LucideIcons.chevronRight, size: 20, color: isDark ? const Color(0xFF949BA4) : Colors.grey),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  Widget _buildLogoutButton(ThemeData theme) {
    final l = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Colors.redAccent.withOpacity(isDark ? 0.12 : 0.07),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: const Icon(LucideIcons.logOut, color: Colors.redAccent, size: 22),
        title: Text(l.profileLogout,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15, color: Colors.redAccent)),
        trailing: const Icon(LucideIcons.chevronRight, size: 20, color: Colors.redAccent),
        onTap: () async {
          await ref.read(authProvider.notifier).logout();
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  // Mở bottom sheet chọn nguồn ảnh (camera/thư viện), nén nhỏ rồi trả về
  // chuỗi base64 data URL — cùng cách app đã xử lý ảnh món ăn, để lưu thẳng
  // vào User.avatarUrl mà không cần thêm hạ tầng lưu file riêng.
  Future<void> _pickAvatarImage(BuildContext sheetContext, void Function(String) onPicked) async {
    final l = AppLocalizations.of(sheetContext);
    final isDark = Theme.of(sheetContext).brightness == Brightness.dark;
    await showModalBottomSheet(
      context: sheetContext,
      backgroundColor: Theme.of(sheetContext).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (bottomSheetCtx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.profileAvatarTitle,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? const Color(0xFFF2F3F5) : Colors.black87)),
            const SizedBox(height: 6),
            Text(l.profileAvatarSubtitle,
                style: TextStyle(fontSize: 13, color: isDark ? const Color(0xFF949BA4) : Colors.grey[500])),
            const SizedBox(height: 20),
            _buildAvatarSourceOption(
              icon: LucideIcons.camera,
              label: l.profileAvatarTakePhoto,
              isDark: isDark,
              onTap: () async {
                Navigator.pop(bottomSheetCtx);
                await _doPickAvatar(sheetContext, ImageSource.camera, onPicked);
              },
            ),
            const SizedBox(height: 12),
            _buildAvatarSourceOption(
              icon: LucideIcons.image,
              label: l.profileAvatarFromGallery,
              isDark: isDark,
              onTap: () async {
                Navigator.pop(bottomSheetCtx);
                await _doPickAvatar(sheetContext, ImageSource.gallery, onPicked);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _doPickAvatar(BuildContext ctx, ImageSource source, void Function(String) onPicked) async {
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      final mime = file.name.toLowerCase().endsWith('.png') ? 'image/png' : 'image/jpeg';
      onPicked('data:$mime;base64,${base64Encode(bytes)}');
    } catch (e) {
      if (mounted) {
        AppToast.show(ctx, message: AppLocalizations.of(ctx).profileAvatarPickError(e), type: AppToastType.error);
      }
    }
  }

  Widget _buildAvatarSourceOption({
    required IconData icon,
    required String label,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return Material(
      color: isDark ? const Color(0xFF2B2D31) : Colors.grey[50],
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: AppTheme.primary.withOpacity(isDark ? 0.18 : 0.1), shape: BoxShape.circle),
                child: Icon(icon, color: isDark ? const Color(0xFFBB86FC) : AppTheme.primary, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label, style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: isDark ? const Color(0xFFF2F3F5) : Colors.black87)),
              ),
              Icon(LucideIcons.chevronRight, size: 18, color: isDark ? const Color(0xFF949BA4) : Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditProfileDialog(Map<String, dynamic>? userData, bool isDark) {
    final l = AppLocalizations.of(context);
    final height = (userData?['height'] ?? 0.0).toDouble();
    final weight = (userData?['weight'] ?? 0.0).toDouble();
    final gender = userData?['gender'] ?? 'Nam';
    String? avatarBase64 = userData?['avatarUrl']?.toString();
    if (avatarBase64 != null && avatarBase64.isEmpty) avatarBase64 = null;

    int age = 0;
    if (userData?['dob'] != null) {
      try {
        final dob = DateTime.parse(userData!['dob'].toString());
        age = DateTime.now().year - dob.year;
      } catch (_) {}
    }

    final nameController = TextEditingController(text: userData?['name']?.toString() ?? '');
    final weightController = TextEditingController(text: weight > 0 ? weight.toString() : '');
    final heightController = TextEditingController(text: height > 0 ? height.toString() : '');
    final ageController = TextEditingController(text: age > 0 ? age.toString() : '');

    String selectedGender = 'Nam';
    if (gender == 'male' || gender == 'Nam') {
      selectedGender = 'Nam';
    } else if (gender == 'female' || gender == 'Nữ') {
      selectedGender = 'Nữ';
    } else if (gender == 'other' || gender == 'Khác') {
      selectedGender = 'Khác';
    }

    bool isSaving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.profileEditTitle,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: GestureDetector(
                  onTap: () => _pickAvatarImage(context, (dataUrl) {
                    setDialogState(() => avatarBase64 = dataUrl);
                  }),
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: AppTheme.primary.withOpacity(0.15),
                        backgroundImage: avatarBase64 != null
                            ? MemoryImage(base64Decode(avatarBase64!.split(',').last))
                            : null,
                        child: avatarBase64 == null
                            ? const Icon(LucideIcons.user, color: AppTheme.primary, size: 40)
                            : null,
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Theme.of(context).cardColor, width: 2),
                          ),
                          child: const Icon(LucideIcons.camera, color: Colors.white, size: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: nameController,
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(
                  labelText: l.profileFieldDisplayName,
                  prefixIcon: const Icon(LucideIcons.idCard, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: heightController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(
                  labelText: l.profileFieldHeightCm,
                  prefixIcon: const Icon(LucideIcons.ruler, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: weightController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(
                  labelText: l.profileFieldWeightKg,
                  prefixIcon: const Icon(LucideIcons.scale, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(
                  labelText: l.profileFieldAge,
                  prefixIcon: const Icon(LucideIcons.calendar, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedGender,
                dropdownColor: Theme.of(context).cardColor,
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                items: [
                  DropdownMenuItem(value: 'Nam', child: Text(l.profileGenderMale)),
                  DropdownMenuItem(value: 'Nữ', child: Text(l.profileGenderFemale)),
                  DropdownMenuItem(value: 'Khác', child: Text(l.profileGenderOther)),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() => selectedGender = val);
                  }
                },
                decoration: InputDecoration(
                  labelText: l.profileGender,
                  prefixIcon: const Icon(LucideIcons.users, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 24),
              PurpleGradientButton(
                height: 52,
                onPressed: isSaving
                    ? () {}
                    : () async {
                        final name = nameController.text.trim();
                        final h = double.tryParse(heightController.text) ?? 0.0;
                        final w = double.tryParse(weightController.text) ?? 0.0;
                        final ageVal = int.tryParse(ageController.text) ?? 0;

                        if (name.length < 2) {
                          AppToast.show(
                            context,
                            message: l.profileValidateName,
                            type: AppToastType.warning,
                          );
                          return;
                        }
                        if (h <= 0 || w <= 0 || ageVal <= 0) {
                          AppToast.show(
                            context,
                            message: l.profileValidateBody,
                            type: AppToastType.warning,
                          );
                          return;
                        }

                        setDialogState(() => isSaving = true);
                        final res = await ApiService().updateProfileFields({
                          'name': name,
                          'height': h,
                          'weight': w,
                          'gender': selectedGender,
                          'age': ageVal,
                          'avatarUrl': avatarBase64 ?? '',
                        });
                        await ref.read(authProvider.notifier).refreshUserData();
                        // Refresh health state BMI/Weight trends reactively
                        await ref.read(healthProvider.notifier).refreshAll();
                        setDialogState(() => isSaving = false);

                        if (res['success'] == true) {
                          Navigator.pop(context);
                          AppToast.show(
                            context,
                            message: l.profileUpdateSuccess,
                            type: AppToastType.success,
                          );
                        } else {
                          AppToast.show(
                            context,
                            message: l.profileUpdateFailed(res['message'] ?? l.commonUnknown),
                            type: AppToastType.error,
                          );
                        }
                      },
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(l.profileSaveInfo, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Đồng bộ Google Fit thật (báo kết quả trung thực) ---
  Future<void> _handleGoogleFitSync() async {
    final l = AppLocalizations.of(context);
    final userData = ref.read(authProvider).userData;
    final userId = (userData?['id'] ?? userData?['_id'] ?? '').toString();
    if (userId.isEmpty) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
    try {
      final result = await ApiService().syncGoogleFit(userId: userId);
      await ref.read(healthProvider.notifier).refreshAll();
      if (!mounted) return;
      Navigator.pop(context);
      final data = result['data'] ?? {};
      final steps = data['steps'] ?? 0;
      final cal = (data['caloriesBurned'] ?? 0);
      AppToast.show(
        context,
        message: l.profileSyncGoogleFitResult(steps, (cal as num).toStringAsFixed(0)),
        type: AppToastType.success,
      );
    } catch (e) {
      // Google Fit lỗi (hết hạn / API ngừng hoạt động) — thử Health Connect/HealthKit
      // trên thiết bị trước khi báo lỗi cho người dùng.
      try {
        final fallback = await HealthConnectService().fetchToday();
        if (fallback != null) {
          final result = await ApiService().syncHealthConnect(
            userId: userId,
            steps: fallback.steps,
            caloriesBurned: fallback.caloriesBurned,
          );
          await ref.read(healthProvider.notifier).refreshAll();
          if (!mounted) return;
          Navigator.pop(context);
          final data = result['data'] ?? {};
          AppToast.show(
            context,
            message: l.profileSyncHealthConnectResult(data['steps'] ?? 0, ((data['caloriesBurned'] ?? 0) as num).toStringAsFixed(0)),
            type: AppToastType.success,
          );
          return;
        }
      } catch (_) {
        // Không có Health Connect / bị từ chối quyền — rơi xuống cảnh báo Google Fit bên dưới
      }

      if (!mounted) return;
      Navigator.pop(context);
      // Phiên hết hạn → hỏi bằng popup thay vì SnackBar đè lên thanh nav dưới cùng.
      _showGoogleFitExpiredDialog();
    }
  }

  void _showGoogleFitExpiredDialog() {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: Colors.orange.withOpacity(isDark ? 0.22 : 0.12), borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              child: const Icon(LucideIcons.alertTriangle, color: Colors.orange, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(l.profileGoogleFitExpiredTitle, style: const TextStyle(fontSize: 16))),
          ],
        ),
        content: Text(l.profileGoogleFitExpiredContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.profileLater)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(ctx);
              _reloginGoogleFit();
            },
            child: Text(l.profileSignInAgain),
          ),
        ],
      ),
    );
  }

  // --- Đăng nhập lại Google để lấy token mới rồi đồng bộ lại ---
  Future<void> _reloginGoogleFit() async {
    final l = AppLocalizations.of(context);
    try {
      showDialog(context: context, barrierDismissible: false, builder: (_) => const Center(child: CircularProgressIndicator()));
      // Đăng xuất phiên Google cũ để buộc chọn tài khoản & cấp token mới
      try {
        await _googleSignIn.signOut();
      } catch (_) {}
      final dynamic googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        if (mounted) Navigator.pop(context);
        return; // người dùng hủy
      }
      final dynamic googleAuth = await googleUser.authentication;
      final userData = ref.read(authProvider).userData;
      final userId = (userData?['id'] ?? userData?['_id'] ?? '').toString();

      final result = await ApiService().syncGoogleFit(
        userId: userId,
        accessToken: googleAuth.accessToken ?? googleAuth.idToken,
      );
      await ref.read(healthProvider.notifier).refreshAll();
      if (!mounted) return;
      Navigator.pop(context);
      final data = result['data'] ?? {};
      AppToast.show(
        context,
        message: l.profileReconnectGoogleFitResult(data['steps'] ?? 0, ((data['caloriesBurned'] ?? 0) as num).toStringAsFixed(0)),
        type: AppToastType.success,
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context);
      AppToast.show(
        context,
        message: l.profileReloginFailed(e),
        type: AppToastType.error,
      );
    }
  }

  // --- TEST: kiểm tra riêng đường Health Connect/HealthKit, không liên quan Google Fit ---
  // Gọi thẳng runDiagnostic() (không đợi Google Fit thất bại trước) để bạn tự xác
  // minh trên máy thật xem đường dự phòng có đọc được dữ liệu không, và nếu không
  // thì biết chính xác đang vướng ở bước nào.
  Future<void> _testHealthConnect() async {
    final l = AppLocalizations.of(context);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final diag = await HealthConnectService().runDiagnostic();
    if (!mounted) return;
    Navigator.pop(context);

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Icon(
              diag.success ? LucideIcons.checkCircle2 : LucideIcons.alertCircle,
              color: diag.success ? Colors.green : Colors.orange,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(l.profileHealthConnectTitle)),
          ],
        ),
        content: Text(
          diag.success
              ? l.profileHealthConnectSuccess(diag.steps ?? 0, diag.caloriesBurned?.toStringAsFixed(0) ?? '0')
              : (diag.errorMessage ?? l.profileHealthConnectFailFallback),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.commonClose)),
        ],
      ),
    );
  }

  // --- Đặt mục tiêu & mức vận động ---
  void _showGoalDialog(Map<String, dynamic>? userData, bool isDark, ThemeData theme) {
    final l = AppLocalizations.of(context);
    String goal = userData?['goal']?.toString() ?? 'maintain';
    String activity = userData?['activityLevel']?.toString() ?? 'light';
    final goalWeightController = TextEditingController(
      text: (userData?['goalWeight'] != null && (userData!['goalWeight'] as num) > 0) ? userData['goalWeight'].toString() : '',
    );
    bool isSaving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 24, left: 24, right: 24, top: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.profileGoalTitle,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? const Color(0xFFF2F3F5) : Colors.black87)),
              const SizedBox(height: 8),
              Text(l.profileGoalSubtitle, style: TextStyle(color: theme.hintColor, fontSize: 13)),
              const SizedBox(height: 20),
              Text(l.profileGoalLabel, style: TextStyle(fontWeight: FontWeight.w600, color: isDark ? Colors.white70 : Colors.black87)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: HealthCalc.goalLabelsOf(l).entries.map((e) {
                  return ChoiceChip(
                    label: Text(e.value),
                    selected: goal == e.key,
                    selectedColor: AppTheme.primary,
                    labelStyle: TextStyle(color: goal == e.key ? Colors.white : (isDark ? Colors.white70 : Colors.black87)),
                    onSelected: (_) => setDialogState(() => goal = e.key),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Text(l.profileActivityLabel, style: TextStyle(fontWeight: FontWeight.w600, color: isDark ? Colors.white70 : Colors.black87)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: activity,
                dropdownColor: theme.cardColor,
                isExpanded: true,
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                items: HealthCalc.activityLabelsOf(l).entries
                    .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value, style: const TextStyle(fontSize: 13))))
                    .toList(),
                onChanged: (v) => setDialogState(() => activity = v ?? 'light'),
                decoration: const InputDecoration(prefixIcon: Icon(LucideIcons.activity, color: AppTheme.primary)),
              ),
              const SizedBox(height: 20),
              Text(l.profileGoalWeightLabel, style: TextStyle(fontWeight: FontWeight.w600, color: isDark ? Colors.white70 : Colors.black87)),
              const SizedBox(height: 4),
              Text(l.profileGoalWeightHint2, style: TextStyle(color: theme.hintColor, fontSize: 12)),
              const SizedBox(height: 8),
              TextField(
                controller: goalWeightController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(prefixIcon: const Icon(LucideIcons.target, color: AppTheme.primary), hintText: l.profileGoalWeightHintExample),
              ),
              const SizedBox(height: 24),
              PurpleGradientButton(
                height: 52,
                onPressed: isSaving
                    ? () {}
                    : () async {
                        setDialogState(() => isSaving = true);
                        final goalWeightVal = double.tryParse(goalWeightController.text.trim().replaceAll(',', '.'));
                        final res = await ApiService().updateProfileFields({
                          'goal': goal,
                          'activityLevel': activity,
                          if (goalWeightVal != null && goalWeightVal > 0) 'goalWeight': goalWeightVal,
                        });
                        await ref.read(authProvider.notifier).refreshUserData();
                        await ref.read(healthProvider.notifier).refreshAll();
                        if (!mounted) return;
                        setDialogState(() => isSaving = false);
                        Navigator.pop(context);
                        AppToast.show(
                          context,
                          message: res['success'] == true ? l.profileGoalUpdated : (res['message'] ?? l.profileGoalErrorFallback),
                          type: res['success'] == true ? AppToastType.success : AppToastType.error,
                        );
                      },
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(l.profileSaveGoal, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Xóa tài khoản (2 bước xác nhận) ---
  Future<void> _showDeleteAccountDialog() async {
    final l = AppLocalizations.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.profileDeleteTitle),
        content: Text(l.profileDeleteContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.commonCancel)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.profileDeletePermanently, style: const TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    showDialog(context: context, barrierDismissible: false, builder: (_) => const Center(child: CircularProgressIndicator()));
    final res = await ApiService().deleteAccount();
    if (!mounted) return;
    Navigator.pop(context); // đóng loading
    if (res['success'] == true) {
      await ref.read(authProvider.notifier).logout();
    } else {
      AppToast.show(
        context,
        message: res['message'] ?? l.profileDeleteFailed,
        type: AppToastType.error,
      );
    }
  }

  void _showChangePasswordDialog(bool isDark, ThemeData theme) {
    final l = AppLocalizations.of(context);
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    bool isSaving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.profileChangePwTitle,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: oldPasswordController,
                obscureText: true,
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(
                  labelText: l.profileCurrentPassword,
                  prefixIcon: const Icon(LucideIcons.lock, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: newPasswordController,
                obscureText: true,
                style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                decoration: InputDecoration(
                  labelText: l.profileNewPassword,
                  prefixIcon: const Icon(LucideIcons.keyRound, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 24),
              PurpleGradientButton(
                height: 52,
                onPressed: isSaving
                    ? () {}
                    : () async {
                        final oldP = oldPasswordController.text;
                        final newP = newPasswordController.text;

                        if (oldP.isEmpty || newP.isEmpty) {
                          AppToast.show(
                            context,
                            message: l.profilePwValidateEmpty,
                            type: AppToastType.warning,
                          );
                          return;
                        }

                        setDialogState(() => isSaving = true);
                        final user = ref.read(authProvider).userData;
                        final userId = user?['id'] ?? user?['_id'] ?? '';
                        final apiService = ApiService();
                        
                        try {
                          final res = await apiService.changePassword(
                            userId: userId,
                            oldPassword: oldP,
                            newPassword: newP,
                          );
                          setDialogState(() => isSaving = false);
                          
                          if (res['success'] == true) {
                            Navigator.pop(context);
                            AppToast.show(
                              context,
                              message: l.profileChangePwSuccess,
                              type: AppToastType.success,
                            );
                          } else {
                            AppToast.show(
                              context,
                              message: l.profileChangePwFailed(res['message'] ?? l.commonUnknown),
                              type: AppToastType.error,
                            );
                          }
                        } catch (e) {
                          setDialogState(() => isSaving = false);
                          AppToast.show(
                            context,
                            message: l.profileConnectionError(e),
                            type: AppToastType.error,
                          );
                        }
                      },
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(l.profileChangePassword, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFeedbackDialog(bool isDark, ThemeData theme) {
    final l = AppLocalizations.of(context);
    final feedbackController = TextEditingController();
    bool isSaving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          // Sheet "liquid glass": nền trong suốt + blur thay vì màu đục phẳng.
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Container(
              decoration: BoxDecoration(
                color: (isDark ? const Color(0xFF2B2D31) : Colors.white).withOpacity(0.82),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                border: Border.all(color: (isDark ? Colors.white : Colors.black).withOpacity(0.08)),
              ),
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                left: 24,
                right: 24,
                top: 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40, height: 5,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(color: isDark ? Colors.grey[700] : Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(isDark ? 0.2 : 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(LucideIcons.squarePen, color: AppTheme.primary, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l.profileFeedbackTitle,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.profileFeedbackSubtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? const Color(0xFF949BA4) : Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: feedbackController,
                    maxLines: 4,
                    style: TextStyle(color: isDark ? const Color(0xFFF2F3F5) : Colors.black87),
                    decoration: InputDecoration(
                      hintText: l.profileFeedbackHint,
                      hintStyle: TextStyle(color: isDark ? const Color(0xFF949BA4) : Colors.grey[500]),
                      filled: true,
                      fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
                      contentPadding: const EdgeInsets.all(16),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 24),
                  PurpleGradientButton(
                    height: 52,
                    onPressed: isSaving
                        ? () {}
                        : () async {
                            final text = feedbackController.text.trim();
                            if (text.isEmpty) {
                              AppToast.show(
                                context,
                                message: l.profileFeedbackValidateEmpty,
                                type: AppToastType.warning,
                              );
                              return;
                            }

                            setDialogState(() => isSaving = true);
                            final apiService = ApiService();
                            final res = await apiService.submitFeedback(content: text);
                            setDialogState(() => isSaving = false);

                            if (mounted) {
                              Navigator.pop(context);
                              if (res['success'] == true) {
                                AppToast.show(
                                  context,
                                  message: res['message'] ?? l.profileFeedbackThanks,
                                  type: AppToastType.success,
                                );
                              } else {
                                AppToast.show(
                                  context,
                                  message: l.profileFeedbackFailed(res['message'] ?? l.commonUnknownReason),
                                  type: AppToastType.error,
                                );
                              }
                            }
                          },
                    child: isSaving
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(l.profileFeedbackSubmit, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Nút chuyển ngôn ngữ nhanh VI | EN (segmented control nhỏ) đặt ở mục Cá nhân.
class _LanguageToggle extends StatelessWidget {
  final bool isEnglish;
  final ValueChanged<bool> onChanged;

  const _LanguageToggle({required this.isEnglish, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _segment(context, label: 'VI', selected: !isEnglish, onTap: () => onChanged(false), isDark: isDark),
          _segment(context, label: 'EN', selected: isEnglish, onTap: () => onChanged(true), isDark: isDark),
        ],
      ),
    );
  }

  Widget _segment(BuildContext context,
      {required String label, required bool selected, required VoidCallback onTap, required bool isDark}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: selected ? Colors.white : (isDark ? const Color(0xFF949BA4) : Colors.grey[600]),
          ),
        ),
      ),
    );
  }
}
