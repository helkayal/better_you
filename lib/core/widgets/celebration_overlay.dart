import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../constants/app_strings.dart';

class CelebrationOverlay {
  static Future<void> show(BuildContext context) {
    final completer = Completer<void>();
    final overlayState = Overlay.of(context);
    late OverlayEntry overlayEntry;

    void remove() {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
        if (!completer.isCompleted) completer.complete();
      }
    }

    overlayEntry = OverlayEntry(
      builder: (context) {
        final screenWidth = MediaQuery.sizeOf(context).width;
        final theme = Theme.of(context);
        return Material(
          color: Colors.black.withValues(alpha: 0.75),
          child: InkWell(
            onTap: remove,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Lottie.asset(
                      'assets/lottie/congrats.json',
                      width: screenWidth,
                      repeat: false,
                      onLoaded: (composition) {
                        Future.delayed(composition.duration, remove);
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.celebrationTitle.tr(),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppStrings.celebrationSubtitle.tr(),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    overlayState.insert(overlayEntry);
    return completer.future;
  }
}
