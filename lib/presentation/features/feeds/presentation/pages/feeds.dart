import 'package:coding_task/presentation/features/feeds/presentation/widgets/posts_body.dart';
import 'package:coding_task/presentation/features/feeds/presentation/widgets/posts_header.dart';
import 'package:coding_task/presentation/features/feeds/presentation/widgets/search_area.dart';
import 'package:coding_task/presentation/general_widgets/bar.dart';
import 'package:flutter/material.dart';

class Feeds extends StatefulWidget {
  const Feeds({super.key});

  @override
  State<Feeds> createState() => _FeedsState();
}

class _FeedsState extends State<Feeds> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false,
      body: SingleChildScrollView(
        child: Column(
          children: [
            PostsHeader(),
            PostBarType(label1: 'Feed', label2: 'Media', label3: 'Events'),

         
            PostsBody(),
          ],
        ),
      ),

      bottomNavigationBar: SearchArea(),
    );
  }
}
