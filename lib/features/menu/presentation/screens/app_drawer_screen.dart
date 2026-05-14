import 'dart:io';

import 'package:gap/gap.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

import '../widgets/menu_group.dart';
import '../widgets/menu_item_tile.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../config/app_config.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import 'privacy_policy_screen.dart';
import 'terms_of_service_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      width: MediaQuery.sizeOf(context).width,
      backgroundColor: theme.colorScheme.surface,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Text(
                    AppStrings.appName.tr(),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Gap(24),
              MenuGroup(
                children: [
                  MenuItemTile(
                    icon: Icons.settings_rounded,
                    label: AppStrings.menuSettings.tr(),
                    last: true,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const Gap(20),
              MenuGroup(
                children: [
                  _tile(
                    context,
                    Icons.star_rounded,
                    AppStrings.menuRateApp,
                    onTap: () => _rateApp(context),
                  ),
                  _tile(
                    context,
                    Icons.share_rounded,
                    AppStrings.menuShareFriends,
                    onTap: () => _shareWithFriends(context),
                  ),
                  _tile(
                    context,
                    Icons.feedback_rounded,
                    AppStrings.menuSendFeedback,
                    onTap: () => _sendFeedback(context),
                  ),
                  _tile(
                    context,
                    Icons.lock_rounded,
                    AppStrings.menuPrivacyPolicy,
                    onTap: () =>
                        _navigateTo(context, const PrivacyPolicyScreen()),
                  ),
                  _tile(
                    context,
                    Icons.gavel_rounded,
                    AppStrings.menuTermsConditions,
                    last: true,
                    onTap: () =>
                        _navigateTo(context, const TermsOfServiceScreen()),
                  ),
                ],
              ),
              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }

  MenuItemTile _tile(
    BuildContext context,
    IconData icon,
    String label, {
    bool last = false,
    required VoidCallback onTap,
  }) {
    return MenuItemTile(
      icon: icon,
      label: label.tr(),
      last: last,
      onTap: onTap,
    );
  }

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Future<void> _rateApp(BuildContext context) async {
    try {
      final String url = Platform.isIOS
          ? AppConfig.appStoreUrl
          : AppConfig.playStoreUrl;
      debugPrint('Rating app with URL: $url');
      if (url.isEmpty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppStrings.menuActionAppStoreNotConfigured.tr())),
          );
        }
        return;
      }

      final uri = Uri.parse(url);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Error rating app: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(
          content: Text('${AppStrings.menuActionCouldNotOpenStore.tr()}: $e'),
        ));
      }
    }
  }

  Future<void> _shareWithFriends(BuildContext context) async {
    try {
      final String url = Platform.isIOS
          ? AppConfig.appStoreUrl
          : AppConfig.playStoreUrl;
      final String message = AppStrings.menuActionShareMessage.tr(
        namedArgs: {
          'appName': AppStrings.appName.tr(),
          'url': url,
        },
      );
      debugPrint('Sharing message: $message');

      await SharePlus.instance.share(ShareParams(text: message));
    } catch (e) {
      debugPrint('Error sharing: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(
          content: Text('${AppStrings.menuActionCouldNotShare.tr()}: $e'),
        ));
      }
    }
  }

  Future<void> _sendFeedback(BuildContext context) async {
    try {
      final Uri emailLaunchUri = Uri(
        scheme: 'mailto',
        path: AppConfig.developerEmail,
        queryParameters: {
          'subject': AppStrings.menuActionFeedbackSubject.tr(
            namedArgs: {'appName': AppStrings.appName.tr()},
          ),
        },
      );
      debugPrint('Sending feedback to: ${AppConfig.developerEmail}');

      final bool launched = await launchUrl(emailLaunchUri);
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(AppStrings.menuActionNoEmailApp.tr())));
      }
    } catch (e) {
      debugPrint('Error sending feedback: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(
          content: Text('${AppStrings.menuActionCouldNotOpenEmail.tr()}: $e'),
        ));
      }
    }
  }
}
