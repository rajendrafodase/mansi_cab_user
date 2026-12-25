import 'package:flutter/material.dart';

class GTBottomSheet extends StatefulWidget {
  final Widget child;
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final Color? backgroundColor;
  final BorderRadiusGeometry? borderRadius;
  final bool snap;
  final List<double>? snapSizes;
  final Duration animationDuration;
  final Curve animationCurve;

  const GTBottomSheet({
    super.key,
    required this.child,
    this.initialChildSize = 0.3,
    this.minChildSize = 0.25,
    this.maxChildSize = 0.4,
    this.backgroundColor,
    this.borderRadius,
    this.snap = false,
    this.snapSizes,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeOut,
  }) : assert(
         initialChildSize >= minChildSize && initialChildSize <= maxChildSize,
       ),
       assert(minChildSize > 0 && minChildSize < 1),
       assert(maxChildSize > 0 && maxChildSize <= 1);

  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    double initialChildSize = 0.6,
    double minChildSize = 0.6,
    double maxChildSize = 0.9,
    Color? backgroundColor,
    BorderRadiusGeometry? borderRadius,
    bool snap = false,
    List<double>? snapSizes,
    Duration animationDuration = const Duration(milliseconds: 300),
    Curve animationCurve = Curves.easeOut,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => GTBottomSheet(
            initialChildSize: initialChildSize,
            minChildSize: minChildSize,
            maxChildSize: maxChildSize,
            backgroundColor: backgroundColor,
            borderRadius: borderRadius,
            snap: snap,
            snapSizes: snapSizes,
            animationDuration: animationDuration,
            animationCurve: animationCurve,
            child: child,
          ),
    );
  }

  @override
  State<GTBottomSheet> createState() => _DraggableBottomSheetState();
}

class _DraggableBottomSheetState extends State<GTBottomSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late DraggableScrollableController _scrollController;

  double _currentSize = 0.5;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _currentSize = widget.initialChildSize;
    _scrollController = DraggableScrollableController();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: widget.initialChildSize,
    );

    _scrollController.addListener(() {
      if (_scrollController.size != _currentSize) {
        setState(() {
          _currentSize = _scrollController.size;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _animateTo(double size) {
    _controller.animateTo(
      size,
      duration: widget.animationDuration,
      curve: widget.animationCurve,
    );
  }

  void _handleDragEnd(DraggableDetails details) {
    if (!widget.snap) return;

    final snapSizes =
        widget.snapSizes ??
        [widget.minChildSize, widget.initialChildSize, widget.maxChildSize];
    double closestSnap = snapSizes[0];

    for (double snapSize in snapSizes) {
      if ((_currentSize - snapSize).abs() <
          (_currentSize - closestSnap).abs()) {
        closestSnap = snapSize;
      }
    }

    _animateTo(closestSnap);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor =
        widget.backgroundColor ??
        theme.bottomSheetTheme.backgroundColor ??
        theme.cardColor;
    final borderRadius =
        widget.borderRadius ??
        const BorderRadius.vertical(top: Radius.circular(16));

    return GestureDetector(
      onVerticalDragUpdate: (details) {
        setState(() {
          _isDragging = true;
        });
      },
      onVerticalDragEnd: (details) {
        setState(() {
          _isDragging = false;
        });
        _handleDragEnd(details as DraggableDetails);
      },
      onTap: () {
        // Prevent clicks from passing through to underlying content
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return DraggableScrollableSheet(
            controller: _scrollController,
            initialChildSize: widget.initialChildSize,
            minChildSize: widget.minChildSize,
            maxChildSize: widget.maxChildSize,
            snap: widget.snap,
            snapSizes: widget.snapSizes,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: borderRadius,
                ),
                child: Column(
                  children: [
                    // Drag handle
                    Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 4),
                      child: Center(
                        child: Container(
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color:
                                _isDragging
                                    ? theme.colorScheme.onSurface.withOpacity(
                                      0.6,
                                    )
                                    : theme.colorScheme.onSurface.withOpacity(
                                      0.3,
                                    ),
                            borderRadius: BorderRadius.circular(2.5),
                          ),
                        ),
                      ),
                    ),

                    // Content with scroll
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: widget.child,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
