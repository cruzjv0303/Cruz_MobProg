import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

class NotificationItemData {
  const NotificationItemData({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // PALITAN DITO: 20 notifications na naka-connect sa post mo (Liked your post only).
  static final List<NotificationItemData> _notifications =
      <NotificationItemData>[
    NotificationItemData(
      name: 'Adrian Salim',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 2m ago',
    ),
    NotificationItemData(
      name: 'Robert Pineda',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 7m ago',
    ),
    NotificationItemData(
      name: 'Miguel Santos',
      post: 'Hello to my million fans around the world!',
      description: 'Liked your post • 12m ago', 
    ),
    NotificationItemData(
      name: 'Jes Fer Saco',
      post: 'Hello to my million fans around the world!',
      description: 'Commented on your post • 18m ago',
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
          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
          );
        },
      ),
    );
  }
}