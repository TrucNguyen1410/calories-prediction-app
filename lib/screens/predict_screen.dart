// ============================================================
// 📄 FILE: Màn hình DỰ ĐOÁN CALO (ML)
// ============================================================

import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/workout.dart';
import '../services/api_service.dart';
import '../utils/responsive.dart';
import '../utils/health_calc.dart';
import '../theme.dart';
import 'history_screen.dart';
import '../widgets/app_toast.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class PredictScreen extends StatefulWidget {
  const PredictScreen({Key? key}) : super(key: key);

  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen> {
  final _formKey = GlobalKey<FormState>();
  final ApiService _apiService = ApiService();

  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();

  final List<String> _activities = ["Gym", "Chạy bộ", "Đạp xe", "Bơi lội", "Yoga", "Leo núi", "Đi bộ nhanh"];
  String? _selectedActivity;

  // Mô hình ML không có đặc trưng "loại hoạt động" (chỉ có Age/Weight/Height/
  // Duration/Avg_BPM) nên % nhịp tim tối đa ước lượng theo cường độ môn thể
  // thao là yếu tố DUY NHẤT giúp phân biệt calo giữa các môn khác nhau ở cùng
  // thời lượng — trước đây cố định 70% cho mọi hoạt động nên vd "Đạp xe 15
  // phút" và "Gym 15 phút" luôn ra đúng 1 con số giống hệt nhau.
  static const Map<String, double> _intensityFactors = {
    "Gym": 0.85,
    "Chạy bộ": 0.85,
    "Leo núi": 0.85,
    "Đạp xe": 0.68,
    "Bơi lội": 0.68,
    "Đi bộ nhanh": 0.68,
    "Yoga": 0.55,
  };
  double? _predictedCalories;
  bool _isLoading = false;
  bool _prefilledFromProfile = false;

  @override
  void initState() {
    super.initState();
    _prefillFromProfile();
  }

  // Tự động điền cân nặng/chiều cao/tuổi từ hồ sơ người dùng để đỡ phải nhập tay
  // ============================================================
  // 🔹 CHỨC NĂNG: Lấy sẵn chỉ số cơ thể từ hồ sơ
  // ============================================================
  Future<void> _prefillFromProfile() async {
    final user = await _apiService.getUserData();
    if (user == null || !mounted) return;

    final weight = (user['weight'] ?? 0).toDouble();
    final height = (user['height'] ?? 0).toDouble();
    final age = HealthCalc.ageFromDob(user['dob']);

    setState(() {
      if (weight > 0) _weightController.text = weight.toStringAsFixed(weight % 1 == 0 ? 0 : 1);
      if (height > 0) _heightController.text = height.toStringAsFixed(0);
      _ageController.text = age.toString();
      _prefilledFromProfile = weight > 0 || height > 0;
    });
  }

  // ============================================================
  // 🔹 CHỨC NĂNG: Gọi API dự đoán calo (model ML)
  // ============================================================
  Future<void> _predictCalories() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final age = int.tryParse(_ageController.text) ?? 25;
    // Ước lượng nhịp tim trung bình khi tập theo % nhịp tim tối đa (220 - tuổi)
    // để người dùng không phải tự nhập chỉ số khó biết này — % thay đổi theo
    // cường độ môn thể thao đã chọn (xem _intensityFactors).
    final intensityFactor = _intensityFactors[_selectedActivity] ?? 0.70;
    final estimatedHeartRate = ((220 - age) * intensityFactor).round().clamp(60, 200);

    final workout = Workout(
      activityType: _selectedActivity ?? "Không xác định",
      weight: double.tryParse(_weightController.text) ?? 0,
      height: double.tryParse(_heightController.text) ?? 0,
      age: age,
      duration: int.tryParse(_durationController.text) ?? 0,
      heartRate: estimatedHeartRate,
      calories: 0,
      date: DateTime.now().toIso8601String(),
    );

    final result = await _apiService.predictCalories(workout);
    setState(() {
      _isLoading = false;
      _predictedCalories = result;
    });

    if (result == null) {
      AppToast.show(context, message: AppLocalizations.of(context).predictFailed, type: AppToastType.error);
    }
  }

  /// Nhãn hiển thị cho từng loại bài tập (giá trị gốc tiếng Việt vẫn giữ nguyên
  /// để gửi API / tra cứu _intensityFactors; chỉ phần hiển thị được dịch).
  String _activityLabel(AppLocalizations l, String a) {
    switch (a) {
      case "Gym":
        return l.predictActivityGym;
      case "Chạy bộ":
        return l.predictActivityRunning;
      case "Đạp xe":
        return l.predictActivityCycling;
      case "Bơi lội":
        return l.predictActivitySwimming;
      case "Yoga":
        return l.predictActivityYoga;
      case "Leo núi":
        return l.predictActivityClimbing;
      case "Đi bộ nhanh":
        return l.predictActivityBriskWalk;
      default:
        return a;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.predictTitle),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 900),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildHeader(),
                  if (_prefilledFromProfile) ...[
                    const SizedBox(height: 12),
                    _buildPrefillNote(),
                  ],
                  const SizedBox(height: 32),
                  Responsive(
                    mobile: _buildFormLayout(isMobile: true),
                    tablet: _buildFormLayout(isMobile: false),
                    desktop: _buildFormLayout(isMobile: false),
                  ),
                  const SizedBox(height: 32),
                  _buildPredictButton(),
                  if (_predictedCalories != null) _buildResultCard(),
                  const SizedBox(height: 24),
                  _buildHistoryButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppTheme.primary,
            child: Icon(LucideIcons.trendingUp, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.predictHeaderTitle, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18)),
                Text(l.predictHeaderSubtitle, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrefillNote() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(isDark ? 0.12 : 0.07),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.checkCircle2, color: Colors.green, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppLocalizations.of(context).predictPrefillNote,
              style: const TextStyle(fontSize: 12, color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormLayout({required bool isMobile}) {
    final l = AppLocalizations.of(context);
    final fields = [
      _buildDropdown(),
      _buildTextField(l.predictWeightKg, _weightController, LucideIcons.scale),
      _buildTextField(l.predictHeightCm, _heightController, LucideIcons.ruler),
      _buildTextField(l.predictAge, _ageController, LucideIcons.user),
      _buildTextField(l.predictDurationMin, _durationController, LucideIcons.timer),
    ];

    if (isMobile) {
      return Column(children: fields.expand((f) => [f, const SizedBox(height: 16)]).toList());
    } else {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 4,
        children: fields,
      );
    }
  }

  Widget _buildDropdown() {
    final l = AppLocalizations.of(context);
    return DropdownButtonFormField<String>(
      value: _selectedActivity,
      items: _activities.map((a) => DropdownMenuItem(value: a, child: Text(_activityLabel(l, a)))).toList(),
      onChanged: (val) => setState(() => _selectedActivity = val),
      decoration: InputDecoration(labelText: l.predictActivityType, prefixIcon: const Icon(LucideIcons.dumbbell)),
      validator: (val) => val == null ? l.predictRequired : null,
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon) {
    final l = AppLocalizations.of(context);
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
      validator: (val) => val == null || val.isEmpty ? l.predictRequired : null,
    );
  }

  Widget _buildPredictButton() {
    return _isLoading
        ? const CircularProgressIndicator()
        : ElevatedButton(
            onPressed: _predictCalories,
            child: Text(AppLocalizations.of(context).predictCalculate),
          );
  }

  Widget _buildResultCard() {
    return Container(
      margin: const EdgeInsets.only(top: 32),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
        border: Border.all(color: AppTheme.primary.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Text(AppLocalizations.of(context).predictResultLabel, style: const TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 16),
          Text(
            '${_predictedCalories!.toStringAsFixed(1)} kcal',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(color: AppTheme.primary),
          ),
          const SizedBox(height: 8),
          Text(AppLocalizations.of(context).predictResultCaption, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildHistoryButton() {
    return OutlinedButton.icon(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())),
      icon: const Icon(LucideIcons.history),
      label: Text(AppLocalizations.of(context).predictViewHistory),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
