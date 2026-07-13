// ════════════════════════════════════════════════════════════════════════════
// name_detail_screen.dart — شاشة تفاصيل الاسم الكاملة
// ════════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/user_prefs.dart';
import '../models/name_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';

class NameDetailScreen extends StatefulWidget {
  final AllahName name;
  const NameDetailScreen({super.key, required this.name});

  @override
  State<NameDetailScreen> createState() => _NameDetailScreenState();
}

class _NameDetailScreenState extends State<NameDetailScreen> {
  late AllahName _name;
  int _repeatCount = 0;

  @override
  void initState() {
    super.initState();
    _name = widget.name;
    _loadRepeatCount();
  }

  Future<void> _loadRepeatCount() async {
    final count = await context.read<AppProvider>().getRepeatCount(_name.id);
    if (mounted) setState(() => _repeatCount = count);
  }

  // ── الزيادة في العداد ─────────────────────────────────────────────────────
  Future<void> _increment() async {
    HapticFeedback.lightImpact();
    setState(() => _repeatCount++);
    await UserPrefs.incrementRepeat(_name.id);
    // إشعار عند بلوغ 33 أو 99
    if (_repeatCount == 33 || _repeatCount == 99) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _repeatCount == 33 ? 'أحسنت! ٣٣ مرة 🌿' : 'ما شاء الله! ٩٩ مرة 🎉',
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

  // ── مشاركة الاسم ─────────────────────────────────────────────────────────
  void _share() {
    final scholar = context.read<AppProvider>().selectedScholar;
    final explanation = _name.explanationOf(scholar) ?? '';
    final text = '''${AppStrings.shareNameText}
${_name.name}
${_name.meaningShort}

${explanation.isNotEmpty ? explanation : ''}

تطبيق أسماء الله الحسنى''';

    Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final isFav    = provider.isFavorite(_name.id);
    final catColor = AppTheme.categoryColor(_name.category.displayName);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: CustomScrollView(
          slivers: [
            // ── SliverAppBar ─────────────────────────────────────────────
            SliverAppBar(
              pinned: true,
              expandedHeight: 220,
              backgroundColor: catColor,
              leading: IconButton(
                icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_outline,
                    color: isFav ? Colors.red[200] : Colors.white,
                  ),
                  onPressed: () => provider.toggleFavorite(_name.id),
                ),
                IconButton(
                  icon: const Icon(Icons.share_outlined, color: Colors.white),
                  onPressed: _share,
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [catColor.withOpacity(0.9), catColor],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        // تصنيف
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _name.category.displayName,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // الاسم الكبير
                        Text(
                          _name.name,
                          style: const TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 52,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        // الترجمة
                        Text(
                          _name.transliteration,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 14,
                            color: Colors.white60,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // المعنى المختصر
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            _name.meaningShort,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 13,
                              color: Colors.white,
                              height: 1.6,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── المحتوى ────────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // عداد التكرار
                  _RepeatCounter(
                    count: _repeatCount,
                    color: catColor,
                    onTap: _increment,
                  ),
                  const SizedBox(height: 20),

                  // 1. الدليل القرآني
                  _SectionCard(
                    title: AppStrings.quranEvidence,
                    color: AppColors.quranColor,
                    icon: Icons.menu_book_outlined,
                    child: _EvidenceContent(
                      text: _name.quranEvidence.text,
                      meta: _name.quranEvidence.formattedSource,
                      color: AppColors.quranColor,
                      isQuran: true,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2. الدليل الحديثي
                  _SectionCard(
                    title: AppStrings.hadithEvidence,
                    color: AppColors.sunnahColor,
                    icon: Icons.auto_stories_outlined,
                    child: _HadithContent(evidence: _name.hadithEvidence),
                  ),
                  const SizedBox(height: 12),

                  // 3. شروح العلماء + اختيار الشيخ
                  _ScholarSection(name: _name),
                  const SizedBox(height: 12),

                  // 4. التأثير في الحياة
                  _SectionCard(
                    title: AppStrings.effectOnLife,
                    color: const Color(0xFF004D40),
                    icon: Icons.favorite_border,
                    child: _BodyText(text: _name.effectOnLife),
                  ),
                  const SizedBox(height: 12),

                  // 5. الرقائق
                  _RaqaiqSection(raqaiq: _name.raqaiq),
                  const SizedBox(height: 12),

                  // 6. الأدعية
                  _DuasSection(supplications: _name.supplications),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── عداد التكرار ─────────────────────────────────────────────────────────────
class _RepeatCounter extends StatelessWidget {
  final int count;
  final Color color;
  final VoidCallback onTap;

  const _RepeatCounter({
    required this.count,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: color.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // الزر
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 24),
            ),
            // العدد
            Column(
              children: [
                Text(
                  '$count',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                const Text(
                  'اضغط للذكر',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            // أيقونة
            Icon(Icons.touch_app_outlined, color: color.withOpacity(0.5), size: 28),
          ],
        ),
      ),
    );
  }
}

// ── بطاقة قسم مشتركة ─────────────────────────────────────────────────────────
class _SectionCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.color,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.divider,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // رأس القسم
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          // المحتوى
          Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ],
      ),
    );
  }
}

// ── نص الدليل القرآني ────────────────────────────────────────────────────────
class _EvidenceContent extends StatelessWidget {
  final String text;
  final String meta;
  final Color color;
  final bool isQuran;

  const _EvidenceContent({
    required this.text,
    required this.meta,
    required this.color,
    this.isQuran = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border(right: BorderSide(color: color, width: 3)),
          ),
          child: Text(
            text,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: isQuran ? 'Amiri' : 'Cairo',
              fontSize: isQuran ? 20 : 16,
              height: 1.8,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          textDirection: TextDirection.rtl,
          children: [
            Icon(Icons.bookmark_outline, size: 14, color: color.withOpacity(0.7)),
            const SizedBox(width: 4),
            Text(
              meta,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                color: color.withOpacity(0.8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── محتوى الحديث ─────────────────────────────────────────────────────────────
class _HadithContent extends StatelessWidget {
  final HadithEvidence evidence;
  const _HadithContent({required this.evidence});

  @override
  Widget build(BuildContext context) {
    final authColor = evidence.authenticityLevel == AuthenticityLevel.sahih
        ? AppColors.sahihColor
        : evidence.authenticityLevel == AuthenticityLevel.hasan
            ? AppColors.hasanColor
            : AppColors.otherColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // نص الحديث
        _EvidenceContent(
          text: evidence.text,
          meta: '',
          color: AppColors.sunnahColor,
        ),
        const SizedBox(height: 12),
        // بيانات الحديث
        Wrap(
          spacing: 8,
          runSpacing: 6,
          textDirection: TextDirection.rtl,
          children: [
            _MetaChip(
              label: AppStrings.sourceLabel,
              value: evidence.source,
              color: AppColors.sunnahColor,
            ),
            _MetaChip(
              label: AppStrings.degreeLabel,
              value: evidence.authenticity,
              color: authColor,
            ),
            _MetaChip(
              label: AppStrings.narratorLabel,
              value: evidence.narrator,
              color: AppColors.sunnahColor,
            ),
            if (evidence.occasion != null)
              _MetaChip(
                label: AppStrings.occasionLabel,
                value: evidence.occasion!,
                color: Colors.teal,
              ),
          ],
        ),
      ],
    );
  }
}

// ── شريحة بيانات Meta ─────────────────────────────────────────────────────────
class _MetaChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MetaChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.rtl,
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: color.withOpacity(0.7),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ── قسم شروح الشيوخ مع الاختيار ─────────────────────────────────────────────
class _ScholarSection extends StatelessWidget {
  final AllahName name;
  const _ScholarSection({required this.name});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final selected     = provider.selectedScholar;
        final explanation  = name.explanationOf(selected) ?? '';

        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.darkCard
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.gold.withOpacity(0.3),
              width: 0.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // رأس القسم مع زر الاختيار
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(0.08),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        const Icon(Icons.school_outlined,
                            color: AppColors.gold, size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          AppStrings.scholarsTitle,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.gold,
                          ),
                        ),
                      ],
                    ),
                    // زر اختيار الشيخ
                    GestureDetector(
                      onTap: () => _showScholarPicker(context, provider),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: AppColors.gold.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            Text(
                              selected.shortName,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 12,
                                color: AppColors.gold,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.expand_more,
                                color: AppColors.gold, size: 16),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // اسم الشيخ كاملاً
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Text(
                  selected.displayName,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gold.withOpacity(0.8),
                  ),
                ),
              ),

              // نص الشرح
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(10),
                    border: Border(
                        right: BorderSide(
                            color: AppColors.gold.withOpacity(0.4),
                            width: 3)),
                  ),
                  child: Text(
                    explanation.isNotEmpty
                        ? explanation
                        : 'لا يوجد شرح متاح من هذا الشيخ.',
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 15,
                      height: 1.9,
                    ),
                  ),
                ),
              ),

