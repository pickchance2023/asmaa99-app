import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';
import 'name_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.favoritesTitle),
        backgroundColor: AppColors.greenMed,
        foregroundColor: Colors.white,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Consumer<AppProvider>(
          builder: (context, provider, _) {
            final favs = provider.favoriteNames;
            if (favs.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_outline, size: 72, color: Colors.grey.shade300),
                    const SizedBox(height: 16),
                    Text(AppStrings.favoritesEmpty,
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 16, color: Colors.grey.shade500)),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favs.length,
              itemBuilder: (_, i) {
                final name = favs[i];
                final catColor = AppTheme.categoryColor(name.category.displayName);
                return GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => NameDetailScreen(name: name))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border(right: BorderSide(color: catColor, width: 4),
                          top: BorderSide(color: AppColors.divider, width: 0.5),
                          bottom: BorderSide(color: AppColors.divider, width: 0.5),
                          left: BorderSide(color: AppColors.divider, width: 0.5)),
                    ),
                    child: Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(name.name,
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(fontFamily: 'Amiri', fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(name.meaningShort,
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: AppColors.textSecondary),
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => provider.toggleFavorite(name.id),
                          child: const Icon(Icons.favorite, color: Colors.red, size: 22),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
