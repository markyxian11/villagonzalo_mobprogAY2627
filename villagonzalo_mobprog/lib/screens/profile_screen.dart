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
                      image: AssetImage('assets/images/Thirdrema_city.jpg'),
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
                          'assets/images/sunraku.jpg',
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
                    text: 'Marky Villagonzalo',
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  Row(
                    children: [
                      CustomText(
                        text: '999',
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
                        text: '11',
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
          userName: 'Marky Villagonzalo',
          postContent: 'ML TAYO ERP',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl: 'assets/images/sunraku.jpg',
        ),
        PostCard(
          userName: 'Marky Villagonzalo',
          postContent: 'Test Post with Asset Image',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/Thirdrema_city.jpg',
          profileImageUrl: 'assets/images/sunraku.jpg',
        ),
        PostCard(
          userName: 'Marky Villagonzalo',
          postContent: 'Test Post with Network Image',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'https://picsum.photos/id/1025/600/400',
          profileImageUrl: 'assets/images/sunraku.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Undergraduate',
          post: 'National University',
          description: 'BS Information Technology - MWA',
          icon: Icon(
            Icons.school,
            size: ScreenUtil().setSp(35),
            color: FB_LIGHT_PRIMARY,
          ),
          date: '',
          numOfLikes: 0,
          atProfile: true,
        ),
        CustomInformation(
          name: 'Location',
          post: 'Manila',
          description: 'Philippines',
          icon: Icon(
            Icons.location_on,
            size: ScreenUtil().setSp(35),
            color: FB_LIGHT_PRIMARY,
          ),
          date: '',
          numOfLikes: 0,
          atProfile: true,
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Anime',
          description: 'Shangri-La Frontier',
          icon: Icon(
            Icons.movie,
            size: ScreenUtil().setSp(35),
            color: FB_LIGHT_PRIMARY,
          ),
          date: '',
          numOfLikes: 0,
          atProfile: true,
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
      children: [
        // Local Image 1 - Pencilgon
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset('assets/images/pencilgon.jpg', fit: BoxFit.cover),
        ),

        // Local Image 2 - Sunraku
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset('assets/images/sunraku.jpg', fit: BoxFit.cover),
        ),

        // Network Image 1 - Sunraku
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            'https://anime.shangrilafrontier.com/3rd/wp-content/themes/sf-anime-3rd-theme/assets/images/character/details/sunraku_001.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Center(child: Icon(Icons.broken_image));
            },
          ),
        ),

        // Network Image 2 - Pencilgon
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            'https://anime.shangrilafrontier.com/3rd/wp-content/themes/sf-anime-3rd-theme/assets/images/character/details/arthur_001.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Center(child: Icon(Icons.broken_image));
            },
          ),
        ),
      ],
    );
  }
}
