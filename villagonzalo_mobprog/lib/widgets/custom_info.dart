import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Icon? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  Widget _buildImage() {
    // Display the custom icon if one was provided.
    if (icon != null) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.grey[300],
        child: icon,
      );
    }

    // Display a profile placeholder if no image was provided.
    if (imageUrl.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.grey[300],
        child: const Icon(Icons.person, color: Colors.grey),
      );
    }

    final imageProvider = imageUrl.startsWith('http')
        ? NetworkImage(imageUrl) as ImageProvider
        : AssetImage(imageUrl);

    return CircleAvatar(
      radius: ScreenUtil().setSp(20),
      backgroundColor: Colors.grey[300],
      backgroundImage: imageProvider,
      onBackgroundImageError: (exception, stackTrace) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImage(),

          SizedBox(width: ScreenUtil().setWidth(12)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(13),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Posted: $post',
                  style: TextStyle(fontSize: ScreenUtil().setSp(11)),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(11),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          Icon(Icons.more_horiz, size: ScreenUtil().setSp(20)),
        ],
      ),
    );
  }
}
