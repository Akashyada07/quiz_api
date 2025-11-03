import 'package:flutter/material.dart';
import 'package:quiz_api/screens/colors.dart';
import 'package:quiz_api/screens/quiz_screen.dart';

class Quizsplashscreen extends StatelessWidget {
  const Quizsplashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.lightBlue,
                blue,
                darkBlue
              ]
          )
        ),
        child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Image.asset('assets/images/img2.png'),
                SizedBox(height: 0.1,),
                Text(
                  'Welcome to our',
                  style: TextStyle(
                    color: lightgrey,
                    fontSize: 18

                  )
                ),
                Text(
                  'Quiz App',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                      fontSize: 35,
                  ),
                ),
                Spacer(),
                Align(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => QuizScreen(),
                          ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 25),
                      alignment: Alignment.center,
                      width: MediaQuery.of(context).size.width -100,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                )
              ],
            )
        ),
      ),
    );
  }
}
