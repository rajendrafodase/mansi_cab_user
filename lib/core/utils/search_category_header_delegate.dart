import 'package:flutter/material.dart';

class SearchCategoryHeaderDelegate
    extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  SearchCategoryHeaderDelegate({
    required this.child,
    required this.height,
  });

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    return SizedBox(
      height: height,
      child: child,
    );
  }

  @override
  bool shouldRebuild(
      covariant SearchCategoryHeaderDelegate oldDelegate,
      ) {
    return oldDelegate.height != height ||
        oldDelegate.child != child;
  }
}