import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/full_page_dialog.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FullPageDialog(
      title: AppStrings.menuTermsConditions.tr(),
      content: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(AppStrings.termsAcceptanceTitle.tr()),
            _sectionBody(AppStrings.termsAcceptanceBody.tr()),
            _sectionTitle(AppStrings.termsServiceDescriptionTitle.tr()),
            _sectionBody(AppStrings.termsServiceDescriptionBody.tr()),
            _sectionTitle(AppStrings.termsUserResponsibilitiesTitle.tr()),
            _sectionBody(AppStrings.termsUserResponsibilitiesBody.tr()),
            _sectionTitle(AppStrings.termsIntellectualPropertyTitle.tr()),
            _sectionBody(AppStrings.termsIntellectualPropertyBody.tr()),
            _sectionTitle(AppStrings.termsUserContentTitle.tr()),
            _sectionBody(AppStrings.termsUserContentBody.tr()),
            _sectionTitle(AppStrings.termsPrivacyTitle.tr()),
            _sectionBody(AppStrings.termsPrivacyBody.tr()),
            _sectionTitle(AppStrings.termsLimitationLiabilityTitle.tr()),
            _sectionBody(AppStrings.termsLimitationLiabilityBody.tr()),
            _sectionTitle(AppStrings.termsDisclaimerWarrantiesTitle.tr()),
            _sectionBody(AppStrings.termsDisclaimerWarrantiesBody.tr()),
            _sectionTitle(AppStrings.termsTerminationTitle.tr()),
            _sectionBody(AppStrings.termsTerminationBody.tr()),
            _sectionTitle(AppStrings.termsChangesTermsTitle.tr()),
            _sectionBody(AppStrings.termsChangesTermsBody.tr()),
            _sectionTitle(AppStrings.termsGoverningLawTitle.tr()),
            _sectionBody(AppStrings.termsGoverningLawBody.tr()),
            _sectionTitle(AppStrings.termsContactInformationTitle.tr()),
            _sectionBody(AppStrings.termsContactInformationBody.tr()),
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
