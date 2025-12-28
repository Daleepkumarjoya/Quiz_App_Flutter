import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/models.dart';
import 'package:quiz_app/pages/result_page.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  var questionNumber = 0;
  var marks = 0;
  List<String> selectedAnswer = [];

  void nextQuestion(String answer) {
    selectedAnswer.add(answer);
    setState(() {
      if (questionNumber < questionList.length - 1) {
        questionNumber++;
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultPage(chosenAnswer: selectedAnswer),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    late final fromQuestion = questionList[questionNumber];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 80, horizontal: 15),
          child: Column(
            children: [
              Text(
                fromQuestion.text,
                textAlign: TextAlign.start,
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 20),
              ...fromQuestion.getShuffledAnswer().map((answer) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: MaterialButton(
                    onPressed: () {
                      print(questionNumber);
                      nextQuestion(answer);
                    },
                    color: Colors.deepPurple,
                    splashColor: Colors.deepPurple[700],
                    highlightColor: Colors.deepPurple[700],
                    minWidth: 200,
                    height: 45,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      answer,
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      maxLines: 1,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
