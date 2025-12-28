import 'package:flutter/material.dart';
import 'package:quiz_app/models.dart';
import 'package:quiz_app/pages/quiz_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          title: Text('Quiz App', style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: ListView.builder(
            itemCount:subjectList.length,
            itemBuilder: (context,index){
              return Padding(
                  padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
                  child: InkWell(
                    onTap: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>QuizPage()));
                    },
                    child: Material(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(25),
                      elevation: 10,
                      child: Container(
                        child: Column(
                          children: [
                            Padding(
                                padding: EdgeInsets.all(20),
                                child: Material(
                                  elevation: 10,
                                  borderRadius: BorderRadius.circular(100),
                                  child: Container(
                                    width: MediaQuery.of(context).size.width/1.9,
                                    height: MediaQuery.of(context).size.height/4.1,
                                    child: ClipOval(
                                      child: Image(image: AssetImage(subjectList[index].img),fit: BoxFit.cover,),
                                    ),
                                  ),
                                )
                            ),
                            Center(
                              child: Text(subjectList[index].subjectName,style: TextStyle(
                                fontSize: 30,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),),
                            ),
                            Container(
                              padding: EdgeInsets.all(20),
                              child: Text(subjectList[index].subjectDesc,style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                              ),maxLines: 5,textAlign: TextAlign.justify,),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
              );
            })
    );
  }


}


