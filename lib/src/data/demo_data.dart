import '../models/explore_item.dart';
import '../models/post.dart';
import '../models/profile_stat.dart';

const demoPosts = <Post>[
  Post(
    author: 'mira.dev',
    location: 'Seoul Forest',
    caption: 'Morning sketch notes and a small Flutter layout experiment.',
    likes: 128,
  ),
  Post(
    author: 'jay.codes',
    location: 'Mapo',
    caption: 'Testing a reusable card UI before wiring it into TabBarView.',
    likes: 245,
  ),
  Post(
    author: 'nari.ui',
    location: 'Yeonnam',
    caption: 'Saved a few color references for the profile tab redesign.',
    likes: 312,
  ),
];

const demoExploreItems = <ExploreItem>[
  ExploreItem(title: 'Travel Reels', category: 'Travel', accentHex: 0xFFDB7A50),
  ExploreItem(title: 'Cafe Interiors', category: 'Design', accentHex: 0xFF5E8B7E),
  ExploreItem(title: 'Daily Outfit', category: 'Fashion', accentHex: 0xFF7E6FB7),
  ExploreItem(title: 'Quick Recipes', category: 'Food', accentHex: 0xFFE09F3E),
  ExploreItem(title: 'Study Desk', category: 'Lifestyle', accentHex: 0xFF3D5A80),
  ExploreItem(title: 'Phone Photos', category: 'Photography', accentHex: 0xFFB56576),
];

const profileStats = <ProfileStat>[
  ProfileStat(label: 'Posts', value: '24'),
  ProfileStat(label: 'Followers', value: '1.2K'),
  ProfileStat(label: 'Following', value: '189'),
];
