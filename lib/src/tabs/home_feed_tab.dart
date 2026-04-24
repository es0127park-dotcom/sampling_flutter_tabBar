import 'package:flutter/material.dart';

import '../data/demo_data.dart';

class HomeFeedTab extends StatefulWidget {
  const HomeFeedTab({super.key});

  @override
  State<HomeFeedTab> createState() => _HomeFeedTabState();
}

class _HomeFeedTabState extends State<HomeFeedTab>
    with AutomaticKeepAliveClientMixin<HomeFeedTab> {
  final Set<int> _likedIndexes = <int>{};

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _GuideCard(
          title: 'Home tab study point',
          description:
              'This tab shows how TabBarView can display a list screen and keep '
              'interaction state when you move to another tab and come back.',
        ),
        const SizedBox(height: 16),
        for (var index = 0; index < demoPosts.length; index++) ...[
          _PostCard(
            author: demoPosts[index].author,
            location: demoPosts[index].location,
            caption: demoPosts[index].caption,
            likes: demoPosts[index].likes + (_likedIndexes.contains(index) ? 1 : 0),
            isLiked: _likedIndexes.contains(index),
            onLikePressed: () {
              setState(() {
                if (!_likedIndexes.add(index)) {
                  _likedIndexes.remove(index);
                }
              });
            },
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(description),
        ],
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({
    required this.author,
    required this.location,
    required this.caption,
    required this.likes,
    required this.isLiked,
    required this.onLikePressed,
  });

  final String author;
  final String location;
  final String caption;
  final int likes;
  final bool isLiked;
  final VoidCallback onLikePressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                  child: Text(author.characters.first.toUpperCase()),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        author,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(location),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onLikePressed,
                  icon: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? Colors.red : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFFB7E4C7), Color(0xFFFCE1A8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.image_outlined, size: 56),
            ),
            const SizedBox(height: 16),
            Text(caption),
            const SizedBox(height: 12),
            Text(
              '$likes likes',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
