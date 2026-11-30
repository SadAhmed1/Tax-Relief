import 'package:flutter/material.dart';

/// Standard header: leading circle button, centered logo/title, trailing action.
class AiChatHeader extends StatelessWidget {
  final Widget? leading;
  final Widget? center;
  final Widget? trailing;
  final double horizontalPadding;

  const AiChatHeader({
    super.key,
    this.leading,
    this.center,
    this.trailing,
    this.horizontalPadding = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: SizedBox(
        height: 41,
        child: Row(
          children: [
            SizedBox(width: 40, child: leading),
            Expanded(child: Center(child: center)),
            SizedBox(width: 40, child: trailing),
          ],
        ),
      ),
    );
  }
}
