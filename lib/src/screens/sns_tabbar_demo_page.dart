import 'package:flutter/material.dart';

import '../tabs/explore_tab.dart';
import '../tabs/home_feed_tab.dart';
import '../tabs/profile_tab.dart';

class SnsTabBarDemoPage extends StatelessWidget {
  const SnsTabBarDemoPage({super.key});

  static const _tabs = <Tab>[
    Tab(icon: Icon(Icons.home_outlined), text: 'Home'),
    Tab(icon: Icon(Icons.explore_outlined), text: 'Explore'),
    Tab(icon: Icon(Icons.person_outline), text: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TabBar Lab'),
              SizedBox(height: 2),
              Text(
                'SNS demo for Flutter study',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          actions: [
            Builder(
              builder: (context) {
                return IconButton(
                  tooltip: 'Go to Explore',
                  onPressed: () => DefaultTabController.of(context).animateTo(1),
                  icon: const Icon(Icons.travel_explore),
                );
              },
            ),
          ],
          bottom: TabBar(
            tabs: _tabs,
            indicatorWeight: 3,
            labelStyle: const TextStyle(fontWeight: FontWeight.w700),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        body: const TabBarView(
          children: [
            HomeFeedTab(),
            ExploreTab(),
            ProfileTab(),
          ],
        ),
      ),
    );
  }
}
