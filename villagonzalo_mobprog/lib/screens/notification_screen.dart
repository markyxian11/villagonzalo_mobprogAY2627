import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => NotificationScreenState();
}

class NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: [
          const notif.CustomInformation(
            name: 'Arbi Fabillane',
            post: 'New Photo',
            description: 'Uploaded a new profile picture.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 11',
            numOfLikes: 100,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Denmark Jay Belleza',
            post: 'New Post',
            description: 'Shared a new post on the News Feed.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'assets/images/shy.jpg',
            date: 'October 12',
            numOfLikes: 150,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Marky Villagonzalo',
            post: 'New Post',
            description: 'Shared a new post on the News Feed.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 13',
            numOfLikes: 200,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jayson Ramirez',
            post: 'Comment',
            description: 'Commented on your photo.',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 14',
            numOfLikes: 50,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jayson Ramirez',
            post: 'Shared a Post',
            description: 'Shared a post with you.',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 15',
            numOfLikes: 75,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jesper Sev Murao',
            post: 'New Photo',
            description: 'Uploaded a new profile picture.',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 16',
            numOfLikes: 125,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jesper Sev Murao',
            post: 'New Post',
            description: 'Shared a new post on the News Feed.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 17',
            numOfLikes: 175,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jesper Sev Murao',
            post: 'Liked your post',
            description: 'Liked your recent post.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 18',
            numOfLikes: 200,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Mar Dodgie Alaman',
            post: 'Comment',
            description: 'Commented on your photo.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 19',
            numOfLikes: 25,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Mar Dodgie Alaman',
            post: 'Comment',
            description: 'Commented on your photo.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 20',
            numOfLikes: 30,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Ron Jacob Perez',
            post: 'Shared a Post',
            description: 'Shared a post with you.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 21',
            numOfLikes: 40,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Mar Dodgie Alaman',
            post: 'Comment',
            description: 'Commented on your photo.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 22',
            numOfLikes: 35,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Mar Dodgie Alaman',
            post: 'Comment',
            description: 'Commented on your photo.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 23',
            numOfLikes: 40,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Ron Jacob Perez',
            post: 'Shared a Post',
            description: 'Shared a post with you.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 24',
            numOfLikes: 50,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jesper Sev Murao',
            post: 'New Photo',
            description: 'Uploaded a new profile picture.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 25',
            numOfLikes: 60,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jesper Sev Murao',
            post: 'New Post',
            description: 'Shared a new post on the News Feed.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 26',
            numOfLikes: 70,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Jesper Sev Murao',
            post: 'Liked your post',
            description: 'Liked your recent post.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 27',
            numOfLikes: 80,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Mar Dodgie Alaman',
            post: 'Comment',
            description: 'Commented on your photo.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 28',
            numOfLikes: 90,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Akeesha Espiritu',
            post: 'Comment',
            description: 'Commented on your photo.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 29',
            numOfLikes: 100,
          ),
          const Divider(),

          const notif.CustomInformation(
            name: 'Akeesha Espiritu',
            post: 'Shared a Post',
            description: 'Shared a post with you.',
            profileImageUrl: 'https://picsum.photos/id/237/200/200',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            date: 'October 30',
            numOfLikes: 110,
          ),
          const Divider(),
        ],
      ),
    );
  }
}
