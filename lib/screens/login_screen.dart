// ============================================================
// 📄 FILE: Màn hình ĐĂNG NHẬP (email + Google)
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../l10n/app_localizations.dart';
import '../services/api_service.dart';
import '../theme.dart';
import '../utils/responsive.dart';
import 'register_screen.dart';
import 'main_screen.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_toast.dart';
import '../widgets/animated_icon_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  // Cấu hình GoogleSignIn - Pass clientId trực tiếp để tránh lỗi invalid_client
  final dynamic _googleSignIn = GoogleSignIn(
    // BẠN CẦN THAY CHUỖI NÀY BẰNG CLIENT ID THẬT CỦA BẠN TRÊN GOOGLE CLOUD
    clientId: '457112627312-8hv3dglmk2eulk8ahl1ib3sg0hor1c1s.apps.googleusercontent.com',
    scopes: [
      'email',
      'https://www.googleapis.com/auth/fitness.activity.read',
      'https://www.googleapis.com/auth/fitness.body.read',
    ],
  );

  // ============================================================
  // 🔹 CHỨC NĂNG: Đăng nhập bằng Google (+ xin quyền Google Fit)
  // ============================================================
  Future<void> _handleGoogleSignIn() async {
    try {
      setState(() => _isLoading = true);
      // Thử đăng nhập im lặng trước (dùng lại phiên Google đã cấp quyền
      // trước đó) để không phải bắt người dùng xác thực lại/2FA mỗi lần;
      // chỉ hiện popup chọn tài khoản đầy đủ khi chưa có phiên nào.
      dynamic googleUser = await _googleSignIn.signInSilently().catchError((_) => null);
      googleUser ??= await _googleSignIn.signIn();
      if (googleUser == null) {
        setState(() => _isLoading = false);
        return;
      }
      final dynamic googleAuth = await googleUser.authentication;
      final response = await _apiService.loginUser(
        email: googleUser.email,
        password: 'GOOGLE_AUTH_EXTERNAL', 
      );
      if (response["success"] == true) {
        // Đồng bộ Google Fit chỉ là bước tiện ích đi kèm — nếu nó lỗi (hết hạn
        // quyền, token không đủ scope, Google Fit API tạm trục trặc...) thì
        // KHÔNG được chặn việc đăng nhập; người dùng vẫn vào app bình thường
        // và có thể đồng bộ lại thủ công sau trong mục Cá nhân.
        try {
          await _apiService.syncGoogleFit(
            userId: response["user"]["id"] ?? response["user"]["_id"],
            accessToken: googleAuth.accessToken ?? googleAuth.idToken,
          );
        } catch (syncError) {
          print('Google Fit sync error (bo qua, khong chan dang nhap): $syncError');
        }
        if (mounted) {
          await ref.read(authProvider.notifier).loginWithGoogle(response["user"], response["token"]);
        }
      }
      setState(() => _isLoading = false);
    } catch (error) {
      setState(() => _isLoading = false);
      print('Google Sign-In Error Detail: $error');
      AppToast.show(
        context,
        message: AppLocalizations.of(context).loginGoogleError(error),
        type: AppToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            // Nền tím nhạt đồng bộ với hero gradient dùng ở Trang chủ (trước đây
            // là gradient xanh ngọc/xanh dương không liên quan gì tới tông tím
            // chủ đạo của app — có lẽ sót lại từ bản nháp trước).
            decoration: const BoxDecoration(
              gradient: AppTheme.heroGradientLight,
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Responsive(
                mobile: _buildLoginCard(context, isMobile: true),
                tablet: _buildLoginCard(context, maxWidth: 450, isMobile: false),
                desktop: _buildLoginCard(context, maxWidth: 450, isMobile: false),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginCard(BuildContext context, {double? maxWidth, required bool isMobile}) {
    final l = AppLocalizations.of(context);
    return Container(
      constraints: maxWidth != null ? BoxConstraints(maxWidth: maxWidth) : null,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/logo/logo.png', width: 84, height: 84),
            const SizedBox(height: 16),
            const Text(
              'HealthAI',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 32),
            _buildTextField(
              controller: _emailController,
              label: 'Email',
              icon: LucideIcons.mail,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _passwordController,
              label: l.loginPassword,
              icon: LucideIcons.lock,
              isPassword: true,
              obscureText: _obscurePassword,
              onTogglePassword: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _showForgotPasswordDialog,
                child: Text(l.loginForgotPassword, style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(height: 12),
            _isLoading
                ? const CircularProgressIndicator()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: _login,
                          child: Text(l.loginSignIn, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text(l.loginOr, style: const TextStyle(color: Colors.grey, fontSize: 12))),
                          const Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      SizedBox(
                        height: 50,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            side: BorderSide(color: Colors.grey.shade300),
                            backgroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                          ),
                          onPressed: _handleGoogleSignIn,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const FaIcon(FontAwesomeIcons.google, color: Colors.red, size: 20),
                              const SizedBox(width: 12),
                              Flexible(
                                child: Text(
                                  l.loginContinueGoogle,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l.loginNewUser, style: TextStyle(color: Colors.grey[600])),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                  child: Text(l.loginRegisterNow, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onTogglePassword,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      // Thẻ đăng nhập luôn nền sáng nên ép chữ màu tối để không bị "tàng hình" ở Dark Mode
      style: const TextStyle(color: Colors.black87),
      cursorColor: AppTheme.primary,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey.shade600),
        floatingLabelStyle: const TextStyle(color: AppTheme.primary),
        prefixIcon: Icon(icon, color: AppTheme.primary.withOpacity(0.7)),
        suffixIcon: isPassword
            ? AnimatedIconButton(
                icon: obscureText ? LucideIcons.eyeOff : LucideIcons.eye,
                color: Colors.grey,
                onPressed: onTogglePassword,
              )
            : null,
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
      ),
    );
  }

  // --- Luồng quên mật khẩu bằng OTP email ---
  // ============================================================
  // 🔹 CHỨC NĂNG: Quên mật khẩu (gửi OTP)
  // ============================================================
  Future<void> _showForgotPasswordDialog() async {
    final emailController = TextEditingController(text: _emailController.text.trim());
    final otpController = TextEditingController();
    final newPassController = TextEditingController();
    bool otpSent = false;
    bool busy = false;
    final l = AppLocalizations.of(context);

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(otpSent ? l.loginResetPwTitle : l.loginForgotPwTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!otpSent) ...[
                  Text(l.loginForgotPwDesc,
                      style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(LucideIcons.mail)),
                  ),
                ] else ...[
                  Text(l.loginOtpSentDesc(emailController.text),
                      style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: InputDecoration(labelText: l.loginOtpLabel, prefixIcon: const Icon(LucideIcons.hash)),
                  ),
                  TextField(
                    controller: newPassController,
                    obscureText: true,
                    decoration: InputDecoration(labelText: l.loginNewPassword, prefixIcon: const Icon(LucideIcons.lock)),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.commonClose)),
            ElevatedButton(
              onPressed: busy
                  ? null
                  : () async {
                      setDialogState(() => busy = true);
                      if (!otpSent) {
                        final res = await _apiService.forgotPassword(emailController.text.trim());
                        setDialogState(() {
                          busy = false;
                          otpSent = res['success'] == true;
                        });
                        if (mounted) {
                          AppToast.show(
                            context,
                            message: res['message'] ?? '',
                            type: res['success'] == true ? AppToastType.success : AppToastType.error,
                          );
                        }
                      } else {
                        final res = await _apiService.resetPassword(
                          email: emailController.text.trim(),
                          otp: otpController.text.trim(),
                          newPassword: newPassController.text,
                        );
                        setDialogState(() => busy = false);
                        if (res['success'] == true) {
                          if (mounted) Navigator.pop(ctx);
                        }
                        if (mounted) {
                          AppToast.show(
                            context,
                            message: res['message'] ?? '',
                            type: res['success'] == true ? AppToastType.success : AppToastType.error,
                          );
                        }
                      }
                    },
              child: busy
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(otpSent ? l.loginReset : l.loginSendOtp),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // 🔹 CHỨC NĂNG: Đăng nhập bằng email/mật khẩu
  // ============================================================
  Future<void> _login() async {
    setState(() => _isLoading = true);
    final response = await ref.read(authProvider.notifier).login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );
    setState(() => _isLoading = false);
    if (response["success"] == true) {
      // Riverpod automatically handles switching home to MainScreen, no Navigator.push needed!
    } else {
      AppToast.show(context, message: response["message"] ?? AppLocalizations.of(context).loginLoginError, type: AppToastType.error);
    }
  }
}
