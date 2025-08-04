import "dart:ui";
import 'package:flutter/material.dart';
import 'blend_mask.dart';

class GlossyWidget extends StatelessWidget {
  final Widget child;

  const GlossyWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 32,
            sigmaY: 32,
            tileMode: TileMode.mirror,
          ),
          child: BlendMask(
            opacity: 0.9,
            blendMode: BlendMode.dstATop,
            child: child,
          ),
        ),
        BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 32,
            sigmaY: 32,
            tileMode: TileMode.mirror,
          ),
          child: BlendMask(
            opacity: 0.9,
            blendMode: BlendMode.dstATop,
            child: child,
          ),
        ),
      ],
    );
  }
}
