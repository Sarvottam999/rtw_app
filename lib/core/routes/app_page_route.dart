import 'package:flutter/material.dart';

import '../constants/app_dimens.dart';

enum TransitionKind { slideRight, slideLeft, slideUp, fade }

/// One page route used everywhere so transitions are uniform and smooth.
class AppPageRoute<T> extends PageRouteBuilder<T> {
  AppPageRoute({
    required WidgetBuilder builder,
    super.settings,
    TransitionKind kind = TransitionKind.slideRight,
  }) : super(
         transitionDuration: AppDimens.transition,
         reverseTransitionDuration: AppDimens.transition,
         pageBuilder: (context, _, _) => builder(context),
         transitionsBuilder: (context, animation, secondary, child) {
           final curved = CurvedAnimation(
             parent: animation,
             curve: Curves.easeOutCubic,
             reverseCurve: Curves.easeInCubic,
           );
           Offset begin;
           switch (kind) {
             case TransitionKind.slideRight:
               begin = const Offset(0.12, 0);
             case TransitionKind.slideLeft:
               begin = const Offset(-0.12, 0);
             case TransitionKind.slideUp:
               begin = const Offset(0, 0.08);
             case TransitionKind.fade:
               begin = Offset.zero;
           }
           return FadeTransition(
             opacity: curved,
             child: SlideTransition(
               position: Tween(begin: begin, end: Offset.zero).animate(curved),
               child: child,
             ),
           );
         },
       );
}
