import 'package:beatflow/constants/colors.dart';
import 'package:beatflow/utils/screen_size.dart';
import 'package:flutter/material.dart';

class MusicCard extends StatefulWidget {
  const MusicCard({
    super.key,
    required this.name,
    required this.singers,
    required this.cover,
    required this.duration,
    required this.count,
    required this.album,
  });

  final String name;
  final String singers;
  final String album;
  final String cover;
  final String duration;
  final int count;

  @override
  State<MusicCard> createState() => _MusicCardState();
}

class _MusicCardState extends State<MusicCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      height: AppMedia.height(context) * 0.1,
      width: AppMedia.width(context),
      decoration: const BoxDecoration(
        border: BorderDirectional(
          bottom: BorderSide(color: Colors.white),
        ),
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
              image: DecorationImage(
                image: AssetImage(widget.cover),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // name, duration and Singer column
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            width: AppMedia.width(context) * 0.3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // song name
                Text(
                  widget.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // duration and singer Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // duration
                    Text(
                      widget.duration,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w200,
                        fontSize: 16,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // divider
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      height: AppMedia.height(context) * 0.026,
                      width: 1,
                      decoration: const BoxDecoration(color: Colors.white),
                    ),

                    // singer
                    SizedBox(
                      width: 60,
                      child: Text(
                        widget.singers,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          letterSpacing: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Container for the available space left
          const Expanded(child: SizedBox()),

          // option container
          PopupMenuButton<String>(
            color: darkBlue,
            icon: Icon(Icons.more_vert, color: Colors.white, size: 30,),
              itemBuilder: (context)=>[
                PopupMenuItem<String>(
                  value: 'add_favorite',
                  child: Container(
                    height: AppMedia.height(context) * 0.1,
                    decoration: BoxDecoration(
                      border: BorderDirectional(
                          bottom: BorderSide(
                              color: Colors.white
                          )
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // cover container
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: Colors.grey,

                            borderRadius: BorderRadius.circular(5),
                            image: DecorationImage(image: AssetImage(widget.cover))
                          ),
                        ),
                        SizedBox(width: 10,),
                        // name and singer colum
                        Expanded(child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // name
                            Text(widget.name, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),),
                            // singer
                            Text(widget.singers, style: TextStyle(color: Colors.white),)
                          ],
                        ),),
                        Row(
                          children: [
                            IconButton(onPressed: (){}, icon: Icon(Icons.info, color: Colors.white,)),
                            IconButton(onPressed: (){}, icon: Icon(Icons.share, color: Colors.white,))

                          ],
                        )
                      ],
                    )
                  )
                ),
                PopupMenuItem<String>(
                  value: 'add_favorite',
                  child: Row(
                    children: [
                      Icon(Icons.favorite_border, color: Colors.white),
                      SizedBox(width: 12),
                      Text('Ajouter aux favoris', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'define_as_ringtone',
                  child: Row(
                    children: [
                      Icon(Icons.notifications_none, color: Colors.white),
                      SizedBox(width: 12),
                      Text('Definir comme tonalité d\'appel', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline_rounded, color: Colors.white),
                      SizedBox(width: 12),
                      Text('Supprimer', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ]
          )
        ],
      ),
    );
  }
}