              // شرائح الشيوخ السريعة
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  textDirection: TextDirection.rtl,
                  children: ScholarKey.values.map((s) {
                    final isSelected = s == selected;
                    return GestureDetector(
                      onTap: () => provider.setSelectedScholar(s),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.gold
                              : AppColors.gold.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          s.shortName,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            color: isSelected ? Colors.white : AppColors.gold,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showScholarPicker(BuildContext context, AppProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              AppStrings.chooseScholar,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Divider(height: 24),
            ...ScholarKey.values.map(
              (s) => ListTile(
                title: Text(
                  s.displayName,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: provider.selectedScholar == s
                        ? FontWeight.w700
                        : FontWeight.w400,
                    color: provider.selectedScholar == s
                        ? AppColors.gold
                        : null,
                  ),
                ),
                trailing: provider.selectedScholar == s
                    ? const Icon(Icons.check_circle, color: AppColors.gold)
                    : null,
                onTap: () {
                  provider.setSelectedScholar(s);
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ── الرقائق ───────────────────────────────────────────────────────────────────
class _RaqaiqSection extends StatelessWidget {
  final List<String> raqaiq;
  const _RaqaiqSection({required this.raqaiq});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: AppStrings.raqaiqTitle,
      color: AppColors.raqaiqColor,
      icon: Icons.lightbulb_outline,
      child: Column(
        children: raqaiq.asMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              textDirection: TextDirection.rtl,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(left: 8),
                  decoration: BoxDecoration(
                    color: AppColors.raqaiqColor.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${entry.key + 1}',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.raqaiqColor,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    entry.value,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 14,
                      height: 1.7,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── الأدعية الثلاثة ───────────────────────────────────────────────────────────
class _DuasSection extends StatelessWidget {
  final Supplications supplications;
  const _DuasSection({required this.supplications});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // أدعية القرآن
        if (supplications.quran.isNotEmpty)
          _DuaGroup(
            title: AppStrings.quranDuas,
            color: AppColors.quranColor,
            icon: Icons.menu_book,
            children: supplications.quran
                .map((d) => _DuaCard(
                      text: d.text,
                      meta: d.formattedSource,
                      color: AppColors.quranColor,
                      isQuran: true,
                    ))
                .toList(),
          ),

        if (supplications.quran.isNotEmpty) const SizedBox(height: 12),

        // أدعية السنة
        if (supplications.sunnah.isNotEmpty)
          _DuaGroup(
            title: AppStrings.sunnahDuas,
            color: AppColors.sunnahColor,
            icon: Icons.auto_stories,
            children: supplications.sunnah
                .map((d) => _DuaCard(
                      text: d.text,
                      meta: '${d.source} — ${d.authenticity}',
                      subMeta: d.narrator,
                      occasion: d.occasion,
                      color: AppColors.sunnahColor,
                      authLevel: d.authenticityLevel,
                    ))
                .toList(),
          ),

        if (supplications.sunnah.isNotEmpty) const SizedBox(height: 12),

        // أدعية الأولياء
        if (supplications.awliya.isNotEmpty)
          _DuaGroup(
            title: AppStrings.awliyaDuas,
            color: AppColors.awliyaColor,
            icon: Icons.history_edu_outlined,
            children: supplications.awliya
                .map((d) => _DuaCard(
                      text: d.text,
                      meta: d.author,
                      subMeta: d.source,
                      color: AppColors.awliyaColor,
                    ))
                .toList(),
          ),
      ],
    );
  }
}

class _DuaGroup extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final List<Widget> children;

  const _DuaGroup({
    required this.title,
    required this.color,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: title,
      color: color,
      icon: icon,
      child: Column(
        children: children
            .map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: c,
                ))
            .toList(),
      ),
    );
  }
}

class _DuaCard extends StatelessWidget {
  final String text;
  final String meta;
  final String? subMeta;
  final String? occasion;
  final Color color;
  final bool isQuran;
  final AuthenticityLevel? authLevel;

  const _DuaCard({
    required this.text,
    required this.meta,
    this.subMeta,
    this.occasion,
    required this.color,
    this.isQuran = false,
    this.authLevel,
  });

  @override
  Widget build(BuildContext context) {
    final authColor = authLevel == AuthenticityLevel.sahih
        ? AppColors.sahihColor
        : authLevel == AuthenticityLevel.hasan
            ? AppColors.hasanColor
            : Colors.grey;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border(right: BorderSide(color: color.withOpacity(0.4), width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // نص الدعاء
          Text(
            text,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontFamily: isQuran ? 'Amiri' : 'Cairo',
              fontSize: isQuran ? 19 : 15,
              height: 1.9,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1),
          const SizedBox(height: 8),
          // المصدر
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Icon(Icons.info_outline, size: 13, color: color.withOpacity(0.6)),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  meta,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 11,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (authLevel != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: authColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    authLevel!.label,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: authColor,
                    ),
                  ),
                ),
            ],
          ),
          if (subMeta != null) ...[
            const SizedBox(height: 4),
            Text(
              subMeta!,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: color.withOpacity(0.6),
              ),
            ),
          ],
          if (occasion != null) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                occasion!,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 11,
                  color: Colors.teal,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── نص عادي ──────────────────────────────────────────────────────────────────
class _BodyText extends StatelessWidget {
  final String text;
  const _BodyText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textDirection: TextDirection.rtl,
      style: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 15,
        height: 1.9,
      ),
    );
  }
}
