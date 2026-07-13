import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/name_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle),
          backgroundColor: AppColors.greenMed, foregroundColor: Colors.white),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Consumer<AppProvider>(
          builder: (context, provider, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SectionHeader(AppStrings.appearance),
              _SettingCard(children: [
                // الوضع الليلي
                SwitchListTile.adaptive(
                  value: provider.isDarkMode,
                  onChanged: (_) => provider.toggleDarkMode(),
                  title: const Text(AppStrings.darkMode, style: TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                  secondary: const Icon(Icons.dark_mode_outlined, color: AppColors.greenMed),
                  activeColor: AppColors.greenMed,
                ),
                const Divider(height: 1),
                // حجم الخط
                ListTile(
                  leading: const Icon(Icons.text_fields, color: AppColors.greenMed),
                  title: const Text(AppStrings.fontSize, style: TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                  subtitle: Row(
                    textDirection: TextDirection.rtl,
                    children: [1.0, 1.2, 1.4].map((s) {
                      final labels = {1.0: AppStrings.fontNormal, 1.2: AppStrings.fontLarge, 1.4: AppStrings.fontXLarge};
                      final isSelected = (provider.fontScale - s).abs() < 0.05;
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ChoiceChip(
                          label: Text(labels[s]!, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          selected: isSelected,
                          onSelected: (_) => provider.setFontScale(s),
                          selectedColor: AppColors.greenMed,
                          showCheckmark: false,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ]),
              const SizedBox(height: 16),
              _SectionHeader(AppStrings.defaultScholar),
              _SettingCard(children: [
                ...ScholarKey.values.map((s) => RadioListTile<ScholarKey>(
                  value: s,
                  groupValue: provider.selectedScholar,
                  onChanged: (v) => provider.setSelectedScholar(v!),
                  title: Text(s.displayName, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                  activeColor: AppColors.greenMed,
                )),
              ]),
              const SizedBox(height: 16),
              _SectionHeader(AppStrings.notifications),
              _SettingCard(children: [
                SwitchListTile.adaptive(
                  value: provider.dailyNotif,
                  onChanged: (v) => provider.setDailyNotif(v),
                  title: const Text(AppStrings.dailyNotifLabel, style: TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                  subtitle: const Text(AppStrings.dailyNotifSub, style: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                  secondary: const Icon(Icons.notifications_outlined, color: AppColors.greenMed),
                  activeColor: AppColors.greenMed,
                ),
              ]),
              const SizedBox(height: 16),
              _SettingCard(children: [
                ListTile(
                  leading: const Icon(Icons.share_outlined, color: AppColors.greenMed),
                  title: const Text(AppStrings.shareApp, style: TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                  onTap: () => Share.share(AppStrings.shareAppText),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline, color: AppColors.greenMed),
                  title: const Text(AppStrings.aboutApp, style: TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                  subtitle: const Text(AppStrings.version, style: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                ),
              ]),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 4, right: 4),
    child: Text(title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13,
        fontWeight: FontWeight.w700, color: AppColors.greenDark)),
  );
}

class _SettingCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingCard({required this.children});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider, width: 0.5)),
    child: Column(children: children),
  );
}
