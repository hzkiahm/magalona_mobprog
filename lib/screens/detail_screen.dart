import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:magalona_mobprog/constant.dart';
import 'package:magalona_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
    this.isLiked = false,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  final bool isLiked;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likeCount;
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
    _isLiked = widget.isLiked;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  bool _isAssetPath(String path) => path.startsWith('assets/');

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        Navigator.pop(context, {
          'isLiked': _isLiked,
          'likeCount': _likeCount,
        });
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(widget.userName),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.imageUrl.isNotEmpty)
                _isAssetPath(widget.imageUrl)
                    ? Image.asset(
                        widget.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        widget.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setWidth(20),
                      backgroundImage: widget.profileImageUrl.isEmpty
                          ? null
                          : (_isAssetPath(widget.profileImageUrl)
                              ? AssetImage(widget.profileImageUrl)
                              : NetworkImage(widget.profileImageUrl)
                                  as ImageProvider),
                      child: widget.profileImageUrl.isEmpty
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: widget.date.isNotEmpty
                                  ? widget.date
                                  : widget.userName,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
                ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              if (widget.postContent.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ScreenUtil().setWidth(20),
                  ),
                  child: CustomText(
                    text: widget.postContent,
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                  ),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        Icons.thumb_up,
                        size: 16.sp,
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                      ),
                      label: CustomText(
                        text: _likeCount.toString(),
                        fontSize: 12.sp,
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                      ),
                    ),
                    CustomText(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: fbDarkPrimary,
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.redo,
                        size: 16.sp,
                        color: fbDarkPrimary,
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: 12.sp,
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                  ),
            ),
            ],
            ),
        ),
      ),
      ),
    );
  }
}
