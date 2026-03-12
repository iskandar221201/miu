import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive/hive.dart';
import 'package:miu/core/theme/miu_theme.dart';
import 'package:miu/core/constants/app_constants.dart';
import 'package:miu/core/extensions/context_ext.dart';
import 'package:miu/features/profile/providers/profile_provider.dart';

/// Profile screen
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late TextEditingController _nameCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: ref.read(userNameProvider));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _saveName() {
    final box = Hive.box(HiveBoxes.settings);
    box.put(SettingsKeys.userName, _nameCtrl.text.trim());
    ref.invalidate(userNameProvider);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.profileNameSaved)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(title: Text(context.l10n.profileTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: theme.surfaceAlt, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.profileCallMe, style: theme.labelBold),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _nameCtrl,
                          style: theme.bodyLarge,
                          decoration: InputDecoration(
                            hintText: context.l10n.profileNameHint,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _saveName,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          elevation: 0,
                          backgroundColor: theme.primaryLight,
                        ),
                        child: Text(context.l10n.profileSaveName),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              context.l10n.profileSettingsSection,
              style: theme.caption.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 16),
            _SettingsTile(
              icon: Icons.palette_outlined,
              title: context.l10n.profileTheme,
              subtitle: context.l10n.profileThemeSub,
              onTap: () => context.push(AppRoutes.profileTheme),
            ),
            _SettingsTile(
              icon: Icons.star_border_rounded,
              title: context.l10n.profileKindWords,
              subtitle: context.l10n.profileKindWordsSub,
              onTap: () => context.push(AppRoutes.kindWordsManage),
            ),
            _SettingsTile(
              icon: Icons.language_rounded,
              title: context.l10n.profileLanguage,
              subtitle: context.l10n.profileLanguageSub,
              onTap: () => context.push(AppRoutes.profileLanguage),
            ),
            _SettingsTile(
              icon: Icons.lock_outline_rounded,
              title: context.l10n.profilePrivacy,
              subtitle: context.l10n.profilePrivacySub,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(context.l10n.featureComingSoon)),
                );
              },
              showArrow: false,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.showArrow = true,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final theme = MiuTheme.of(context);

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: theme.surfaceAlt,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: theme.primary, size: 22),
      ),
      title: Text(title, style: theme.labelBold.copyWith(fontSize: 15)),
      subtitle: Text(subtitle, style: theme.caption.copyWith(fontSize: 11)),
      trailing: showArrow
          ? Icon(Icons.chevron_right_rounded, color: theme.textMuted)
          : null,
    );
  }
}
