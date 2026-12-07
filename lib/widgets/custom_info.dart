import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:magalona_mobprog/constant.dart';
import 'package:magalona_mobprog/screens/detail_screen.dart';
import 'package:magalona_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';


class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.profileImage,
    this.postImage = '',
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
  });

  final String name;
  final String post;
  final String description;
  final String profileImage;
  final String postImage;
  final String date;
  final int numOfLikes;
  final bool atProfiles;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfiles) {
            debugPrint('Navigating to profile of $name');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: post,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: postImage,
                  profileImageUrl: profileImage,
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundImage:
                  profileImage.isNotEmpty ? AssetImage(profileImage) : null,
              child: profileImage.isEmpty ? const Icon(Icons.person) : null,
            ),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: fbDarkPrimary,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
          ),
      
      ),
    );
  }
  }