

import 'dart:async' show Timer;

import 'package:flutter/material.dart';
import 'package:quiz_api/Services/api_services.dart';
import 'package:quiz_api/screens/colors.dart';
import 'package:quiz_api/screens/result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future quiz;
  int seconds = 60;
  var currentIndexOfQuestion = 0;
  bool isLoading = false;
  var optionList =[];
  int correctCount = 0;
  int incorrectAnswers = 0;
  Timer? timer;

  @override
  void initState(){
    super.initState();
    quiz =  getQuizData();
    startTimer();
  }


  startTimer(){
    timer = Timer.periodic(const Duration(seconds: 1),(timer){
      setState(() {
        if(seconds >0){
          seconds--;
        }else{
          gotoNextQuestion();
        }
      });
    });
  }

  gotoNextQuestion(){
    setState(() {
      isLoading = false;
      resetColor();
      currentIndexOfQuestion++;
      timer!.cancel();
      seconds = 60;
      startTimer();
    });
  }

  var optionColor =[
    Colors.white,
    Colors.white,
    Colors.white,
    Colors.white,
    Colors.white,

  ];

  //reset color
  resetColor(){
     optionColor =[
      Colors.white,
      Colors.white,
      Colors.white,
      Colors.white,
      Colors.white,

    ];
  }


  @override
  Widget build(BuildContext context) {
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
        child: FutureBuilder(
            future: quiz,
            builder: (BuildContext context, AsyncSnapshot snapshot){
              //error handling
              if(snapshot.connectionState == ConnectionState.waiting){
                return Center(
                  child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Colors.white),),
                );
              }else if(snapshot.hasError){
                return Center(
                  child: Text(
                      'Error:${snapshot.error}',
                          style: const TextStyle(
                      color: Colors.white,
                  ),
                  ),
                );
              }
          if(snapshot.hasData){
            var data = snapshot.data["results"];
            if(isLoading == false){
              optionList = data[currentIndexOfQuestion]['incorrect_answers'];
              optionList.add(data[currentIndexOfQuestion]['correct_answer']);
              optionList.shuffle(); // current answer diff index
              isLoading=true;
            }
            return SafeArea(
              child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: lightgrey,
                          width: 2,
                        ),
                      ),
                      child: IconButton(onPressed: (){
                        Navigator.pop(context);
                      },
                        icon: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          "$seconds",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 25
                          ),
                        ),
                        SizedBox(height: 70,width: 70, child: CircularProgressIndicator(value: seconds/60,valueColor: AlwaysStoppedAnimation(Colors.white),),),
                      ],
                    )
                  ],
                  ),
                  SizedBox(height: 20,),
                  Center(
                    child: Image.asset(
                      'assets/images/img5 .png',
                      width: 200,
                    ),
                  ),
                  SizedBox(height: 20,),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Question  ${currentIndexOfQuestion+1} of ${data.length}",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                  const SizedBox(height: 20,),
                  Text(data[currentIndexOfQuestion]['question'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                  ),
                  const SizedBox(height: 20,),
                  ListView.builder(
                    shrinkWrap: true,
                      itemCount: optionList.length,
                      itemBuilder: (BuildContext context, int index){
                        var apiCorrectAnswer = data[currentIndexOfQuestion]['correct_answer'];
                        return GestureDetector(
                          onTap: (){
                            setState(() {
                              if(apiCorrectAnswer.toString() ==
                                  optionList[index].toString()){
                                //correct option color green
                                optionColor[index] = Colors.green;
                                correctCount++;
                              }else{
                                optionColor[index] = Colors.red;
                                incorrectAnswers++;
                              }
                              if(currentIndexOfQuestion < data.length -1){
                                // delay 1 section
                                Future.delayed(Duration(milliseconds: 400),(){
                                  gotoNextQuestion();
                                });
                              }else{
                                timer!.cancel();
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultScreen(
                                  correctCount,
                                    incorrectAnswers,
                                    currentIndexOfQuestion+1,
                                )),);
                              }
                            });


                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 20),
                            alignment: Alignment.center,
                            width: MediaQuery.of(context).size.width - 100,
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: optionColor[index],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              optionList[index].toString(),
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        );
                      }
                  ),
                ],
              ),
            ),
            );
          }else{
            return Center(
             child: Text('No Data Found'),
            );
          }
        }),
      ),
    );
  }
}
