import 'package:beatflow/screens/search_screen.dart';
import 'package:beatflow/utils/screen_size.dart';
import 'package:beatflow/widgets/album_card.dart';
import 'package:beatflow/widgets/artist_card.dart';
import 'package:beatflow/widgets/music_card.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    // Method to show the custom sidebar
    void _showSidebar(BuildContext context) {
      showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
        barrierColor: Colors.black54,
        transitionDuration: Duration(milliseconds: 300),
        pageBuilder: (context, animation, secondaryAnimation) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.75,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        darkBlue,
                        blackColor,
                        darkBlue
                      ]
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: Offset(2, 0),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    
                    // app version
                    Container(
                      height: AppMedia.height(context) * 0.12,
                      width: AppMedia.width(context) * 8/10,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(
                            color: Colors.white
                          )
                        )
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Text("Version de l'application", style: TextStyle(color: Colors.white, fontSize: 20),),
                      ),
                    ),
                    // favorite row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, color: Colors.white, size: 30,),
                        Container(
                          height: AppMedia.height(context) * 0.08,
                          width: AppMedia.width(context) * 6.2/10,
                          decoration: BoxDecoration(
                              border: BorderDirectional(
                                  bottom: BorderSide(
                                      color: Colors.white
                                  )
                              )
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text("Favoris", style: TextStyle(color: Colors.white, fontSize: 20),),
                          ),
                        ),
                      ],
                    ),
                    // selection row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.copy_rounded, color: Colors.white, size: 30,),
                        Container(
                          height: AppMedia.height(context) * 0.08,
                          width: AppMedia.width(context) * 6.2/10,
                          decoration: BoxDecoration(
                              border: BorderDirectional(
                                  bottom: BorderSide(
                                      color: Colors.white
                                  )
                              )
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text("Sélectionner plusieurs éléments", style: TextStyle(color: Colors.white, fontSize: 15),),
                          ),
                        ),
                      ],
                    ),
                    //quit the app
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.power_settings_new, color: Colors.white, size: 30,),
                        Container(
                          height: AppMedia.height(context) * 0.08,
                          width: AppMedia.width(context) * 6.2/10,
                          decoration: BoxDecoration(
                              border: BorderDirectional(
                                  bottom: BorderSide(
                                      color: Colors.white
                                  )
                              )
                          ),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text("Quittez l'application", style: TextStyle(color: Colors.white, fontSize: 20),),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
        transitionBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: Offset(-1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            )),
            child: child,
          );
        },
      );
    }

    Widget _buildSidebarItem({
      required BuildContext context,
      required IconData icon,
      required String text,
      required VoidCallback onTap
    }) {
      return ListTile(
        leading: Icon(icon, color: Colors.white, size: 24),
        title: Text(
          text,
          style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500
          ),
        ),
        onTap: onTap,
        hoverColor: Colors.white12,
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      );
    }
    // music list
    List<Widget> _musicList = [
      MusicCard(name: "Snooze", singers: "SZA", cover: "assets/images/sza.jpg", duration: "3:05", count: 23, album: "SOS",),
      MusicCard(name: "Ghost", singers: "MJ", cover: "assets/images/MJ.jpg", duration: "5:29", count: 60, album: "Bad",),
      MusicCard(name: "Cocaine nose", singers: "Carti", cover: "assets/images/immusic.jpg", duration: "3:09", count: 23, album: "I Am Music",),
      MusicCard(name: "Fly", singers: "Leto & Guy2bzbar", cover: "assets/images/LG.jpg", duration: "3:19", count: 23, album: "Jusqu'aux étoiles",),
      MusicCard(name: "Yosemite", singers: "Travis scott", cover: "assets/images/travis.jpg", duration: "3:19", count: 23, album: "Astroworld",),
      MusicCard(name: "Pas Comme ça", singers: "Tayc", cover: "assets/images/tayc.jpg", duration: "3:19", count: 23, album: "Fleur froide",),
      MusicCard(name: "Woman", singers: "Dadju", cover: "assets/images/dadju.jpeg", duration: "3:19", count: 23, album: "Poison & Antidote",),
      MusicCard(name: "Pardon", singers: "Burna Boy & Stromae", cover: "assets/images/burna.webp", duration: "3:19", count: 23, album: "Love, Damini",),
      MusicCard(name: "Diamonds", singers: "Megan thee Stallion ft. Normani", cover: "assets/images/bird.jpg", duration: "3:19", count: 23, album: "Bird of prey",),

    ];

    // album List
    List<Widget> _albumList = [
      AlbumCard(name: "Diamonds", singers: "Megan thee Stallion ft. Normani", cover: "assets/images/bird.jpg", duration: "3:19", count: 23, album: "Bird of prey",),
      AlbumCard(name: "La chute", singers: "Gims", cover: "assets/images/gims.jpg", duration: "5:29", count: 12, album: "Subliminal",),
      AlbumCard(name: "Cocaine nose", singers: "Playboi Carti", cover: "assets/images/immusic.jpg", duration: "3:09", count: 6, album: "I Am Music",),
      AlbumCard(name: "Fly", singers: "Leto & Guy2bzbar", cover: "assets/images/LG.jpg", duration: "3:19", count: 23, album: "Jusqu'aux étoiles",),
      AlbumCard(name: "Yosemite", singers: "Travis scott", cover: "assets/images/travis.jpg", duration: "3:19", count: 23, album: "Astroworld",),
      AlbumCard(name: "Pas Comme ça", singers: "Tayc", cover: "assets/images/tayc.jpg", duration: "3:19", count: 23, album: "Fleur froide",),
      AlbumCard(name: "Woman", singers: "Dadju", cover: "assets/images/dadju.jpeg", duration: "3:19", count: 23, album: "Poison & Antidote",),
      AlbumCard(name: "Pardon", singers: "Burna Boy & Stromae", cover: "assets/images/burna.webp", duration: "3:19", count: 23, album: "Love, Damini",),
      AlbumCard(name: "Snooze", singers: "SZA", cover: "assets/images/sza.jpg", duration: "3:05", count: 23, album: "SOS",),

    ];

    // artists list
    List<Widget> _artistList = [
      ArtistCard(singers: "Travis Scott", cover: "assets/images/travis.jpg", count: 12, album: "stroWorld"),
      ArtistCard(singers: "Megan, Doja cat, Normani, Dua Lipa, Normani", cover: "assets/images/bird.jpg", count: 7, album: "Bird of Prey"),
      ArtistCard(singers: "Michael Jackson", cover: "assets/images/MJ.jpg", count: 14, album: "Bad"),
      ArtistCard(singers: "SZA", cover: "assets/images/sza.jpg", count: 12, album: "SOS"),
      ArtistCard(singers: "Gims", cover: "assets/images/gims.jpg", count: 8, album: "Subliminal"),
      ArtistCard(singers: "Tayc", cover: "assets/images/tayc.jpg", count: 9, album: "Fleur froide"),

    ];
    return DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.black,
            leading: Container(
              child: IconButton(
                  onPressed: (){_showSidebar(context);},
                  icon: Icon(Icons.menu, color: Colors.white, size: 40,)),
            ),
            title: Text("BeatFlow", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24),),
            bottom: TabBar(
              indicatorColor: Colors.white,
                labelColor: Colors.white,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: TextStyle(fontWeight: FontWeight.bold, overflow: TextOverflow.ellipsis, fontSize: 14),
                tabs: [
                  Tab(text: "CHANSONS",),
                  Tab(text: "ALBUMS",),
                  Tab(text: "ARTISTES",),
                  Tab(text: "PLAYLIST",),

                ]
            ),
            actions: [
              IconButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchScreen()));
                  },
                  icon: Icon(Icons.search, color: Colors.white, size: 40,)
              )
            ],
          ),
          body: TabBarView(
              children: [
                //songs Page
                Container(
                  height: AppMedia.height(context),
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            blackColor,
                            darkBlue
                          ]
                      )
                  ),
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: _musicList.length,
                      itemBuilder: (context, int index){
                        return _musicList[index];
                      }),
                ),

                //Albums Page
                Container(
                  height: AppMedia.height(context),
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            blackColor,
                            darkBlue
                          ]
                      )
                  ),
                  child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: _albumList.length,
                      itemBuilder: (context, int index){
                        return _albumList[index];
                      }),
                ),

                // Singers Page
                Container(
                  height: AppMedia.height(context),
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            blackColor,
                            darkBlue
                          ]
                      )
                  ),
                  child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: _artistList.length,
                      itemBuilder: (context, int index){
                        return _artistList[index];
                      }),
                ),

                // Playlist Page
                Container(
                  height: AppMedia.height(context),
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            blackColor,
                            darkBlue
                          ]
                      )
                  ),
                  child: Container(),
                )
              ]
          ),
        )
    );
  }
}
