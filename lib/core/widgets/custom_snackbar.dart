import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

enum SnackType { success, error, warning, info }

class CustomSnackbar {
  static void show({
    String title='Info',
    required String message,
    SnackType type = SnackType.info,
    Duration duration = const Duration(seconds: 2),
  }) {
    final overlayState = Context().navigatorKey.currentState?.overlay;

    if (overlayState == null) return;

    late OverlayEntry overlayEntry;
    Timer? timer;
    Color bgColor;
    Color iconColor;
    IconData icon;

    switch (type) {
      case SnackType.success:
        bgColor = const Color(0xff1E293B);
        iconColor = Colors.green;
        icon = Icons.check_circle;
        title='Success';
        break;

      case SnackType.error:
        bgColor = const Color(0xff1E293B);
        iconColor = Colors.red;
        icon = Icons.error;
        title='Failed';
        break;

      case SnackType.warning:
        bgColor = const Color(0xff1E293B);
        iconColor = Colors.orange;
        icon = Icons.warning;
        title='Warning';
        break;

      case SnackType.info:
        bgColor = const Color(0xff1E293B);
        iconColor = Colors.blue;
        icon = Icons.info;
        title='Information';
        break;
    }

    overlayEntry = OverlayEntry(
      builder: (context) => _AnimatedSnackbar(
        title: title,
        message: message,
        bgColor: bgColor,
        iconColor: iconColor,
        icon: icon,
        duration: duration,
        onDismiss: () {
          timer?.cancel();

          if (overlayEntry.mounted) {
            overlayEntry.remove();
          }
        },
      ),
    );

    overlayState.insert(overlayEntry);

    timer = Timer(duration, () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }
}

class _AnimatedSnackbar extends StatefulWidget {
  final String title;
  final String message;
  final Color bgColor;
  final Color iconColor;
  final IconData icon;
  final Duration duration;
  final VoidCallback onDismiss;
  final bool isTop;

  const _AnimatedSnackbar({
    required this.title,
    required this.message,
    required this.bgColor,
    required this.iconColor,
    required this.icon,
    required this.duration,
    required this.onDismiss,
    this.isTop = true,
  });

  @override
  State<_AnimatedSnackbar> createState() => _AnimatedSnackbarState();
}

class _AnimatedSnackbarState extends State<_AnimatedSnackbar>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _offsetAnimation;
  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _slideController.forward();
    _progressController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.isTop
          ? MediaQuery.of(context).padding.top + 10
          : null,
      bottom: widget.isTop ? null : 20,
      left: 20,
      right: 20,
      child: SafeArea(
        child: SlideTransition(
          position: _offsetAnimation,
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                color: widget.bgColor,
                borderRadius: BorderRadius.circular(GTSize.padding16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(GTSize.padding10),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: widget.iconColor.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.icon,
                            color: widget.iconColor,
                            size: 26,
                          ),
                        ),
        
                        const SizedBox(width: 14),
        
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
        
                              const SizedBox(height: 4),
        
                              Text(
                                widget.message,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
        
                        GestureDetector(
                          onTap: widget.onDismiss,
                          child: const Icon(
                            Icons.close,
                            color: Colors.white70,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
        
                  /// Bottom Progress Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal:GTSize.padding10),
                    child: AnimatedBuilder(
                      animation: _progressController,
                      builder: (context, child) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            height: 4,
                            width:
                                MediaQuery.of(context).size.width *
                                (1 - _progressController.value),
                            decoration: BoxDecoration(
                              color: widget.iconColor,
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(18),
                                bottomRight: Radius.circular(18),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
