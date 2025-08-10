import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr()),
      ),
      body: ListView(
        children: [
          _buildLanguageSection(context),
          const Divider(),
          _buildThemeSection(context, themeMode, themeNotifier),
          const Divider(),
          _buildAboutSection(context),
        ],
      ),
    );
  }

  Widget _buildLanguageSection(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.language),
      title: Text('language'.tr()),
      subtitle: Text(context.locale.languageCode == 'ar' ? 'العربية' : 'English'),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => _showLanguageDialog(context),
    );
  }

  Widget _buildThemeSection(
    BuildContext context,
    ThemeMode themeMode,
    ThemeNotifier themeNotifier,
  ) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.palette),
          title: Text('theme'.tr()),
          subtitle: Text(_getThemeText(themeMode).tr()),
        ),
        RadioListTile<ThemeMode>(
          title: Text('light'.tr()),
          value: ThemeMode.light,
          groupValue: themeMode,
          onChanged: (value) => themeNotifier.setTheme(value!),
        ),
        RadioListTile<ThemeMode>(
          title: Text('dark'.tr()),
          value: ThemeMode.dark,
          groupValue: themeMode,
          onChanged: (value) => themeNotifier.setTheme(value!),
        ),
        RadioListTile<ThemeMode>(
          title: const Text('System'),
          value: ThemeMode.system,
          groupValue: themeMode,
          onChanged: (value) => themeNotifier.setTheme(value!),
        ),
      ],
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.info),
          title: const Text('About Nooty'),
          subtitle: const Text('Smart reminder app with AI suggestions'),
          onTap: () => _showAboutDialog(context),
        ),
        ListTile(
          leading: const Icon(Icons.star),
          title: const Text('Rate App'),
          onTap: () {
            // TODO: Implement app rating
          },
        ),
        ListTile(
          leading: const Icon(Icons.feedback),
          title: const Text('Send Feedback'),
          onTap: () {
            // TODO: Implement feedback
          },
        ),
      ],
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('language'.tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              leading: Radio<String>(
                value: 'en',
                groupValue: context.locale.languageCode,
                onChanged: (value) {
                  context.setLocale(const Locale('en'));
                  Navigator.pop(context);
                },
              ),
            ),
            ListTile(
              title: const Text('العربية'),
              leading: Radio<String>(
                value: 'ar',
                groupValue: context.locale.languageCode,
                onChanged: (value) {
                  context.setLocale(const Locale('ar'));
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr()),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Nooty',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.notifications, size: 48),
      children: [
        const Text('A smart reminder app that helps you manage your daily tasks with AI-powered suggestions.'),
        const SizedBox(height: 16),
        const Text('Features:'),
        const Text('• Smart categorized reminders'),
        const Text('• AI-powered suggestions'),
        const Text('• Beautiful statistics'),
        const Text('• Multi-language support'),
        const Text('• Dark/Light theme'),
      ],
    );
  }

  String _getThemeText(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'System';
    }
  }
}