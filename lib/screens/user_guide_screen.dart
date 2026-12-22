import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme.dart';
import '../providers/tour_provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'main_screen.dart';
import '../l10n/app_localizations.dart';

class UserGuideScreen extends ConsumerWidget {
  const UserGuideScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Nền tối đồng bộ với Theme Discord của ứng dụng
    final backgroundColor = isDark ? const Color(0xFF1E1F22) : Colors.grey[100];
    final cardColor = isDark ? const Color(0xFF2B2D31) : Colors.white;
    final textColor = isDark ? const Color(0xFFF2F3F5) : Colors.black87;
    final subtitleColor = isDark ? const Color(0xFF949BA4) : Colors.black54;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(l.guideTitle),
        foregroundColor: isDark ? Colors.white : Colors.black87,
        backgroundColor: Colors.transparent,
        elevation: 0,
        // App bar "liquid glass": trong suốt + blur thay vì mảng màu tím đục
        // phẳng như trước, lộ mờ nội dung cuộn phía sau.
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: BoxDecoration(
                color: (backgroundColor ?? Colors.white).withOpacity(0.7),
                border: Border(bottom: BorderSide(color: (isDark ? Colors.white : Colors.black).withOpacity(0.06))),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nút Khám phá nhanh (Interactive Tour) ở trên cùng — thêm dải
            // sáng chéo mờ phía trên để có cảm giác "glossy glass" thay vì
            // mảng gradient phẳng.
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                height: 58,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8A2BE2), Color(0xFF4B0082)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8A2BE2).withOpacity(0.3),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -20, left: -20, right: -20, height: 50,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: Colors.white.withOpacity(0.12),
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          // Kích hoạt trạng thái chạy tour ở trang chủ
                          ref.read(tourStartProvider.notifier).state = true;
                          // Chuyển tab về Trang chủ (index 0)
                          ref.read(mainTabProvider.notifier).state = 0;
                          // Quay lại màn hình chính
                          Navigator.pop(context);
                        },
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(LucideIcons.compass, color: Colors.white, size: 22),
                              const SizedBox(width: 8),
                              Text(
                                l.guideQuickTourButton,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.bold,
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
            ),
            const SizedBox(height: 24),

            // Phần Hướng dẫn bằng Text chia mục rõ ràng
            _buildGuideCard(
              context: context,
              cardColor: cardColor,
              textColor: textColor,
              subtitleColor: subtitleColor,
              icon: LucideIcons.sparkles,
              iconColor: Colors.purpleAccent,
              title: l.guideCard1Title,
              description: l.guideCard1Desc,
              steps: [
                l.guideCard1Step1,
                l.guideCard1Step2,
                l.guideCard1Step3,
              ],
            ),
            const SizedBox(height: 16),

            _buildGuideCard(
              context: context,
              cardColor: cardColor,
              textColor: textColor,
              subtitleColor: subtitleColor,
              icon: LucideIcons.utensilsCrossed,
              iconColor: Colors.greenAccent,
              title: l.guideCard2Title,
              description: l.guideCard2Desc,
              steps: [
                l.guideCard2Step1,
                l.guideCard2Step2,
                l.guideCard2Step3,
              ],
            ),
            const SizedBox(height: 16),

            _buildGuideCard(
              context: context,
              cardColor: cardColor,
              textColor: textColor,
              subtitleColor: subtitleColor,
              icon: LucideIcons.flame,
              iconColor: Colors.orangeAccent,
              title: l.guideCard3Title,
              description: l.guideCard3Desc,
              steps: [
                l.guideCard3Step1,
                l.guideCard3Step2,
                l.guideCard3Step3,
              ],
            ),
            const SizedBox(height: 16),

            _buildGuideCard(
              context: context,
              cardColor: cardColor,
              textColor: textColor,
              subtitleColor: subtitleColor,
              icon: LucideIcons.heartPulse,
              iconColor: Colors.blueAccent,
              title: l.guideCard4Title,
              description: l.guideCard4Desc,
              steps: [
                l.guideCard4Step1,
                l.guideCard4Step2,
              ],
            ),
            const SizedBox(height: 16),

            _buildGuideCard(
              context: context,
              cardColor: cardColor,
              textColor: textColor,
              subtitleColor: subtitleColor,
              icon: LucideIcons.footprints,
              iconColor: Colors.teal,
              title: l.guideCard5Title,
              description: l.guideCard5Desc,
              steps: [
                l.guideCard5Step1,
                l.guideCard5Step2,
                l.guideCard5Step3,
              ],
            ),
            const SizedBox(height: 16),

            _buildGuideCard(
              context: context,
              cardColor: cardColor,
              textColor: textColor,
              subtitleColor: subtitleColor,
              icon: LucideIcons.userCog,
              iconColor: Colors.pinkAccent,
              title: l.guideCard6Title,
              description: l.guideCard6Desc,
              steps: [
                l.guideCard6Step1,
                l.guideCard6Step2,
                l.guideCard6Step3,
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideCard({
    required BuildContext context,
    required Color cardColor,
    required Color textColor,
    required Color subtitleColor,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    required List<String> steps,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Column(
            children: steps.asMap().entries.map((entry) {
              final stepIndex = entry.key;
              final step = entry.value;
              // Tách theo dấu ':' ĐẦU TIÊN để không cắt mất phần mô tả có nhiều dấu ':'
              final idx = step.indexOf(': ');
              final titleText = idx >= 0 ? step.substring(0, idx + 2) : '';
              final detailText = idx >= 0 ? step.substring(idx + 2) : step;
              return Padding(
                padding: EdgeInsets.only(bottom: stepIndex == steps.length - 1 ? 0 : 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 18, height: 18,
                      margin: const EdgeInsets.only(top: 1),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: iconColor.withOpacity(0.16), shape: BoxShape.circle),
                      child: Text('${stepIndex + 1}', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: iconColor)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 13,
                            color: textColor,
                            height: 1.4,
                          ),
                          children: [
                            TextSpan(
                              text: titleText,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: detailText),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
