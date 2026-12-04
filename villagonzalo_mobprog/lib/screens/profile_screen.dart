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

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final TabController _tabController;
  int _lastTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_handleTabChange);
  }

  void _handleTabChange() {
    if (_tabController.index != _lastTabIndex) {
      _lastTabIndex = _tabController.index;
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        controller: _scrollController,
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
                      image: NetworkImage(
                        'https://picsum.photos/id/1018/800/400',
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
                        backgroundImage: NetworkImage(
                          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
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
                    text: 'Cyrus Rj Robles',
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  Row(
                    children: [
                      CustomText(
                        text: '1M',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomText(
                        text: 'followers',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      Icon(
                        Icons.circle,
                        size: ScreenUtil().setSp(5),
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: '1',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomText(
                        text: 'following',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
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
            TabBar(
              controller: _tabController,
              indicatorColor: FB_DARK_PRIMARY,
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
            SizedBox(
              height: ScreenUtil().setHeight(2000),
              child: TabBarView(
                controller: _tabController,
                children: [_posts(), _about(), _photos()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/owl.jpg',
          profileImageUrl: 'assets/images/owl.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        CustomInformation(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT MWA',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2001',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://picsum.photos/id/237/400/400',
          fit: BoxFit.cover,
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://picsum.photos/id/1025/400/400',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: const DecorationImage(
              image: NetworkImage(
                'https://picsum.photos/id/1074/400/400',
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}