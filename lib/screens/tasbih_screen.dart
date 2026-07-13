import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import '../data/user_prefs.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});
  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen>
    with SingleTickerProviderStateMixin {
  int _count = 0;
  int _goal  = AppSizes.defaultDailyGoal;
  late AnimationController _scaleCtrl;
  late Animation<double> _scale;
  late ConfettiController _confettiCtrl;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween(begin: 1.0, end: 0.93).animate(
        CurvedAnimation(parent: _scaleCtrl, curve: Curves.easeInOut));
    _confettiCtrl =
        ConfettiController(duration: AppDurations.confetti);
    _loadCount();
  }

  Future<void> _loadCount() async {
    final c = await UserPrefs.getRepeatCount(0);
    if (mounted) setState(() => _count = c);
  }

  Future<void> _tap() async {
    // اهتزاز خفيف
    final hasVibrator = await Vibration.hasVibrator() ?? false;
    if (hasVibrator) {
      Vibration.vibrate(duration: AppDurations.vibration.inMilliseconds);
    } else {
      HapticFeedback.lightImpact();
    }

    await _scaleCtrl.forward();
    await _scaleCtrl.reverse();
    setState(() => _count++);
    await UserPrefs.incrementRepeat(0);

    // عند بلوغ الهدف
    if (_count == _goal) {
      _confettiCtrl.play();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              AppStrings.goalReached,
              textDirection: TextDirection.rtl,
              style: TextStyle(fontFamily: 'Cairo'),
            ),
            backgroundColor: AppColors.greenMed,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
    // ميلستون 33 و99
    else if (_count == 33 || _count == 99) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _count == 33 ? 'أحسنت! ٣٣ مرة 🌿' : 'ما شاء الله! ٩٩ مرة ✨',
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
            backgroundColor: AppColors.greenMed,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _reset() async {
    setState(() => _count = 0);
    await UserPrefs.resetRepeat(0);
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    _confettiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_count / _goal).clamp(0.0, 1.0);
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.tasbihTitle),
        backgroundColor: AppColors.greenMed,
        foregroundColor: Colors.white,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // ── المحتوى الرئيسي ──
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  // شريط التقدم
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$_goal',
                            style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13,
                                color: AppColors.textSecondary),
                          ),
                          Text(
                            AppStrings.dailyGoal,
                            style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 13,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          backgroundColor: AppColors.greenPale,
                          color: AppColors.greenMed,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // الزر الرئيسي
                  GestureDetector(
                    onTap: _tap,
                    child: ScaleTransition(
                      scale: _scale,
                      child: Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [AppColors.greenMed, AppColors.greenDark],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.greenMed.withOpacity(0.4),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            )
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$_count',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 56,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                              const Text(
                                AppStrings.tapToCount,
                                style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 13,
                                    color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // إعادة تعيين
                  OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text(AppStrings.resetCount,
                        style: TextStyle(fontFamily: 'Cairo')),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.greenMed,
                      side: const BorderSide(color: AppColors.greenMed),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
            // ── كونفيتي عند الإنجاز ──
            ConfettiWidget(
              confettiController: _confettiCtrl,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 30,
              colors: const [
                AppColors.greenMed,
                AppColors.goldMed,
                Colors.white,
                AppColors.greenLight,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
