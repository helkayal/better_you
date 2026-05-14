import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../core/di/di.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/widgets/app_dialog.dart';

Future<void> checkAndShowPermissionDialog(BuildContext context) async {
  final granted = await sl<NotificationService>().isPermissionGranted();
  if (!granted && context.mounted) {
    AppDialog.show(
      context,
      title: AppStrings.notificationPermissionTitle.tr(),
      body: AppStrings.notificationPermissionMessage.tr(),
      confirmText: AppStrings.done.tr(),
      onConfirm: () {},
    );
  }
}
