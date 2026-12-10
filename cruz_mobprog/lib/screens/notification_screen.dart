import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationItemData {
  const NotificationItemData({
    required this.name,
    required this.post,
    required this.description,
    this.imageSource,
  });

  final String name;
  final String post;
  final String description;
  final String? imageSource;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static final List<NotificationItemData> _notifications =
      <NotificationItemData>[
    NotificationItemData(
      name: 'Adrian Salim',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 2m ago',
      // Local asset image test
      imageSource: 'assets/images/jay_avatar.png',
    ),
    NotificationItemData(
      name: 'Robert Pineda',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 7m ago',
      // Network image URL test
      imageSource: 'https://picsum.photos/id/1062/200/200',
    ),
    NotificationItemData(
      name: 'Miguel Santos',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 12m ago',
      // Empty string upang ma-test ang fallback
      imageSource: '',
    ),
    NotificationItemData(
      name: 'Jes Fer Saco',
      post: 'Hello to my million fans around the world!',
      description: 'Commented on your post • 18m ago',
      // Null upang ma-test ang fallback
      imageSource: null,
    ),
    NotificationItemData(
      name: 'Rafael Mendoza',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 25m ago',
    ),
    NotificationItemData(
      name: 'Marc Castillo',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 33m ago',
    ),
    NotificationItemData(
      name: 'Daniel Aquino',
      post: 'Hello to my million fans around the world!',
      description: 'Commented on your post • 41m ago',
    ),
    NotificationItemData(
      name: 'Sophia Ramos',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 49m ago',
    ),
    NotificationItemData(
      name: 'Rey Vargas',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 58m ago',
    ),
    NotificationItemData(
      name: 'Patricia Flores',
      post: 'Hello to my million fans around the world!',
      description: 'Commented on your post • 1h ago',
    ),
    NotificationItemData(
      name: 'Josephine Cruz',
      post: 'Hello to my million fans around the world!',
      description: 'Commented on your post • 1h ago',
    ),
    NotificationItemData(
      name: 'Justin de Dios',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 2h ago',
    ),
    NotificationItemData(
      name: 'Kelly Pielago',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 2h ago',
    ),
    NotificationItemData(
      name: 'Kiefer Ravena',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 3h ago',
    ),
    NotificationItemData(
      name: 'Isaiah Otilano',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 4h ago',
    ),
    NotificationItemData(
      name: 'Sean Monton',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 5h ago',
    ),
    NotificationItemData(
      name: 'Lyxander Datu',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 6h ago',
    ),
    NotificationItemData(
      name: 'Tomas Tabuyan',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 7h ago',
    ),
    NotificationItemData(
      name: 'Khloe Ramirez',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 8h ago',
    ),
    NotificationItemData(
      name: 'Nheil Aleta',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 9h ago',
    ),
  ];

  ImageProvider? _resolveImageProvider(String? source) {
    if (source == null || source.trim().isEmpty) {
      return null;
    }
    final trimmed = source.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return NetworkImage(trimmed);
    }
    return AssetImage(trimmed);
  }

  Widget _buildNotificationLeading(String? source) {
    final provider = _resolveImageProvider(source);
    return CircleAvatar(
      radius: 20.r,
      backgroundColor: Colors.grey[200],
      backgroundImage: provider,
      onBackgroundImageError:
          provider != null ? (exception, stackTrace) {} : null,
      child: provider == null
          ? const Icon(Icons.notifications, color: Colors.grey)
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.CustomInfo(
            name: item.name,
            post: item.post,
            description: item.description,
            icon: _buildNotificationLeading(item.imageSource),
          );
        },
      ),
    );
  }
}