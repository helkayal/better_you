import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/full_page_dialog.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FullPageDialog(
      title: AppStrings.menuPrivacyPolicy.tr(),
      content: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(AppStrings.privacyIntroductionTitle.tr()),
            _sectionBody(AppStrings.privacyIntroductionBody.tr()),
            _sectionTitle(AppStrings.privacyInformationCollectTitle.tr()),
            _sectionBody(AppStrings.privacyInformationCollectBody.tr()),
            _sectionTitle(AppStrings.privacyHowWeUseTitle.tr()),
            _sectionBody(AppStrings.privacyHowWeUseBody.tr()),
            _sectionTitle(AppStrings.privacyDataStorageTitle.tr()),
            _sectionBody(AppStrings.privacyDataStorageBody.tr()),
            _sectionTitle(AppStrings.privacyThirdPartyServicesTitle.tr()),
            _sectionBody(AppStrings.privacyThirdPartyServicesBody.tr()),
            _sectionTitle(AppStrings.privacyPushNotificationsTitle.tr()),
            _sectionBody(AppStrings.privacyPushNotificationsBody.tr()),
            _sectionTitle(AppStrings.privacyDataRetentionTitle.tr()),
            _sectionBody(AppStrings.privacyDataRetentionBody.tr()),
            _sectionTitle(AppStrings.privacyChildrenPrivacyTitle.tr()),
            _sectionBody(AppStrings.privacyChildrenPrivacyBody.tr()),
            _sectionTitle(AppStrings.privacyChangesPrivacyPolicyTitle.tr()),
            _sectionBody(AppStrings.privacyChangesPrivacyPolicyBody.tr()),
            _sectionTitle(AppStrings.privacyContactUsTitle.tr()),
            _sectionBody(AppStrings.privacyContactUsBody.tr()),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          return Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          );
        },
      ),
    );
  }

  Widget _sectionBody(String body) {
    return Builder(
      builder: (context) {
        final theme = Theme.of(context);
        return Text(
          body,
          style: theme.textTheme.bodyMedium?.copyWith(
            height: 1.6,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        );
      },
    );
  }
}
