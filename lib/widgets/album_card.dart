import 'package:beatflow/models/music_model.dart';
import 'package:beatflow/utils/screen_size.dart';
import 'package:flutter/material.dart';

class AlbumCard extends StatelessWidget {
  AlbumCard({super.key, required this.name, required this.singers, required this.cover, required this.duration, required this.count, required this.album});
  final String name;
  final String album;
  final String singers;
  final String cover;
  final String duration;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      height: AppMedia.height(context) * 0.1,
      width: AppMedia.width(context),
      decoration: BoxDecoration(
          border: BorderDirectional(
              bottom: BorderSide(
                  color: Colors.white
              )
          )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // cover container
          Container(
            height: AppMedia.height(context) * 0.07,
            width: AppMedia.height(context) * 0.07,
            decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(image: AssetImage(cover), fit: BoxFit.cover)
            ),
          ),

          // name, duration and Singer column
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            width: AppMedia.width(context) * 0.4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Album name
                Text(album, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, overflow: TextOverflow.ellipsis),),

                // count and singer Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Singer
                    Container(
                      child: Text(singers, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w200, fontSize: 16, overflow: TextOverflow.ellipsis),),
                      width: 80,
                    ),
                    // divider
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      height: AppMedia.height(context) * 0.026,
                      width: 1,
                      decoration: BoxDecoration(
                          color: Colors.white
                      ),
                    ),

                    // Count
                    Container(
                      child: Text(count.toString(), style: TextStyle(color: Colors.white, fontSize: 17, letterSpacing: 2, overflow: TextOverflow.ellipsis),)
                      ,
                    )
                  ],
                ),
              ],
            ),),
          // Container for the available space left
          Expanded(child: Container()),
          // option container
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.more_vert, color: Colors.white, size: 40,))
        ],
      ),
    );
  }
}
