// ════════════════════════════════════════════════════════════════════════════
// ai_search_screen.dart — البحث الذكي المحلي (بدون إنترنت أو API)
// يعمل بالكامل على الجهاز باستخدام البحث الدلالي المحلي
// ════════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/name_model.dart';
import '../providers/app_provider.dart';
import '../services/local_search_engine.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';
import 'name_detail_screen.dart';

class AiSearchScreen extends StatefulWidget {
  const AiSearchScreen({super.key});
  @override
  State<AiSearchScreen> createState() => _AiSearchScreenState();
}

class _AiSearchScreenState extends State<AiSearchScreen> {
  final _ctrl    = TextEditingController();
  bool  _loading = false;
  List<SearchResult> _results = [];
  String? _error;
  bool _hasSearched = false;

  void _search() {
    final query = _ctrl.text.trim();
    if (query.isEmpty) return;

    setState(() {
      _loading    = true;
      _results    = [];
      _error      = null;
      _hasSearched = false;
    });

    // البحث المحلي سريع جداً — نضيف تأخيراً بسيطاً لتجربة أفضل
    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      final names   = context.read<AppProvider>().allNames;
      final results = LocalSearchEngine.rankAll(query, names, topK: 3);

      setState(() {
        _loading     = false;
        _hasSearched = true;
        if (results.isEmpty) {
          _error = 'لم أجد اسماً مناسباً — جرب وصف حالتك بكلمات أخرى';
        } else {
          _results = results;
        }
      });
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.aiSearchTitle),
        backgroundColor: AppColors.raqaiqColor,
        foregroundColor: Colors.white,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── الوصف ──────────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.raqaiqColor.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'اكتب حالتك أو ما تشعر به، سيقترح لك التطبيق اسماً من أسماء الله الحسنى للتعبد به',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        height: 1.7,
                        color: AppColors.raqaiqColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // بادج "يعمل بدون إنترنت"
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.green.shade200),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.wifi_off,
                              size: 13,
                              color: Colors.green.shade700),
                          const SizedBox(width: 4),
                          Text(
                            'يعمل بدون إنترنت',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 11,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── حقل الإدخال ────────────────────────────────────────────
              TextField(
                controller: _ctrl,
                textDirection: TextDirection.rtl,
                maxLines: 4,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _search(),
                decoration: InputDecoration(
                  hintText: AppStrings.aiSearchHint,
                  hintTextDirection: TextDirection.rtl,
                  hintMaxLines: 3,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                        color: AppColors.raqaiqColor.withOpacity(0.3)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                        color: AppColors.raqaiqColor, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── زر البحث ──────────────────────────────────────────────
              ElevatedButton.icon(
                onPressed: _loading ? null : _search,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.search),
                label: Text(
                  _loading
                      ? AppStrings.aiSearchLoading
                      : AppStrings.aiSearchBtn,
                  style: const TextStyle(
                      fontFamily: 'Cairo', fontSize: 15),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.raqaiqColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),

              // ── أمثلة سريعة ───────────────────────────────────────────
              if (!_hasSearched) ...[
                const SizedBox(height: 20),
                const Text(
                  'أمثلة:',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  textDirection: TextDirection.rtl,
                  children: [
                    'أنا قلق من المستقبل',
                    'أريد التوبة من ذنوبي',
                    'ضيّق الرزق عليّ',
                    'أشعر بالظلم',
                    'أحتاج صبراً',
                    'مريض وأريد الشفاء',
                  ].map((example) => GestureDetector(
                    onTap: () {
                      _ctrl.text = example;
                      _search();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: AppColors.raqaiqColor
                            .withOpacity(0.07),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.raqaiqColor
                              .withOpacity(0.2),
                        ),
                      ),
                      child: Text(
                        example,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          color: AppColors.raqaiqColor,
                        ),
                      ),
                    ),
                  )).toList(),
                ),
              ],

              // ── خطأ / لا نتائج ────────────────────────────────────────
              if (_error != null) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: Colors.orange.shade200),
                  ),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Icon(Icons.info_outline,
                          color: Colors.orange.shade700, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _error!,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 13,
                            color: Colors.orange.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // ── النتائج ───────────────────────────────────────────────
              if (_results.isNotEmpty) ...[
                const SizedBox(height: 24),
                // عنوان النتائج
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    const Icon(Icons.auto_awesome,
                        color: AppColors.raqaiqColor, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      _results.length == 1
                          ? 'الاسم المقترح'
                          : 'أسماء مقترحة (${_results.length})',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.raqaiqColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // بطاقات النتائج
                ...List.generate(_results.length, (i) {
                  final r = _results[i];
                  return Padding(
                    padding: EdgeInsets.only(
                        bottom: i < _results.length - 1 ? 12 : 0),
                    child: _ResultCard(
                      result: r,
                      rank: i + 1,
                      isTop: i == 0,
                    ),
                  );
                }),
              ],

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── بطاقة نتيجة واحدة ────────────────────────────────────────────────────────
class _ResultCard extends StatelessWidget {
  final SearchResult result;
  final int          rank;
  final bool         isTop;

  const _ResultCard({
    required this.result,
    required this.rank,
    required this.isTop,
  });

  @override
  Widget build(BuildContext context) {
    final name     = result.name;
    final catColor = AppTheme.categoryColor(name.category.displayName);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isTop
              ? AppColors.raqaiqColor.withOpacity(0.4)
              : AppColors.divider,
          width: isTop ? 1.5 : 0.5,
        ),
        boxShadow: isTop
            ? [
                BoxShadow(
                  color: AppColors.raqaiqColor.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── رأس البطاقة ────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [catColor.withOpacity(0.75), catColor],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              textDirection: TextDirection.rtl,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الاسم والمعنى
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isTop)
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            AppStrings.aiSearchResult,
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 11,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      Text(
                        name.name,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 38,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        name.meaningShort,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          color: Colors.white80,
                          height: 1.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // رقم الترتيب
                if (!isTop)
                  Container(
                    width: 28,
                    height: 28,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$rank',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 13,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // ── تفاصيل ─────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // سبب الاقتراح
                const Text(
                  AppStrings.aiSearchReason,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.raqaiqColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  result.reason,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    height: 1.8,
                  ),
                ),

                // الدعاء المقترح (فقط للنتيجة الأولى أو لو الدعاء متوفر)
                if (result.dua.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.raqaiqColor.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(10),
                      border: Border(
                        right: BorderSide(
                            color: AppColors.raqaiqColor, width: 3),
                      ),
                    ),
                    child: Text(
                      result.dua,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 16,
                        height: 1.9,
                        color: AppColors.raqaiqColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 12),

                // زر التفاصيل
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NameDetailScreen(name: name),
                      ),
                    ),
                    icon: Icon(Icons.open_in_new,
                        size: 16, color: catColor),
                    label: Text(
                      AppStrings.viewNameDetails,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: catColor,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                          color: catColor.withOpacity(0.4)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding:
                          const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
