
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sorting_hat/components/hogwarts_logo.dart';
import 'package:sorting_hat/components/sorting_button.dart';


class SortingHatScreen extends StatefulWidget {
  const SortingHatScreen({super.key});

  @override
  State<SortingHatScreen> createState() => _SortingHatScreenState();
}

class _SortingHatScreenState extends State<SortingHatScreen> {

  List<String> houses = ["Grifnoria", "Sonserina", "Lufa-Lufa", "Corvinal"];

  String houseSelected = "";
  SortingState state = SortingState.idle;

   Future<void> shortHouse() async{

    Random random = Random();

    setState(() {
      state = SortingState.sorting;
      houseSelected = "";
    });

    //tempo de dalay
    await Future.delayed(Duration(seconds: 3));


    setState(() {
      
      state = SortingState.result;
       houseSelected = houses[random.nextInt(houses.length)];

    });

    setState(() {
      state = SortingState.sorting;
      houseSelected = "";
    });

    //tempo de dalay
    await Future.delayed(Duration(seconds: 3));


   }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFF0c0c1e),
      body: Column(

        children: [
          HogwartsLogo(),
          SizedBox(height: 32),
          Text(houseSelected, style: TextStyle(color: Colors.white),),
          SizedBox(height: 32),
          SortingButton(state: state, onPressed: shortHouse)
        ],
      ),
    );
  }
}