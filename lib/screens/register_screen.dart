import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../theme.dart';
import '../services/api_service.dart';
import '../utils/responsive.dart';
import '../widgets/app_toast.dart';
import '../widgets/animated_icon_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final ApiService _apiService = ApiService();

  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final birthDateController = TextEditingController();

  String? selectedGender;
  bool _loading = false;
  bool _hidePassword = true;
  bool _hideConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Responsive(
        mobile: _buildRegisterForm(context, widthFactor: 0.9, isMobile: true),
        tablet: _buildRegisterForm(context, maxWidth: 500, isMobile: false),
        desktop: _buildRegisterForm(context, maxWidth: 500, isMobile: false),
      ),
    );
  }

  Widget _buildRegisterForm(BuildContext context, {double? widthFactor, double? maxWidth, required bool isMobile}) {
    final l = AppLocalizations.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(LucideIcons.userPlus, size: 70, color: AppTheme.primary),
            const SizedBox(height: 16),
            
            Text(
              l.registerTitle,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: isMobile ? 24 : 32,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.registerSubtitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            Container(
              width: widthFactor != null ? MediaQuery.of(context).size.width * widthFactor : null,
              constraints: maxWidth != null ? BoxConstraints(maxWidth: maxWidth) : null,
              child: Card(
                elevation: isMobile ? 1 : 4,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildTextField(l.registerFullName, nameController, LucideIcons.user),
                        const SizedBox(height: 16),

                        _buildTextField("Email", emailController, LucideIcons.mail, keyboard: TextInputType.emailAddress),
                        const SizedBox(height: 16),

                        // Layout Ngày sinh & Giới tính linh hoạt
                        isMobile 
                        ? Column(
                            children: [
                              _buildDatePicker(context),
                              const SizedBox(height: 16),
                              _buildGenderDropdown(),
                            ],
                          )
                        : Row(
                            children: [
                              Expanded(child: _buildDatePicker(context)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildGenderDropdown()),
                            ],
                          ),
                        const SizedBox(height: 16),

                        _buildPasswordField(l.loginPassword, passwordController, _hidePassword, () { setState(() => _hidePassword = !_hidePassword); }),
                        const SizedBox(height: 16),

                        _buildPasswordField(l.registerConfirmPassword, confirmPasswordController, _hideConfirm, () { setState(() => _hideConfirm = !_hideConfirm); }),
                        const SizedBox(height: 32),

                        _loading 
                          ? const Center(child: CircularProgressIndicator()) 
                          : ElevatedButton(
                              onPressed: _onRegister,
                              child: Text(l.registerSubmit),
                            ),

                        const SizedBox(height: 16),

                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(l.registerHaveAccount),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    final l = AppLocalizations.of(context);
    return TextFormField(
      controller: birthDateController,
      readOnly: true,
      decoration: InputDecoration(
        labelText: l.registerBirthDate,
        prefixIcon: const Icon(LucideIcons.calendar),
      ),
      onTap: () async {
        DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime(2000),
          firstDate: DateTime(1950),
          lastDate: DateTime.now(),
        );
        if (picked != null) {
          birthDateController.text = "${picked.day}/${picked.month}/${picked.year}";
        }
      },
      validator: (val) => val == null || val.isEmpty ? AppLocalizations.of(context).registerBirthDateRequired : null,
    );
  }

  Widget _buildGenderDropdown() {
    final l = AppLocalizations.of(context);
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: l.profileGender,
        prefixIcon: const Icon(LucideIcons.users),
      ),
      value: selectedGender,
      items: [
        DropdownMenuItem(value: "Nam", child: Text(l.profileGenderMale)),
        DropdownMenuItem(value: "Nữ", child: Text(l.profileGenderFemale)),
      ],
      onChanged: (val) => setState(() => selectedGender = val),
      validator: (val) => val == null ? l.registerGenderRequired : null,
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon,
      {TextInputType keyboard = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      validator: (val) => val == null || val.isEmpty ? AppLocalizations.of(context).registerFieldRequired(label) : null,
    );
  }

  Widget _buildPasswordField(
      String label, TextEditingController controller, bool hide, VoidCallback toggle) {
    return TextFormField(
      controller: controller,
      obscureText: hide,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(LucideIcons.lock),
        suffixIcon: AnimatedIconButton(
          icon: hide ? LucideIcons.eyeOff : LucideIcons.eye,
          onPressed: toggle,
        ),
      ),
      validator: (val) => val == null || val.isEmpty ? AppLocalizations.of(context).registerFieldRequired(label) : null,
    );
  }

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;
    if (passwordController.text != confirmPasswordController.text) {
      AppToast.show(context, message: AppLocalizations.of(context).registerPasswordMismatch, type: AppToastType.warning);
      return;
    }

    setState(() => _loading = true);

    final result = await _apiService.registerUser(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      gender: selectedGender!,
      birthdate: birthDateController.text,
    );

    setState(() => _loading = false);

    if (result["success"] == true) {
      AppToast.show(context, message: AppLocalizations.of(context).registerSuccess, type: AppToastType.success);
      Navigator.pop(context);
    } else {
      AppToast.show(context, message: result["message"] ?? AppLocalizations.of(context).registerUnknownError, type: AppToastType.error);
    }
  }
}
