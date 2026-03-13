import 'package:flutter/material.dart';

//Logo site
class HogwartsLogo extends StatelessWidget {
  const HogwartsLogo({super.key});

  @override
  Widget build(BuildContext context) {

    return Text(
      
      "ReuryPotter",
      style: TextStyle(
        fontSize: 96,
        fontFamily: "HarryPotter", //para colocar a fonte do texto
        color: Colors.white,
      ),
    );

  }
}