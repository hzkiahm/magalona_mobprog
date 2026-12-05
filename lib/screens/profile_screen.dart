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
                        'https://i.pinimg.com/736x/6d/81/23/6d8123582122c8680d217fef5453ce9a.jpg',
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
                              color: const Color.fromARGB(255, 76, 135, 53),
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
                            text: '453',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomText(
                            text: 'Followers',
                            fontSize: ScreenUtil().setSp(15),
                            color: const Color.fromARGB(255, 54, 52, 52),
                            fontWeight: FontWeight.w100,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(20)),
                          Icon(
                            Icons.circle,
                            size: ScreenUtil().setSp(5),
                            color: const Color.fromARGB(255, 100, 97, 97),
                          ),
                          SizedBox(width: ScreenUtil().setWidth(20)),
                          CustomText(
                            text: '232',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(10)),
                          CustomText(
                            text: 'Following',
                            fontSize: ScreenUtil().setSp(15),
                            color: const Color.fromARGB(255, 54, 52, 52),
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
                          userName: 'Hezekiah Magalona',
                          postContent: 'never goin back!',
                          date: '2 hours ago',
                          numOfLikes: 7, 
                          hasImage: false, 
                          profileImage: 'assets/icons/hm.png',             
                        ),
                        PostCard(
                          userName: 'Hezekiah Magalona',
                          postContent: 'hello',
                          date: 'Yesterday at 2:45 AM',
                          numOfLikes: 23, 
                          hasImage: true, 
                          postImage: 'assets/images/PHO00192.JPG',
                          profileImage: 'assets/icons/hm.png',      
                        ),
                        PostCard(
                          userName: 'Hezekiah Magalona',
                          postContent: 'sapatos pang ta',
                          date: '2 days ago at 12:43 AM',
                          numOfLikes: 12, 
                          hasImage: true, 
                          postImage: 'assets/images/PHO00184.JPG',
                          profileImage: 'assets/icons/hm.png',          
                        ),
                        PostCard(
                          userName: 'Hezekiah Magalona',
                          postContent: 'let the dystopian morning light pour in',
                          date: '2 days ago at 12:43 AM',
                          numOfLikes: 12, 
                          hasImage: true, 
                          postImage: 'assets/images/PHO00186.JPG',
                          profileImage: 'assets/icons/hm.png',          
                        ),
                        PostCard(
                          userName: 'Hezekiah Magalona',
                          postContent: 'longest bridge in the world',
                          date: '2 days ago at 12:43 AM',
                          numOfLikes: 12, 
                          hasImage: true, 
                          postImage: 'assets/images/PHO00215.JPG',
                          profileImage: 'assets/icons/hm.png',          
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
                        profileImage: 'assets/icons/hm.png',
                        ),
                        CustomInfo(
                        name:'Education',
                        post: "Doctorate in Science",
                        description: "Studied at Empire State University",
                        profileImage: 'assets/icons/hm.png',
                        ),
                        CustomInfo(
                        name:'Hobbies',
                        post: "Inventing and experimenting",
                        description: "Passionate about scientific research and innovation",
                        profileImage: 'assets/icons/hm.png',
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
                    'https://github.com/hzkiahm/magalona_mobprog/blob/firstbranch/assets/images/PHO00215.JPG?raw=true', 
                    fit: BoxFit.cover,
                    ),
                      Image.network(
                      'https://github.com/hzkiahm/magalona_mobprog/blob/firstbranch/assets/images/PHO00192.JPG?raw=true',
                      fit: BoxFit.cover,
                    ),
                    Image.network(
                      'https://github.com/hzkiahm/magalona_mobprog/blob/firstbranch/assets/images/PHO00186.JPG?raw=true',
                      fit: BoxFit.cover,
                    ),
                    Image.network(
                      'https://github.com/hzkiahm/magalona_mobprog/blob/firstbranch/assets/images/PHO00184.JPG?raw=true',
                      fit: BoxFit.cover,
                    ),
                ],
         
                  );
                } 