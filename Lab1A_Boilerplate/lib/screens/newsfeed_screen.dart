import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.avatarAsset,
    this.imageAsset,
    this.isLiked = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? imageAsset;
  final String? avatarAsset;
  bool isLiked;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'John Joseph Cruz',
      date: 'November 23, 2026',
      text: 'Hello to my million fans around the world!',
      likes: 999,
      comments: 42,
      shares: 5,
      avatarAsset: 'assets/images/jay_avatar.png',
      imageAsset: null,
    ),
    Post(
      authorName: "Bryannica Nepomuceno",
      date: 'November 22, 2026',
      text: 'init much!',
      likes: 200,
      comments: 15,
      shares: 3,
      avatarAsset: 'assets/images/bry_avatar.png',
      imageAsset: 'assets/images/bry_post.png',
    ),
    Post(
      authorName: "Lebron James",
      date: 'November 25, 2026',
      text: 'Only water buffaloes get old.\n25 PTS | 10 REB | 12 AST | 4/6 3PT',
      likes: 545,
      comments: 30,
      shares: 11,
      avatarAsset: 'assets/images/lbj_avatar.png',
      imageAsset: 'assets/images/lbj_post.png',
    ),
    Post(
      authorName: "Joe Burrow",
      date: 'November 27, 2026',
      text: 'In my veins runs the blood of a Bengal Tiger.',
      likes: 628,
      comments: 45,
      shares: 18,
      avatarAsset: 'assets/images/joe_avatar.png',
      imageAsset: 'assets/images/joe_post.png',
    ),
    Post(
      authorName: "Kevin Quiambao",
      date: 'November 29, 2026',
      text: 'Sorry mga kababayan, bawi tayo next window.🇵🇭',
      likes: 342,
      comments: 20,
      shares: 14,
      avatarAsset: 'assets/images/kq_avatar.png',
      imageAsset: 'assets/images/kq_post.png',
    ),

    Post(
      authorName: "Jhon Kelly Pielago",
      date: 'November 22, 2026',
      text: 'Ticket secured sa binyag ni Mhot.',
      likes: 158,
      comments: 10,
      shares: 5,
      avatarAsset: 'assets/images/kelly_avatar.png',
      imageAsset: 'assets/images/kelly_post.png',
    ),
    Post(
      authorName: "Stephen Curry",
      date: 'November 18, 2026',
      text: 'Ooooopppppssssss!',
      likes: 832,
      comments: 25,
      shares: 35,
      avatarAsset: 'assets/images/steph_avatar.png',
      imageAsset: 'assets/images/steph_post.png',
    ),
    Post(
      authorName: "Josh Allen",
      date: 'November 20, 2026',
      text: 'Let\'s go Buffalo!',
      likes: 419,
      comments: 18,
      shares: 78,
      avatarAsset: 'assets/images/josh_avatar.png',
      imageAsset: 'assets/images/josh_post.png',
    ),
    Post(
      authorName: "Vico Sotto",
      date: 'November 29, 2026',
      text: 'Parating na ang mga pamaskong handog mga Pasiguenyo!🎄🎁',
      likes: 775,
      comments: 102,
      shares: 199,
      avatarAsset: 'assets/images/vico_avatar.png',
      imageAsset: 'assets/images/vico_post.png',
    ),
    Post(
      authorName: "Justin Jefferson",
      date: 'November 24, 2026',
      text: '1v3 and I still came out on top!💪🏽',
      likes: 332,
      comments: 122,
      shares: 88,
      avatarAsset: 'assets/images/justin_avatar.png',
      imageAsset: 'assets/images/justin_post.png',
    ),
    
  ];

  void _likePost(int index) {
    setState(() {
      if (_posts[index].isLiked) {
        _posts[index].likes -= 1;
        _posts[index].isLiked = false;
      } else {
        _posts[index].likes += 1;
        _posts[index].isLiked = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          comments: post.comments,
          shares: post.shares,
          likes: post.likes,
          isLiked: post.isLiked,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
