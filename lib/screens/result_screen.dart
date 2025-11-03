import 'package:flutter/material.dart';
import 'package:quiz_api/screens/QuizSplashScreen.dart';

import 'colors.dart';

class ResultScreen extends StatelessWidget {
  final int correctAnswer;
  final int incorrectAnswer;
  final int totalQuestion;

  const ResultScreen(
      this.correctAnswer,
      this.incorrectAnswer,
      this.totalQuestion,
      {super.key}
      );

  @override
  Widget build(BuildContext context) {
    double correctPercentage = (correctAnswer/totalQuestion*100);
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            colors:[
              Colors.blue,
              blue,
              darkBlue,
            ],
          ),
        ),
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Congratulation you got',
                style: TextStyle(fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                ),
              ),
      
              Text(
                "${correctPercentage.toStringAsFixed(1)}%",
                style: TextStyle(fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                ),
              ),
      
              Text(
                "Correct Answers: $correctAnswer",
                style: TextStyle(fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                ),
              ),
      
              Text(
                "Incorrect Answers: $incorrectAnswer",
                style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                  onPressed: (){
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>Quizsplashscreen(),
                        ),
                    );
                  },
                  child: Text("Back to Home"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
