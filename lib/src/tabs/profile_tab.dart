import 'package:flutter/material.dart';

import '../data/demo_data.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab>
    with AutomaticKeepAliveClientMixin<ProfileTab> {
  late final TextEditingController _bioController;
  int _selectedView = 0;
  bool _isPrivate = false;

  @override
  void initState() {
    super.initState();
    _bioController = TextEditingController(
      text: 'Building a TabBar study demo one widget at a time.',
    );
  }

  @override
  void dispose() {
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    const labels = ['Posts', 'Saved', 'Tagged'];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const CircleAvatar(radius: 34, child: Icon(Icons.person, size: 34)),
            const SizedBox(width: 16),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  for (final stat in profileStats)
                    Column(
                      children: [
                        Text(
                          stat.value,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(stat.label),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          'Profile draft',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _bioController,
          maxLines: 3,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Write a short intro',
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: List.generate(labels.length, (index) {
            return ChoiceChip(
              label: Text(labels[index]),
              selected: _selectedView == index,
              onSelected: (_) {
                setState(() {
                  _selectedView = index;
                });
              },
            );
          }),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          value: _isPrivate,
          contentPadding: EdgeInsets.zero,
          title: const Text('Private profile'),
          subtitle: const Text('Toggle this and switch tabs to check state retention.'),
          onChanged: (value) {
            setState(() {
              _isPrivate = value;
            });
          },
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Selected view: ${labels[_selectedView]}\n'
            'Draft bio length: ${_bioController.text.length} characters\n'
            'Private mode: ${_isPrivate ? 'On' : 'Off'}',
          ),
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
