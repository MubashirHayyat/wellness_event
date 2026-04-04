import 'package:flutter/material.dart';

class BlogScreen extends StatelessWidget {
  const BlogScreen({super.key});

  static const _posts = <Map<String, String>>[
    {
      'title': 'When Your Mind Feels Overloaded',
      'teaser':
          'A simple 2-step coping reset to calm your inner state without forcing control.',
      'tag': 'Coping Strategy'
    },
    {
      'title': 'Online Activation: Heart Coherence',
      'teaser':
          'How brief guided activations can shift your emotional baseline in daily life.',
      'tag': 'Online Activation'
    },
    {
      'title': 'Healing Treatment Spotlight',
      'teaser':
          'What to expect from restorative sessions and why less can often be more.',
      'tag': 'Healing'
    },
    {
      'title': 'Diamond Crystalline Key Notes Intro',
      'teaser':
          'An introduction to teachings and mentoring pathways for deeper alignment.',
      'tag': 'Teaching'
    },
    {
      'title': 'Water Fasting & Walking Rhythms',
      'teaser':
          'Foundational guidelines that build discipline gently while keeping curiosity alive.',
      'tag': 'Program'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blog & Insights')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fresh insights, 2-3 times weekly',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'We share practical coping strategies regularly, with teaser-style guidance '
                    'that builds interest while keeping deeper methods for guided sessions.',
                  ),
                ],
              ),
            ),
          ),
          for (final post in _posts)
            Card(
              child: ListTile(
                leading: const Icon(Icons.article_outlined),
                title: Text(post['title']!),
                subtitle: Text(post['teaser']!),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        post['tag']!,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Opening detailed article (next phase).'),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

