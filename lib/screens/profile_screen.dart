import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:magalona_mobprog/constant.dart';
import 'package:magalona_mobprog/widgets/custom_button.dart';
import 'package:magalona_mobprog/widgets/custom_info.dart';
import 'package:magalona_mobprog/widgets/custom_text.dart';
import 'package:magalona_mobprog/widgets/post_card.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget{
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
                      image: NetworkImage(
                        'https://i.pinimg.com/736x/1e/59/e0/1e59e079b0e92b6846676f3905217ebd.jpg',
                      ),                    
                      fit: BoxFit.cover
                    )
                  ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 45,
                            backgroundImage: NetworkImage(
                              'https://github.com/hzkiahm/magalona_mobprog/blob/main/assets/icons/hm.png?raw=true',
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(Icons.edit, color: Colors.white, size: 20),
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
                      text: 'Hezekiah Magalona',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      Row(
                        children: [
                          CustomText(
                            text: '3k',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomText(
                            text: 'Followers',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.grey,
                            fontWeight: FontWeight.w100,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(20)),
                          Icon(
                            Icons.circle,
                            size: ScreenUtil().setSp(5),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(20)),
                          CustomText(
                            text: '500',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomText(
                            text: 'Following',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.grey,
                            fontWeight: FontWeight.w100,
                          ),  
                        ],
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      Row(
                        children: [
                          CustomButton(
                            buttonName: "Follow",
                            onPressed: () {
                              // Handle follow button press
                            },
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomButton(
                            buttonName: "Message",
                            onPressed: () {
                              // Handle message button press
                            },
                            buttonType: 'outlined',
                          ),
                        ],
                      ),
                                  ],
                                ),
                              ),
                              SizedBox(height: ScreenUtil().setHeight(20)),
                              TabBar(
                                indicatorColor: fbDarkPrimary,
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
                            child: TabBarView(children: [_posts(), _about(), _photos()]),
                          ),
                        ],
                        ),
        ),
                    ),
                  );
                  }
                  Widget _posts() {
                    return Column(
                      children: [
                        PostCard(
                          userName: 'Victor Von Doom',
                          postContent: 'Exploring the mysteries of the multiverse!',
                          date: 'Today at 10:30 AM',
                          numOfLikes: 1200, 
                          avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed-Victor', 
                          hasImage: false, 
                          profileImage: '',             
                        ),
                        PostCard(
                          userName: 'Victor Von Doom',
                          postContent: 'Unveiling the secrets of time travel!',
                          date: 'Yesterday at 3:45 PM',
                          numOfLikes: 850, 
                          avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed-Victor', 
                          hasImage: false, 
                          profileImage: '',          
                        ),
                        PostCard(
                          userName: 'Victor Von Doom',
                          postContent: 'Mastering the art of interdimensional diplomacy!',
                          date: '2 days ago at 1:15 PM',
                          numOfLikes: 950, 
                          avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed-Victor', 
                          hasImage: false, 
                          profileImage: '',          
                        ),
                      ],
                    );
                  }
                }
                Widget _about() {
                  return Column(
                    children: [
                      CustomInfo(
                        name:'Works',
                        post: "King of Latvernia",
                        description: "Ruler of the nation of Latvernia",
                        avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed-Victor', 
                        profileImage: '',
                        ),
                        CustomInfo(
                        name:'Education',
                        post: "Doctorate in Science",
                        description: "Studied at Empire State University",
                        avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed-Victor', 
                        profileImage: '',
                        ),
                        CustomInfo(
                        name:'Hobbies',
                        post: "Inventing and experimenting",
                        description: "Passionate about scientific research and innovation",
                        avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed-Victor', 
                        profileImage: '',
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
                   children: <Widget> [
                    Image.network( 
                    'https://picsum.photos/seed/photo1/200/200', 
                    fit: BoxFit.cover,
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.teal[100],
                      child: Image.network(
                      'https://picsum.photos/seed/photo2/200/200',
                    ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.teal[200],
                      child: Image.network(
                      'https://picsum.photos/seed/photo3/200/200',
                    ),
                    ),
                   ]  
                  );
                } 