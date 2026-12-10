import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/wallpaper_jj.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(
                            'assets/images/jay_avatar.png',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'John Joseph Cruz',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '12.3M',
                          fontSize: ScreenUtil().setSp(15),
                          color: AppColors.tambayanBP,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '450',
                          fontSize: ScreenUtil().setSp(15),
                          color: AppColors.tambayanBP,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Material(
                color: AppColors.white,
                child: TabBar(
                  indicatorColor: AppColors.tambayanBP,
                  tabs: [
                    Tab(
                      child: CustomText(
                        text: 'Posts',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomText(
                        text: 'About',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomText(
                        text: 'Photos',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  final List<Map<String, dynamic>>_profilePosts = [
  {
    'authorName': 'John Joseph Cruz',
    'date': 'December 8, 2026',
    'text': 'Tambayan Magingaayyyyyyyy!',
    'likes': 100,
    'comments': 13,
    'shares': 2,
    'isLiked': false,
    'avatarAsset': 'assets/images/jay_avatar.png',
    'imageAsset': null,
  },
  {
    'authorName': 'John Joseph Cruz',
    'date': 'December 6, 2026',
    'text':
        'Basa man ang lupa sa hagupit ng langit, higit na giniginaw ang dibdib sa iyong pananahimik.',
    'likes': 157,
    'comments': 55,
    'shares': 43,
    'isLiked': false,
    'avatarAsset': 'assets/images/jay_avatar.png',
    'imageAsset': 'assets/images/post2.png',
  },
  {
    'authorName': 'John Joseph Cruz',
    'date': 'December 7, 2026',
    'text':
        'Walang tatalo sa sarap ng tapsilog sa umaga, lalo na kung may kasamang kape at magandang tanawin.',
    'likes': 130,
    'comments': 8,
    'shares': 3,
    'isLiked': false,
    'avatarAsset': 'assets/images/jay_avatar.png',
    'imageAsset': 'assets/images/post3.png',
  },
];

void _toggleProfileLike(int index) {
  setState(() {
    final currentlyLiked = _profilePosts[index]['isLiked'] as bool;
    final currentLikes = _profilePosts[index]['likes'] as int;
    _profilePosts[index]['isLiked'] = !currentlyLiked;
    _profilePosts[index]['likes'] =
        currentlyLiked ? currentLikes - 1 : currentLikes + 1;
  });
}

Widget _posts() {
  return Column(
    children: List.generate(_profilePosts.length, (index) {
      final post = _profilePosts[index];
      return PostCard(
        authorName: post['authorName'] as String,
        date: post['date'] as String,
        text: post['text'] as String,
        likes: post['likes'] as int,
        comments: post['comments'] as int,
        shares: post['shares'] as int,
        isLiked: post['isLiked'] as bool,
        avatarAsset: post['avatarAsset'] as String?,
        imageAsset: post['imageAsset'] as String?,
        onLike: () => _toggleProfileLike(index),
      );
    }),
  );
}

  

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Student Developer',
          description: 'Flutter & Web Lab Projects',
          icon: Icon(Icons.work, size: ScreenUtil().setSp(35)),
        ),
        CustomInfo(
          name: 'Studied at',
          post: 'National University',
          description: 'BSIT-MWA • AY 2026-2027',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
        ),
        CustomInfo(
          name: 'Lives in',
          post: 'Pasig, Metro Manila',
          description: 'Tambayan Main',
          icon: Icon(Icons.location_on, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(8),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/post2.png',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/photo1.png',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/photo2.png',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/photo3.png',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}