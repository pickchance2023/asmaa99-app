// ════════════════════════════════════════════════════════════════════════════
// widgets/name_card.dart — بطاقة اسم الله قابلة لإعادة الاستخدام
// ════════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/name_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../screens/name_detail_screen.dart';

class NameCard extends StatelessWidget {
  final AllahName name;
  final bool compact;

  const NameCard({super.key, required this.name, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final provider  = context.watch<AppProvider>();
    final isFav     = provider.isFavorite(name.id);
    final catColor  = AppTheme.categoryColor(name.category.displayName);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => NameDetailScreen(name: name)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border(right: BorderSide(color: catColor, width: 4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(compact ? 12 : 16),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              // رقم الاسم
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: catColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${name.id}',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: catColor,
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
                        fontSize: compact ? 20 : 24,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      name.meaningShort,
                      textDirection: TextDirection.rtl,
                      maxLines: compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 12,
                        color: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.color
                            ?.withOpacity(0.7),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // زر المفضلة
              IconButton(
                onPressed: () => provider.toggleFavorite(name.id),
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_outline,
                  size: 20,
                  color: isFav ? Colors.red : Colors.grey.shade400,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
