import 'package:flutter/material.dart';

import '../../../../core/widgets/empty_state.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community')),
      body: const EmptyState(
        title: 'Community feed (MVP)',
        message:
            'This MVP includes a simple feed placeholder. Next: wire mock posts, comments, and reactions.',
        icon: Icons.forum_outlined,
      ),
    );
  }
}

