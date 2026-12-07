import 'package:magalona_mobprog/widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        CustomInfo(
          description: 'Updated a new status.',
          post: 'never goin back!',
          name: 'Hezekiah Magalona',
          profileImage: 'assets/icons/hm.png',
          date: '2 hours ago',
          numOfLikes: 7,
        ),
        Divider(),
        CustomInfo(
          description: 'Posted a new photo.',
          post: 'sa carmona etivac lng makikita',
          name: 'Phoebe Bridgers',
          profileImage: 'assets/icons/pb.png',
          postImage: 'assets/images/pbxcarmona.png',
          date: 'November 22, 2026',
          numOfLikes: 142,
        ),
        Divider(),
        CustomInfo(
          description: 'Updated a new status.',
          post: 'bags packed, nowhere to go',
          name: 'Claire Elizabeth Dela Cruz',
          profileImage: 'assets/icons/c.png',
          date: '5 hours ago',
          numOfLikes: 34,
        ),
        Divider(),
        CustomInfo(
          description: 'Updated a new status.',
          post: 'meow',
          name: 'Cat Val',
          profileImage: 'assets/icons/ag.png',
          date: 'November 20, 2026',
          numOfLikes: 98,
        ),
        Divider(),
        CustomInfo(
          description: 'Posted a new photo.',
          post: 'why wasnt g there',
          name: 'Georgia Lee',
          profileImage: 'assets/icons/gl.png',
          postImage: 'assets/images/nu.png',
          date: 'November 21 , 2026',
          numOfLikes: 4,
        ),
        Divider(),
        CustomInfo(
          description: 'Updated a new status.',
          post: 'cno nag-aano ano jan!?',
          name: 'Noah Fence',
          profileImage: 'assets/icons/dh.png',
          date: '16 hours ago',
          numOfLikes: 23,
        ),
        Divider(),
        CustomInfo(
          description: 'Updated a new status.',
          post: 'people make mistakes',
          name: 'Fleabag',
          profileImage: 'assets/icons/f.png',
          date: '3 hours ago',
          numOfLikes: 0,
        ),
        Divider(),
        CustomInfo(
          description: 'Posted a new photo.',
          post: 'gumagana naman kanina',
          name: 'Mike Drop',
          profileImage: 'assets/icons/m.png',
          postImage: 'assets/images/lappy.png',
          date: '54 minutes ago',
          numOfLikes: 16,
        ),
        Divider(),
        CustomInfo(
          description: 'Posted a new photo.',
          post: 'train of thought',
          name: 'Bruha Ni Goy',
          profileImage: 'assets/icons/lb.png',
          postImage: 'assets/images/train.png',
          date: '8 hours ago',
          numOfLikes: 8,
        ),
        Divider(),
        CustomInfo(
          description: 'Posted a new photo.',
          post: 'owowtidey',
          name: 'Marklyn Monroe Jackstone',
          profileImage: 'assets/icons/vg.png',
          postImage: 'assets/images/girlie.png',
          date: '4 hours ago',
          numOfLikes: 47,
        ),
        Divider(),
      ],
    );
  }
}
