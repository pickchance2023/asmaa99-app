// ════════════════════════════════════════════════════════════════════════════
// home_screen.dart — الشاشة الرئيسية
// ════════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/name_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';
import 'name_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: const CustomScrollView(
        slivers: [
          _AppBar(),
          _SearchBar(),
          _CategoryFilter(),
          _NameOfDayCard(),
          _NamesList(),
        ],
      ),
    );
  }
}

// ── SliverAppBar ──────────────────────────────────────────────────────────────
class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: false,
      expandedHeight: 100,
      backgroundColor: AppColors.greenMed,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: const Text(
          AppStrings.appName,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
            ),
          ),
        ),
      ),
    );
  }
}

// ── شريط البحث ───────────────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: TextField(
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: AppStrings.searchHint,
            hintTextDirection: TextDirection.rtl,
            prefixIcon: const Icon(Icons.search, color: AppColors.greenMed),
            suffixIcon: Consumer<AppProvider>(
              builder: (_, provider, __) => provider.searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => provider.clearSearch(),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
          onChanged: (q) => context.read<AppProvider>().setSearchQuery(q),
        ),
      ),
    );
  }
}

// ── فلتر التصنيفات ────────────────────────────────────────────────────────────
class _CategoryFilter extends StatelessWidget {
  const _CategoryFilter();

  static const List<NameCategory> _cats = [
    NameCategory.all,
    NameCategory.jalal,
    NameCategory.jamal,
    NameCategory.kamal,
    NameCategory.wahdaniya,
  ];

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 44,
        child: Consumer<AppProvider>(
          builder: (_, provider, __) => ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _cats.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final cat = _cats[i];
              final isSelected = provider.selectedCategory == cat;
              final color = cat == NameCategory.all
                  ? AppColors.greenMed
                  : AppTheme.categoryColor(cat.displayName);

              return ChoiceChip(
                label: Text(
                  cat.displayName,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    color: isSelected ? Colors.white : color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                selected: isSelected,
                onSelected: (_) => provider.setCategory(cat),
                selectedColor: color,
                backgroundColor: color.withOpacity(0.08),
                side: BorderSide(
                  color: isSelected ? color : color.withOpacity(0.3),
                ),
                showCheckmark: false,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ── بطاقة اسم اليوم ──────────────────────────────────────────────────────────
class _NameOfDayCard extends StatelessWidget {
  const _NameOfDayCard();

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final name = provider.nameOfDay;
        if (name == null) return const SliverToBoxAdapter(child: SizedBox());

        return SliverToBoxAdapter(
          child: GestureDetector(
            onTap: () => _openDetail(context, name),
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.greenMed.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                AppStrings.nameOfDay,
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          name.name,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 36,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          name.meaningShort,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 13,
                            color: Colors.white70,
                            height: 1.5,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _openDetail(BuildContext context, AllahName name) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NameDetailScreen(name: name)),
    );
  }
}

// ── قائمة الأسماء ─────────────────────────────────────────────────────────────
class _NamesList extends StatelessWidget {
  const _NamesList();

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final names = provider.filteredNames;

        if (names.isEmpty) {
          return const SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 56, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    AppStrings.noResults,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) => _NameCard(name: names[i]),
              childCount: names.length,
            ),
          ),
        );
      },
    );
  }
}

// ── بطاقة الاسم الواحد ────────────────────────────────────────────────────────
class _NameCard extends StatelessWidget {
  final AllahName name;
  const _NameCard({required this.name});

  @override
  Widget build(BuildContext context) {
    final isDark  = Theme.of(context).brightness == Brightness.dark;
    final catColor = AppTheme.categoryColor(name.category.displayName);

    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final isFav = provider.isFavorite(name.id);

        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => NameDetailScreen(name: name)),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border(
                right: BorderSide(color: catColor, width: 4),
                left: BorderSide(
                    color: isDark ? AppColors.darkDivider : AppColors.divider,
                    width: 0.5),
                top: BorderSide(
                    color: isDark ? AppColors.darkDivider : AppColors.divider,
                    width: 0.5),
                bottom: BorderSide(
                    color: isDark ? AppColors.darkDivider : AppColors.divider,
                    width: 0.5),
              ),
            ),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                // رقم الاسم
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: catColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${name.id}',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: catColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // الاسم والمعنى
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        name.name,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        name.meaningShort,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          color: isDark
                              ? Colors.white54
                              : AppColors.textSecondary,
                          height: 1.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // زر المفضلة
                GestureDetector(
                  onTap: () => provider.toggleFavorite(name.id),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_outline,
                    color: isFav ? Colors.red : Colors.grey,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
