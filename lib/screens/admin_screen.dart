import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/api_service.dart';
import '../theme.dart';
import '../widgets/app_toast.dart';
import '../widgets/animated_icon_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../l10n/app_localizations.dart';

/// Trang Quản trị — chỉ tài khoản role='admin' truy cập (đã chặn ở cả backend).
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final ApiService _api = ApiService();
  Map<String, dynamic> _stats = {};
  List<Map<String, dynamic>> _users = [];
  List<Map<String, dynamic>> _feedback = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final results = await Future.wait([
      _api.getAdminStats(),
      _api.getAdminUsers(),
      _api.getAdminFeedback(),
    ]);
    if (!mounted) return;
    setState(() {
      _stats = (results[0] as Map<String, dynamic>)['data'] ?? {};
      _users = results[1] as List<Map<String, dynamic>>;
      _feedback = results[2] as List<Map<String, dynamic>>;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l.adminTitle),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
          actions: [AnimatedIconButton(icon: LucideIcons.refreshCw, onPressed: _load)],
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: l.adminTabOverview),
              Tab(text: l.adminTabUsers),
              Tab(text: l.adminTabFeedback),
            ],
          ),
        ),
        // Giới hạn chiều rộng tối đa trên web/màn hình rộng — nếu không, grid
        // 2 cột ở _buildKpiGrid (childAspectRatio cố định) bị kéo giãn thành
        // những ô khổng lồ rỗng, chữ/icon co cụm lệch góc trên-trái.
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: TabBarView(
                    children: [
                      _buildStatsTab(theme),
                      _buildUsersTab(theme),
                      _buildFeedbackTab(theme),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  int _n(String k) {
    final v = _stats[k];
    return v is num ? v.toInt() : 0;
  }

  Widget _buildStatsTab(ThemeData theme) {
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeroHeader(theme),
          const SizedBox(height: 18),
          _buildKpiGrid(theme),
          const SizedBox(height: 18),
          _buildContentChart(theme),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  // Header hero: tổng người dùng + đăng ký mới
  Widget _buildHeroHeader(ThemeData theme) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8A2BE2), Color(0xFF4B0082)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF8A2BE2).withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.adminTotalUsers, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 6),
                Text('${_n('totalUsers')}',
                    style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold, height: 1)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                  child: Text(l.adminNewUsersIn7Days(_n('newUsers')),
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
            child: const Icon(LucideIcons.users, color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildKpiGrid(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;
    final l = AppLocalizations.of(context);
    final tiles = [
      [l.adminMeals, _n('totalMeals'), LucideIcons.utensilsCrossed, const Color(0xFFF59E0B)],
      [l.adminWorkouts, _n('totalWorkouts'), LucideIcons.dumbbell, const Color(0xFF10B981)],
      [l.adminAiSessions, _n('totalSessions'), LucideIcons.messageCircle, const Color(0xFF6366F1)],
      [l.adminFeedback, _n('totalFeedback'), LucideIcons.messageSquare, const Color(0xFF06B6D4)],
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      // 2.8 thay vì 1.7 — với max-width 800 mới thêm, mỗi cột rộng ~380px;
      // giữ 1.7 sẽ ra card cao ~220px (quá trống so với 2 dòng chữ + icon).
      childAspectRatio: 2.8,
      children: tiles.map((t) {
        final color = t[3] as Color;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(18),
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: Icon(t[2] as IconData, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${t[1]}',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: theme.textTheme.bodyLarge?.color)),
                    Text(t[0] as String, style: TextStyle(fontSize: 11, color: theme.hintColor), overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // Biểu đồ cột 1 tông màu: khối lượng nội dung trong hệ thống
  Widget _buildContentChart(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;
    final l = AppLocalizations.of(context);
    final labels = [l.adminMeals, l.adminWorkouts, l.adminChartAiSessions, l.adminFeedback];
    final values = [_n('totalMeals'), _n('totalWorkouts'), _n('totalSessions'), _n('totalFeedback')];
    final maxV = (values.isEmpty ? 0 : values.reduce((a, b) => a > b ? a : b)).toDouble();
    final maxY = (maxV < 5 ? 5 : maxV) * 1.25;
    // Ép đúng 4 mốc chia đều trên trục Y (0, 1/4, 2/4, 3/4, max) thay vì để
    // fl_chart tự chọn interval — trước đây không set interval nên fl_chart
    // tự sinh quá nhiều mốc, cộng với reservedSize hẹp khiến số 3 chữ số
    // (vd "400") bị wrap xuống dòng và đè lên nhãn bên cạnh.
    final yInterval = maxY / 4;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.adminDataVolume,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: theme.textTheme.bodyLarge?.color)),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                maxY: maxY,
                alignment: BarChartAlignment.spaceAround,
                gridData: FlGridData(
                  show: true, drawVerticalLine: false,
                  getDrawingHorizontalLine: (v) => FlLine(color: isDark ? const Color(0xFF35373C) : Colors.grey[200]!, strokeWidth: 1, dashArray: [4, 4]),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      interval: yInterval,
                      getTitlesWidget: (value, meta) => Text(
                        value.toInt().toString(),
                        style: TextStyle(fontSize: 10, color: theme.hintColor, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final i = value.toInt();
                        if (i < 0 || i >= labels.length) return const SizedBox();
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(labels[i], style: TextStyle(fontSize: 10, color: theme.hintColor, fontWeight: FontWeight.w500)),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: List.generate(values.length, (i) {
                  return BarChartGroupData(x: i, barRods: [
                    BarChartRodData(
                      toY: values[i].toDouble(),
                      color: AppTheme.primary,
                      width: 26,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                    ),
                  ], showingTooltipIndicators: []);
                }),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => isDark ? const Color(0xFF2B2D31) : Colors.black87,
                    getTooltipItem: (group, gi, rod, ri) => BarTooltipItem(
                      '${labels[group.x]}\n${rod.toY.toInt()}',
                      const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsersTab(ThemeData theme) {
    final l = AppLocalizations.of(context);
    if (_users.isEmpty) return Center(child: Text(l.adminNoUsers, style: TextStyle(color: theme.hintColor)));
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _users.length,
        itemBuilder: (ctx, i) {
          final u = _users[i];
          final isAdmin = u['role'] == 'admin';
          final isDark = theme.brightness == Brightness.dark;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDark ? 0.30 : 0.10),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                  spreadRadius: -6,
                ),
              ],
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: (isAdmin ? Colors.redAccent : AppTheme.primary).withOpacity(0.15),
                child: Icon(isAdmin ? LucideIcons.shield : LucideIcons.user,
                    color: isAdmin ? Colors.redAccent : AppTheme.primary),
              ),
              title: Row(
                children: [
                  Flexible(child: Text(u['name']?.toString() ?? 'N/A', style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
                  if (isAdmin)
                    Container(
                      margin: const EdgeInsets.only(left: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                      child: const Text('ADMIN', style: TextStyle(fontSize: 9, color: Colors.redAccent, fontWeight: FontWeight.bold)),
                    ),
                ],
              ),
              subtitle: Text(
                '${u['email'] ?? ''}\n${u['gender'] ?? ''} • ${(u['weight'] ?? 0)}kg • ${(u['height'] ?? 0)}cm',
                style: TextStyle(fontSize: 11, color: theme.hintColor),
              ),
              isThreeLine: true,
              trailing: isAdmin
                  ? null
                  : AnimatedIconButton(
                      icon: LucideIcons.trash2,
                      color: Colors.redAccent,
                      size: 20,
                      onPressed: () => _confirmDelete(u),
                    ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeedbackTab(ThemeData theme) {
    final l = AppLocalizations.of(context);
    if (_feedback.isEmpty) return Center(child: Text(l.adminNoFeedback, style: TextStyle(color: theme.hintColor)));
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _feedback.length,
        itemBuilder: (ctx, i) {
          final f = _feedback[i];
          final dt = DateTime.tryParse(f['createdAt']?.toString() ?? '');
          final dateStr = dt != null ? DateFormat('dd/MM/yyyy HH:mm').format(dt.toLocal()) : '';
          final isDark = theme.brightness == Brightness.dark;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(14),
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
                Row(
                  children: [
                    const Icon(LucideIcons.user, size: 18, color: AppTheme.primary),
                    const SizedBox(width: 6),
                    Expanded(child: Text('${f['userName']} (${f['userEmail']})',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), overflow: TextOverflow.ellipsis)),
                    Text(dateStr, style: TextStyle(fontSize: 10, color: theme.hintColor)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(f['content']?.toString() ?? '', style: const TextStyle(fontSize: 13)),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(Map<String, dynamic> user) async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.adminDeleteUserTitle),
        content: Text(l.adminDeleteUserConfirm(user['name']?.toString() ?? '')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.commonCancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.commonDelete, style: const TextStyle(color: Colors.redAccent))),
        ],
      ),
    );
    if (ok == true) {
      final success = await _api.deleteUserAdmin(user['_id']?.toString() ?? '');
      if (!mounted) return;
      AppToast.show(
        context,
        message: success ? l.adminUserDeleted : l.adminDeleteFailed,
        type: success ? AppToastType.success : AppToastType.error,
      );
      if (success) _load();
    }
  }
}
