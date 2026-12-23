// ============================================================
// 📄 FILE: Màn hình THỰC ĐƠN & GHI BỮA ĂN
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../theme.dart';
import '../providers/health_provider.dart';
import '../services/api_service.dart';
import '../utils/meal_time.dart';
import '../widgets/app_toast.dart';
import '../l10n/app_localizations.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  int _activeSegment = 0; // 0: Hôm nay, 1: Tuần này
  final ApiService _apiService = ApiService();
  // Tác vụ AI này thường mất vài giây; nút trước đây không khóa/không hiện
  // trạng thái xuyên suốt nên trông như "bấm không ăn" trong lúc chờ.
  bool _isRegeneratingMeals = false;

  @override
  void initState() {
    super.initState();
    // Tự động load plan nếu chưa có
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(healthProvider.notifier).loadPlan();
    });
  }

  List<dynamic> _getTodaysMeals(HealthState healthState) {
    if (healthState.currentPlan == null) return [];
    
    final weeklyPlan = (healthState.currentPlan!['weeklyPlan'] ?? healthState.currentPlan!['meal_plan']) as List<dynamic>?;
    if (weeklyPlan == null || weeklyPlan.isEmpty) return [];

    // Lấy ngày hiện tại: 1 -> Thứ 2, 7 -> Chủ nhật
    final weekday = DateTime.now().weekday;
    
    // Bộ từ điển mapping toàn diện cho mọi định dạng AI có thể sinh ra
    final Map<int, List<String>> weekdayNames = {
      1: ['T2', 'THỨ 2', 'THỨ HAI', 'MONDAY'],
      2: ['T3', 'THỨ 3', 'THỨ BA', 'TUESDAY'],
      3: ['T4', 'THỨ 4', 'THỨ TƯ', 'WEDNESDAY'],
      4: ['T5', 'THỨ 5', 'THỨ NĂM', 'THURSDAY'],
      5: ['T6', 'THỨ 6', 'THỨ SÁU', 'FRIDAY'],
      6: ['T7', 'THỨ 7', 'THỨ BẢY', 'SATURDAY'],
      7: ['CN', 'CHỦ NHẬT', 'SUNDAY'],
    };
    
    final validNames = weekdayNames[weekday] ?? [];

    // Tìm ngày hôm nay trong kế hoạch
    dynamic todayPlan = weeklyPlan.firstWhere(
      (plan) {
        final planDay = plan['day']?.toString().toUpperCase().trim() ?? '';
        return validNames.any((name) => planDay == name || planDay.contains(name));
      },
      orElse: () => null,
    );

    // ✅ FALLBACK: Nếu không match được, lấy ngày đầu tiên trong danh sách
    // (AI có thể bắt đầu từ T2 nhưng hôm nay là T5 -> vẫn hiển thị thay vì trống)
    todayPlan ??= weeklyPlan.first;

    final meals = todayPlan['meals'];
    if (meals == null) return [];
    return meals as List<dynamic>;
  }

  @override
  Widget build(BuildContext context) {
    final healthState = ref.watch(healthProvider);
    final l = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          MediaQuery.of(context).size.width < 600 ? 16 : 24,
          20,
          MediaQuery.of(context).size.width < 600 ? 16 : 24,
          // Đệm dưới để không bị thanh nav liquid glass nổi che (MainScreen dùng extendBody).
          20 + 96,
        ),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAISuggestionBanner(healthState),
                const SizedBox(height: 12),
                // Đặt ngay dưới banner cho dễ thấy — trước đây chỉ có nút nổi
                // (FAB) góc dưới-phải, hay bị bong bóng chat AI nổi đè khuất.
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: PurpleGradientButton(
                    onPressed: () => _showAIChatbotDialog(healthState),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(LucideIcons.sparkles, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text(l.menuGenerate7DayWithAI, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildDisclaimer(),
                const SizedBox(height: 24),
                _buildSegmentedControl(),
                const SizedBox(height: 20),
                _activeSegment == 0
                  ? _buildDailyListSection(healthState)
                  : _buildWeeklyListSection(healthState),
              ],
            ),
          ),
        ),
      ),
      // Nút FAB nổi trước đây đã bỏ — thay bằng nút "Tạo thực đơn 7 ngày bằng
      // AI" ngay dưới banner ở trên (dễ thấy hơn, tránh bị bong bóng chat AI
      // nổi ở góc dưới-phải đè khuất).
    );
  }

  Widget _buildAISuggestionBanner(HealthState healthState) {
    final l = AppLocalizations.of(context);
    double bmi = 0.0;
    if (healthState.userData != null) {
      double h = (healthState.userData!['height'] ?? 0).toDouble();
      double w = (healthState.userData!['weight'] ?? 0).toDouble();
      if (h > 0 && w > 0) {
        bmi = w / ((h / 100) * (h / 100));
      }
    }

    String advice = l.menuBannerBmiAdvice(bmi.toStringAsFixed(1));
    if (healthState.currentPlan != null && healthState.currentPlan!['advice'] != null) {
       advice = healthState.currentPlan!['advice'];
    } else if (bmi == 0) {
       advice = l.menuBannerNoPlanAdvice;
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        // Dùng đúng gradient tím chủ đạo của app (giống nút "Tạo thực đơn AI",
        // "Phân tích tuần bằng AI"...) thay vì nền xanh navy/đen riêng biệt
        // trước đây, lệch hẳn khỏi tông trắng + tím xuyên suốt ứng dụng.
        gradient: const LinearGradient(
          colors: [Color(0xFF8A2BE2), Color(0xFF4B0082)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8A2BE2).withOpacity(0.3),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(LucideIcons.sparkles, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.menuBannerTitle,
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.5),
                ),
                const SizedBox(height: 4),
                Text(
                  advice,
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 🔹 CHỨC NĂNG: Câu miễn trừ an toàn thực đơn (disclaimer)
  // ============================================================
  Widget _buildDisclaimer() {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(isDark ? 0.12 : 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 18, color: Colors.amber[800]),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l.healthPlanDisclaimer,
              style: TextStyle(
                color: isDark ? const Color(0xFFB5BAC1) : Colors.grey[700],
                fontSize: 12,
                fontStyle: FontStyle.italic,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl() {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2D31) : Colors.grey[200],
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _activeSegment = 0),
              child: Container(
                decoration: BoxDecoration(
                  color: _activeSegment == 0 ? AppTheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: Text(
                  l.menuToday,
                  style: TextStyle(
                    color: _activeSegment == 0 ? Colors.white : (isDark ? const Color(0xFFB5BAC1) : Colors.black54),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _activeSegment = 1),
              child: Container(
                decoration: BoxDecoration(
                  color: _activeSegment == 1 ? AppTheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: Text(
                  l.menuThisWeek,
                  style: TextStyle(
                    color: _activeSegment == 1 ? Colors.white : (isDark ? const Color(0xFFB5BAC1) : Colors.black54),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyListSection(HealthState healthState) {
    final l = AppLocalizations.of(context);
    final todaysMeals = _getTodaysMeals(healthState);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (todaysMeals.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              const Icon(LucideIcons.utensilsCrossed, color: Colors.grey, size: 48),
              const SizedBox(height: 16),
              Text(l.menuNoMealsToday, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(l.menuNoMealsTodayHint, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
      );
    }

    // Tính tổng calo từ các món trong thực đơn hôm nay (kế hoạch AI)
    final double planTotalCalories = todaysMeals.fold(0.0, (sum, meal) {
      return sum + ((meal['calories'] ?? 0) as num).toDouble();
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l.menuMealPlanTitle,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? const Color(0xFFF2F3F5) : Colors.black87
              )
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Text(
                l.menuPlanTotalKcal(planTotalCalories.toInt()),
                key: ValueKey<int>(planTotalCalories.toInt()),
                style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: _isRegeneratingMeals ? null : () => _regenerateRemainingMeals(healthState),
            icon: _isRegeneratingMeals
                ? const SizedBox(
                    width: 14, height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary),
                  )
                : const Icon(LucideIcons.refreshCw, size: 15, color: AppTheme.primary),
            label: Text(
              _isRegeneratingMeals ? l.menuRegeneratingMeals : l.menuRegenerateRemaining,
              style: TextStyle(color: AppTheme.primary.withOpacity(_isRegeneratingMeals ? 0.6 : 1), fontWeight: FontWeight.bold, fontSize: 12.5),
            ),
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4)),
          ),
        ),
        const SizedBox(height: 4),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: todaysMeals.length,
          itemBuilder: (context, index) {
            final meal = todaysMeals[index];
            return _buildMealCard(meal, healthState);
          },
        ),
      ],
    );
  }

  // Chỉ tính là "đã ăn" các bữa hôm nay đã có trong nhật ký thật (Meal),
  // không dựa vào Thực đơn AI — vì đó chỉ là gợi ý, chưa chắc đã ăn.
  // ============================================================
  // 🔹 CHỨC NĂNG: Tạo lại thực đơn cho các bữa còn lại
  // ============================================================
  Future<void> _regenerateRemainingMeals(HealthState healthState) async {
    final l = AppLocalizations.of(context);
    if (_isRegeneratingMeals) return;
    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    setState(() => _isRegeneratingMeals = true);
    try {
      final loggedToday = await _apiService.getMeals(todayStr);
      final eatenTypes = loggedToday
          .map((m) => normalizeMealTypeLabel(m['mealType']?.toString()))
          .toSet();

      const allTypes = ['Sáng', 'Trưa', 'Tối', 'Snack'];
      final remainingTypes = allTypes.where((t) => !eatenTypes.contains(t)).toList();

      if (remainingTypes.isEmpty) {
        AppToast.show(
          context,
          message: l.menuAllMealsLogged,
          type: AppToastType.warning,
        );
        return;
      }

      final targetDailyCalories = healthState.dailyCalorieTarget > 200 ? healthState.dailyCalorieTarget : 1200.0;
      final remainingCalories = (targetDailyCalories - healthState.todayIntake).clamp(200.0, targetDailyCalories).toDouble();

      AppToast.show(
        context,
        message: l.menuRegeneratingFor(remainingTypes.join(", ")),
        type: AppToastType.info,
      );

      final eatenSummary = loggedToday
          .map((m) => {'type': m['mealType'], 'name': m['name'], 'calories': m['calories']})
          .toList();

      await ref.read(healthProvider.notifier).regenerateRemainingMealsForToday(
            mealTypes: remainingTypes,
            remainingCalories: remainingCalories,
            eatenToday: eatenSummary,
          );

      AppToast.show(
        context,
        message: l.menuRegenerateSuccess,
        type: AppToastType.success,
      );
    } catch (e) {
      AppToast.show(context, message: l.menuRegenerateError(e.toString()), type: AppToastType.error);
    } finally {
      if (mounted) setState(() => _isRegeneratingMeals = false);
    }
  }

  Widget _buildWeeklyListSection(HealthState healthState) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (healthState.currentPlan == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              const Icon(LucideIcons.calendar, color: Colors.grey, size: 48),
              const SizedBox(height: 16),
              Text(l.menuNoWeeklyPlan, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              PurpleGradientButton(
                onPressed: () => _showAIChatbotDialog(healthState),
                width: 200,
                child: Text(l.menuCreateMenuNow, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      );
    }

    final mealPlanList = (healthState.currentPlan!['weeklyPlan'] ?? healthState.currentPlan!['meal_plan']) as List<dynamic>? ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.menuWeeklyPlanTitle,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? const Color(0xFFF2F3F5) : Colors.black87
          )
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: mealPlanList.length,
          itemBuilder: (context, index) {
            final plan = mealPlanList[index];
            final fallbackDay = index == 6 ? 'CN' : 'T${index + 2}';
            final dayName = plan['day']?.toString() ?? fallbackDay;
            
            // Lấy danh sách món ăn trong ngày này
            final List<dynamic> meals = plan['meals'] as List<dynamic>? ?? [];
            final double totalCal = (plan['totalCalories'] ?? plan['daily_calories'] ?? 0).toDouble();
            final String desc = plan['daily_desc'] ?? l.menuNutritionMenu;

            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2B2D31) : Colors.white,
                borderRadius: BorderRadius.circular(24),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Day Header Row
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppTheme.primary.withOpacity(0.15),
                        child: Text(
                          dayName.replaceAll('Thứ ', 'T'),
                          style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          desc,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
                          ),
                        ),
                      ),
                      Text(
                        '${totalCal.toInt()} kcal',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orangeAccent, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Divider(color: isDark ? const Color(0xFF35373C) : Colors.grey[200], height: 1),
                  const SizedBox(height: 8),
                  
                  // Render each meal inside this day card
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: meals.length,
                    itemBuilder: (context, mIndex) {
                      final meal = meals[mIndex];
                      
                      Color color = Colors.orangeAccent;
                      IconData icon = LucideIcons.sunrise;
                      String timeStr = "07:30 AM";
                      String mealTypeStr = meal['type']?.toString().toLowerCase() ?? '';

                      if (mealTypeStr.contains('trưa')) {
                        color = isDark ? Colors.lightBlueAccent : Colors.blueAccent;
                        icon = LucideIcons.sun;
                        timeStr = "12:15 PM";
                      } else if (mealTypeStr.contains('tối')) {
                        color = isDark ? const Color(0xFFBB86FC) : Colors.indigoAccent;
                        icon = LucideIcons.moon;
                        timeStr = "06:45 PM";
                      } else if (mealTypeStr.contains('phụ')) {
                        color = isDark ? Colors.lightGreenAccent : Colors.greenAccent;
                        icon = LucideIcons.leaf;
                        timeStr = "03:00 PM";
                      }

                      String macros = meal['carbs'] == null
                          ? l.menuMacrosUpdating
                          : l.menuMacros(meal['carbs'], meal['protein'], meal['fat']);

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Icon(icon, color: color, size: 18),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        meal['type'] ?? l.menuMealDefault,
                                        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        timeStr, 
                                        style: TextStyle(color: isDark ? const Color(0xFF949BA4) : Colors.grey, fontSize: 9, fontWeight: FontWeight.w500)
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    meal['name'] ?? l.menuDishDefault,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                      color: isDark ? const Color(0xFFF2F3F5) : Colors.black87,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (meal['servingSize'] != null && meal['servingSize'].toString().isNotEmpty) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      l.menuServingSize(meal['servingSize'].toString()),
                                      style: TextStyle(
                                        color: isDark ? const Color(0xFF949BA4) : Colors.grey[600],
                                        fontSize: 10,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                  Text(
                                    macros,
                                    style: TextStyle(color: isDark ? const Color(0xFFB5BAC1) : Colors.grey[500], fontSize: 10),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${meal['calories']} kcal',
                              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            const SizedBox(width: 12),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () => _showCustomMealDialog(
                                    mealType: meal['type'] ?? 'Bữa ăn',
                                    healthState: healthState,
                                    initialFoodName: meal['name'],
                                    dayName: dayName,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: isDark ? const Color(0xFF1E1F22) : Colors.grey[100],
                                      shape: BoxShape.circle,
                                      boxShadow: isDark
                                          ? [
                                              BoxShadow(
                                                color: const Color(0xFFBB86FC).withOpacity(0.4),
                                                blurRadius: 10,
                                                spreadRadius: 1,
                                              )
                                            ]
                                          : null,
                                    ),
                                    child: Icon(
                                      LucideIcons.pencil,
                                      size: 12,
                                      color: isDark ? const Color(0xFFBB86FC) : Colors.black54,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () async {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        backgroundColor: isDark ? const Color(0xFF1E1F22) : Colors.white,
                                        title: Text(l.menuDeleteDishTitle),
                                        content: Text(l.menuDeleteDishConfirmDay(meal['type']?.toString().toLowerCase() ?? '', dayName.toLowerCase())),
                                        actions: [
                                          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.commonCancel)),
                                          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l.commonDelete, style: const TextStyle(color: Colors.red))),
                                        ],
                                      ),
                                    );
                                    if (confirm == true) {
                                      await ref.read(healthProvider.notifier).removeMealFromPlan(
                                        mealType: meal['type'] ?? 'Bữa ăn',
                                        dayName: dayName,
                                      );
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: isDark ? const Color(0xFF1E1F22) : Colors.grey[100],
                                      shape: BoxShape.circle,
                                      boxShadow: isDark
                                          ? [
                                              BoxShadow(
                                                color: const Color(0xFFBB86FC).withOpacity(0.4),
                                                blurRadius: 10,
                                                spreadRadius: 1,
                                              )
                                            ]
                                          : null,
                                    ),
                                    child: Icon(
                                      LucideIcons.trash2,
                                      size: 12,
                                      color: isDark ? const Color(0xFFBB86FC) : Colors.redAccent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMealCard(Map<String, dynamic> meal, HealthState healthState) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color color = Colors.orangeAccent;
    IconData icon = LucideIcons.sunrise;
    String timeStr = "07:30 AM";
    String mealTypeStr = meal['type']?.toString().toLowerCase() ?? '';

    if (mealTypeStr.contains('trưa')) {
      color = isDark ? Colors.lightBlueAccent : Colors.blueAccent;
      icon = LucideIcons.sun;
      timeStr = "12:15 PM";
    } else if (mealTypeStr.contains('tối')) {
      color = isDark ? const Color(0xFFBB86FC) : Colors.indigoAccent;
      icon = LucideIcons.moon;
      timeStr = "06:45 PM";
    } else if (mealTypeStr.contains('phụ')) {
      color = isDark ? Colors.lightGreenAccent : Colors.greenAccent;
      icon = LucideIcons.leaf;
      timeStr = "03:00 PM";
    }

    String macros = meal['carbs'] == null
        ? l.menuMacrosUpdating
        : l.menuMacros(meal['carbs'], meal['protein'], meal['fat']);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2B2D31) : Colors.white,
        borderRadius: BorderRadius.circular(24),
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
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(meal['type'] ?? l.menuMealDefault, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(width: 8),
                    Text(timeStr, style: TextStyle(color: isDark ? const Color(0xFF949BA4) : Colors.grey, fontSize: 10, fontWeight: FontWeight.w500)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  meal['name'] ?? l.menuDishDefault,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isDark ? const Color(0xFFF2F3F5) : Colors.black87
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (meal['servingSize'] != null && meal['servingSize'].toString().isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    l.menuServingSize(meal['servingSize'].toString()),
                    style: TextStyle(
                      color: isDark ? const Color(0xFF949BA4) : Colors.grey[600],
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(macros, style: TextStyle(color: isDark ? const Color(0xFFB5BAC1) : Colors.grey[500], fontSize: 11, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${meal['calories']} kcal',
                style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => _showCustomMealDialog(
                      mealType: meal['type'] ?? 'Bữa ăn',
                      healthState: healthState,
                      initialFoodName: meal['name'],
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1F22) : Colors.grey[100],
                        shape: BoxShape.circle,
                        boxShadow: isDark
                            ? [
                                BoxShadow(
                                  color: const Color(0xFFBB86FC).withOpacity(0.4),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                )
                              ]
                            : null,
                      ),
                      child: Icon(LucideIcons.pencil, size: 14, color: isDark ? const Color(0xFFBB86FC) : Colors.black54),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () async {
                      final name = meal['name'] ?? 'Món ăn';
                      if (name == 'Chưa chọn món' || name.isEmpty) {
                        AppToast.show(
                          context,
                          message: l.menuSelectDishFirst,
                          type: AppToastType.warning,
                        );
                        return;
                      }

                      AppToast.show(
                        context,
                        message: l.menuLoggingMeal(name),
                        type: AppToastType.info,
                      );

                      try {
                        final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
                        final double calories = (meal['calories'] ?? 0).toDouble();
                        final String servingSize = meal['servingSize'] ?? '';
                        final String mealType = meal['type'] ?? 'Bữa ăn';

                        await _apiService.addMeal(
                          name: name,
                          calories: calories,
                          mealType: mealType,
                          date: todayStr,
                          servingSize: servingSize,
                          protein: (meal['protein'] ?? 0).toDouble(),
                          carbs: (meal['carbs'] ?? 0).toDouble(),
                          fat: (meal['fat'] ?? 0).toDouble(),
                          fiber: (meal['fiber'] ?? 0).toDouble(),
                          sugar: (meal['sugar'] ?? 0).toDouble(),
                          sodium: (meal['sodium'] ?? 0).toDouble(),
                        );

                        // Refresh state to update total calories
                        await ref.read(healthProvider.notifier).refreshAll();

                        AppToast.show(
                          context,
                          message: l.menuLoggedMeal(mealType.toLowerCase(), name),
                          type: AppToastType.success,
                        );
                      } catch (err) {
                        AppToast.show(
                          context,
                          message: l.menuLogMealError(err.toString()),
                          type: AppToastType.error,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1F22) : Colors.grey[100],
                        shape: BoxShape.circle,
                        boxShadow: isDark
                            ? [
                                BoxShadow(
                                  color: const Color(0xFFBB86FC).withOpacity(0.4),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                )
                              ]
                            : null,
                      ),
                      child: Icon(LucideIcons.plus, size: 14, color: isDark ? const Color(0xFFBB86FC) : Colors.black54),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: isDark ? const Color(0xFF1E1F22) : Colors.white,
                          title: Text(l.menuDeleteDishTitle),
                          content: Text(l.menuDeleteDishConfirm(meal['type']?.toString().toLowerCase() ?? '')),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.commonCancel)),
                            TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l.commonDelete, style: const TextStyle(color: Colors.red))),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        await ref.read(healthProvider.notifier).removeMealFromPlan(
                          mealType: meal['type'] ?? 'Bữa ăn',
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1F22) : Colors.grey[100],
                        shape: BoxShape.circle,
                        boxShadow: isDark
                            ? [
                                BoxShadow(
                                  color: const Color(0xFFBB86FC).withOpacity(0.4),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                )
                              ]
                            : null,
                      ),
                      child: Icon(LucideIcons.trash2, size: 14, color: isDark ? const Color(0xFFBB86FC) : Colors.redAccent),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- POPUP 'TÙY CHỈNH BỮA ĂN' (EDIT/ADD MODE WITH AI VERIFICATION) ---
  void _showCustomMealDialog({
    required String mealType,
    required HealthState healthState,
    String? initialFoodName,
    String? dayName,
  }) {
    final l = AppLocalizations.of(context);
    final foodController = TextEditingController(text: initialFoodName);
    bool isAnalyzing = false;
    bool isAnalyzed = false;
    bool showWarning = false;
    String warningMessage = '';
    String? validationErrorMessage;
    
    double estimatedCalories = 0.0;
    String detectedName = '';
    double carbs = 0.0;
    double protein = 0.0;
    double fat = 0.0;
    double fiber = 0.0;
    double sugar = 0.0;
    double sodium = 0.0;
    String macrosText = '';
    String servingSize = '';
    double multiplier = 1.0;

    double targetDailyCalories = healthState.dailyCalorieTarget;
    final double remainingCalories = targetDailyCalories - healthState.todayIntake;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          
          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1E1F22) : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            title: Row(
              children: [
                const Icon(LucideIcons.squarePen, color: AppTheme.primary, size: 24),
                const SizedBox(width: 10),
                Text(
                  l.menuCustomizeMealTitle,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? const Color(0xFFF2F3F5) : Colors.black87
                  )
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.menuChangeMealFor(mealType.toLowerCase()),
                  style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF949BA4) : Colors.black54),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: foodController,
                  maxLines: 3,
                  keyboardType: TextInputType.multiline,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                  decoration: InputDecoration(
                    hintText: l.menuEnterDishHint,
                    hintStyle: TextStyle(fontSize: 12, color: isDark ? Colors.grey[600] : Colors.grey[400]),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF2B2D31) : Colors.grey[50],
                  ),
                  onChanged: (val) {
                    if (validationErrorMessage != null || showWarning || isAnalyzed) {
                      setDialogState(() {
                        validationErrorMessage = null;
                        showWarning = false;
                        isAnalyzed = false;
                      });
                    }
                  },
                ),
                if (validationErrorMessage != null) ...[
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      validationErrorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
                if (isAnalyzing) ...[
                  const SizedBox(height: 16),
                  Center(
                    child: Column(
                      children: [
                        const CircularProgressIndicator(strokeWidth: 3, color: AppTheme.primary),
                        const SizedBox(height: 8),
                        Text(
                          l.menuAiAnalyzing,
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? const Color(0xFF949BA4) : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (showWarning) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.orangeAccent.withOpacity(isDark ? 0.12 : 0.07),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.alertTriangle, color: Colors.orangeAccent, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            warningMessage,
                            style: TextStyle(
                              color: isDark ? Colors.orangeAccent : Colors.orange[900],
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (isAnalyzed && !showWarning && validationErrorMessage == null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.greenAccent.withOpacity(isDark ? 0.12 : 0.07),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.checkCircle2, color: Colors.green, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l.menuAnalysisComplete(detectedName),
                                style: TextStyle(
                                  color: isDark ? Colors.greenAccent : Colors.green[900],
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l.menuActualServing,
                                    style: TextStyle(
                                      color: isDark ? const Color(0xFFB5BAC1) : Colors.black54,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  DropdownButton<double>(
                                    value: multiplier,
                                    dropdownColor: isDark ? const Color(0xFF1E1F22) : Colors.white,
                                    style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 11, fontWeight: FontWeight.bold),
                                    isDense: true,
                                    underline: Container(),
                                    items: [
                                      DropdownMenuItem(value: 0.5, child: Text(l.menuPortionHalf)),
                                      DropdownMenuItem(value: 1.0, child: Text(l.menuPortionStandard)),
                                      DropdownMenuItem(value: 1.5, child: Text(l.menuPortionMore)),
                                      DropdownMenuItem(value: 2.0, child: Text(l.menuPortionDouble)),
                                    ],
                                    onChanged: (val) {
                                      if (val != null) {
                                        setDialogState(() {
                                          multiplier = val;
                                        });
                                      }
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              if (servingSize.isNotEmpty) ...[
                                Text(
                                  l.menuOriginalServing(servingSize),
                                  style: TextStyle(
                                    color: isDark ? const Color(0xFF949BA4) : Colors.grey[700],
                                    fontSize: 11,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 4),
                              ],
                              Text(
                                l.menuEnergyKcal((estimatedCalories * multiplier).toInt()),
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black87,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                l.menuMacrosDecimal((carbs * multiplier).toStringAsFixed(1), (protein * multiplier).toStringAsFixed(1), (fat * multiplier).toStringAsFixed(1)),
                                style: TextStyle(
                                  color: isDark ? const Color(0xFF949BA4) : Colors.black54,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            actionsPadding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
            actions: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!isAnalyzing)
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppTheme.primary, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () async {
                        if (foodController.text.trim().isEmpty) return;

                        setDialogState(() {
                          isAnalyzing = true;
                          validationErrorMessage = null;
                          showWarning = false;
                          isAnalyzed = false;
                        });

                        try {
                          final result = await _apiService.analyzeFood(
                            text: foodController.text,
                            remainingCalories: remainingCalories,
                            todayIntake: healthState.todayIntake,
                            targetCalories: targetDailyCalories,
                          );

                          if (result != null && result.isNotEmpty) {
                            final bool isFood = result['isFood'] ?? true;

                            if (!isFood) {
                              setDialogState(() {
                                isAnalyzing = false;
                                validationErrorMessage = result['message'] ??
                                    l.menuNotValidFood;
                              });
                              return;
                            }

                            estimatedCalories = (result['estimatedCalories'] ?? result['calories'] ?? 0).toDouble();
                            detectedName = result['foodName'] ?? foodController.text;
                            carbs = (result['carbs'] ?? 0.0).toDouble();
                            protein = (result['protein'] ?? 0.0).toDouble();
                            fat = (result['fat'] ?? 0.0).toDouble();
                            fiber = (result['fiber'] ?? 0.0).toDouble();
                            sugar = (result['sugar'] ?? 0.0).toDouble();
                            sodium = (result['sodium'] ?? 0.0).toDouble();
                            servingSize = result['servingSize'] ?? '';
                            macrosText = result['macros'] ??
                                'Carb: ${carbs.toInt()}g • Protein: ${protein.toInt()}g • Fat: ${fat.toInt()}g';

                            final bool isReasonable = result['isReasonable'] ?? true;
                            final String warnMsg = result['warningMessage'] ?? '';

                            setDialogState(() {
                              isAnalyzing = false;
                              isAnalyzed = true;
                              if (!isReasonable && warnMsg.isNotEmpty) {
                                showWarning = true;
                                warningMessage = warnMsg;
                              }
                            });
                          } else {
                            setDialogState(() {
                              isAnalyzing = false;
                              validationErrorMessage = l.menuCannotAnalyze;
                            });
                          }
                        } catch (e) {
                          setDialogState(() {
                            isAnalyzing = false;
                            validationErrorMessage = l.menuCannotAnalyze;
                          });
                        }
                      },
                      child: Text(l.menuCheckWithAI, style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                    ),
                  if (isAnalyzed) ...[
                    const SizedBox(height: 12),
                    PurpleGradientButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        
                        AppToast.show(
                          context,
                          message: l.menuUpdatingSyncing,
                          type: AppToastType.info,
                        );

                        try {
                          final String finalServingSize = servingSize.isNotEmpty
                              ? (multiplier == 1.0 ? servingSize : '$servingSize (x$multiplier)')
                              : '';

                          // 1. Lưu đè món mới vào thực đơn (Plan)
                          await ref.read(healthProvider.notifier).updateMealInPlan(
                            mealType: mealType,
                            newName: detectedName,
                            newCalories: estimatedCalories * multiplier,
                            carbs: carbs * multiplier,
                            protein: protein * multiplier,
                            fat: fat * multiplier,
                            servingSize: finalServingSize,
                            dayName: dayName,
                          );

                          // 2. Lưu món ăn vào Database qua API để cập nhật tổng calo (chỉ khi là hôm nay)
                          final isToday = dayName == null || dayName == 'Hôm nay';
                          if (isToday) {
                            final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
                            await _apiService.addMeal(
                              name: detectedName,
                              calories: estimatedCalories * multiplier,
                              mealType: mealType,
                              date: todayStr,
                              servingSize: finalServingSize,
                              protein: protein * multiplier,
                              carbs: carbs * multiplier,
                              fat: fat * multiplier,
                              fiber: fiber * multiplier,
                              sugar: sugar * multiplier,
                              sodium: sodium * multiplier,
                            );
                          }

                          // 3. Ép ứng dụng tải lại dữ liệu mới nhất từ Server để đồng bộ hiển thị
                          await ref.read(healthProvider.notifier).refreshAll();

                          AppToast.show(
                            context,
                            message: l.menuSyncedMealUpdated(mealType.toLowerCase(), detectedName),
                            type: AppToastType.success,
                          );
                        } catch (err) {
                          AppToast.show(
                            context,
                            message: l.menuSyncError(err.toString()),
                            type: AppToastType.error,
                          );
                        }
                      },
                      child: Text(
                        showWarning ? l.commonConfirm : l.commonSave,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      l.commonCancel,
                      style: TextStyle(
                        color: isDark ? const Color(0xFF949BA4) : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  // --- OVERLAY POPUP CHATBOT 'TẠO THỰC ĐƠN AI' (CONTEXT-AWARE DIALOG FLOW) ---
  // ============================================================
  // 🔹 CHỨC NĂNG: Mở hộp thoại tạo thực đơn 7 ngày bằng AI
  // ============================================================
  void _showAIChatbotDialog(HealthState healthState) {
    final l = AppLocalizations.of(context);
    double bmi = 0.0;
    if (healthState.userData != null) {
      double h = (healthState.userData!['height'] ?? 0).toDouble();
      double w = (healthState.userData!['weight'] ?? 0).toDouble();
      if (h > 0 && w > 0) {
        bmi = w / ((h / 100) * (h / 100));
      }
    }
    final bmiText = bmi > 0 ? bmi.toStringAsFixed(1) : '--';

    final allergyController = TextEditingController();
    bool isGenerating = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          final textColor = isDark ? const Color(0xFFF2F3F5) : Colors.black87;
          final mutedColor = isDark ? const Color(0xFF949BA4) : Colors.grey[600];
          return Padding(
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
              Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(isDark ? 0.2 : 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(LucideIcons.sparkles, color: AppTheme.primary, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.menuAiAssistantTitle,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, letterSpacing: -0.3, color: textColor),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Thẻ phân tích hồ sơ — dạng nhãn/giá trị có cấu trúc thay vì
              // đoạn văn dạng bong bóng chat kèm icon robot như trước.
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.03),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: (isDark ? Colors.white : Colors.black).withOpacity(0.05)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.menuProfileAnalysis, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: mutedColor)),
                    const SizedBox(height: 10),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(l.menuCurrentBmi, style: TextStyle(fontSize: 13.5, color: textColor)),
                      Text(l.menuBmiBalanced(bmiText), style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                    ]),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(l.menuSuggestedGoal, style: TextStyle(fontSize: 13.5, color: textColor)),
                      Text(l.menuGoalMaintain, style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: textColor)),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l.menuAllergyPrompt,
                style: TextStyle(fontSize: 13, height: 1.5, color: mutedColor),
              ),
              const SizedBox(height: 14),

              TextField(
                controller: allergyController,
                style: TextStyle(color: textColor),
                decoration: InputDecoration(
                  hintText: l.menuAllergyHint,
                  hintStyle: TextStyle(fontSize: 12.5, color: mutedColor),
                  filled: true,
                  fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
                  contentPadding: const EdgeInsets.all(16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              if (isGenerating) ...[
                Center(
                  child: Column(
                    children: [
                      const CircularProgressIndicator(color: AppTheme.primary),
                      const SizedBox(height: 12),
                      Text(
                        l.menuDesigningPlan,
                        style: TextStyle(color: mutedColor, fontSize: 11.5, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

                PurpleGradientButton(
                  onPressed: isGenerating ? null : () async {
                    setDialogState(() => isGenerating = true);

                    try {
                       await ref.read(healthProvider.notifier).loadPlan(
                           allergies: allergyController.text,
                           forceRefresh: true
                       );

                       setDialogState(() => isGenerating = false);
                       Navigator.pop(context);

                       setState(() {
                          _activeSegment = 0; // Chuyển về tab Hôm nay để xem bữa ăn mới tạo
                       });

                       AppToast.show(
                         context,
                         message: l.menuPlanCreatedSuccess,
                         type: AppToastType.success,
                       );
                    } catch (e) {
                       setDialogState(() => isGenerating = false);
                       AppToast.show(context, message: l.menuCreatePlanError(e.toString().replaceFirst('Exception: ', '')), type: AppToastType.error);
                    }
                  },
                  child: Text(
                    l.menuCreateMenuNow,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
            ],
          ),
        );
        },
      ),
    );
  }
}
