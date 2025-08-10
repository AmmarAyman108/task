import 'package:flutter/material.dart';
import 'package:task/core/constants/app_colors.dart';
import 'package:task/core/widgets/toast_widget.dart';

extension ThemesHelper on BuildContext {
  void showToast(String message, {bool isError = false}) {
    final overlay = Overlay.of(this);
    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: 50.0,
          left: MediaQuery.sizeOf(context).width * 0.1,
          right: MediaQuery.sizeOf(context).width * 0.1,
          child: Material(
            color: Colors.transparent,
            child: ToastWidget(
              message: message,
              color:
                  isError
                      ? const Color.fromARGB(255, 207, 0, 0)
                      : AppColors.blueColor,
              onDisappear: () => overlayEntry.remove(),
            ),
          ),
        );
      },
    );

    overlay.insert(overlayEntry);
  }
}
