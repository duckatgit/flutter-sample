import 'package:flutter/material.dart';

screenTransition(child) {
  return PageRouteBuilder(
    pageBuilder: (c, a1, a2) => child,
    // transitionsBuilder: (c, anim, a2, child) => FadeTransition(
    //   opacity: anim,
    //   child: child,
    // ),
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 400),
  );
}
