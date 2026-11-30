import 'package:flutter/material.dart';

import '../../routes.dart';

class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SubscriptionScreenRedirect();
  }
}

class SubscriptionScreenRedirect extends StatelessWidget {
  const SubscriptionScreenRedirect({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.subscription);
      }
    });
    return const Scaffold(body: SizedBox.shrink());
  }
}
