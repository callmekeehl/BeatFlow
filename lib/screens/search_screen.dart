import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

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
        child: Column(
          children: [
            SafeArea(child:
            // bar
            Container(
              height: AppMedia.height(context) * 0.06,
              width: AppMedia.width(context),
              decoration: BoxDecoration(
                  border: BorderDirectional(
                      bottom: BorderSide(
                          color: Colors.white
                      )
                  )
              ),
              child: Row(
                children: [

                  // back button
                  IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      icon: Icon(CupertinoIcons.back, color: Colors.white, size: 30,)
                  ),
                  Container(
                    width: AppMedia.width(context) * 8.6/10,
                    child: TextFormField(
                      decoration: InputDecoration(
                        fillColor: Colors.transparent,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none
                        ),
                          filled: true,
                          hintText: "titre, musique, album, artiste, ...",
                          suffixIcon: Icon(Icons.close, color: Colors.white,)
                      ),
                    ),
                  )
                ],
              ),
            )
            )
          ],
        ),
      )
    );
  }
}
