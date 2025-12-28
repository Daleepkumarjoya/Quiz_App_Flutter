class QuizQuestion {
  final String text;
  final List<String> answers;
  final String rightOption;

  QuizQuestion(this.text, this.answers, this.rightOption);

  List<String>getShuffledAnswer (){
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;

  }

}

final questionList = [
  QuizQuestion(
    "What Will Be The Output Of the Following Code ?\na = \"p\" * 3\nprint(a)",
    ["pp", "ppp", "3p", "p3"],
    "ppp",
  ),
  QuizQuestion("Which function finds out the Variable type in Python ?", [
    "typedef",
    "typeof",
    "type",
    "find",
  ], "type"),
  QuizQuestion(
    "Which of the following keyword is used to define a function in Python ?",
    ["func", "def", "void", "function"],
    "def",
  ),
  QuizQuestion("Which of the following is a print Function in Python ?", [
    "cout",
    "print",
    "println",
    "stderr",
  ], "print"),
  QuizQuestion("Which function finds out the Variable type in Python ?", [
    "typedef",
    "typeof",
    "type",
    "find",
  ], "type"),
  QuizQuestion(
    "Which of the following keyword is used to define a function in Python ?",
    ["func", "def", "void", "function"],
    "def",
  ),
  QuizQuestion("Which function finds out the Variable type in Python ?", [
    "typedef",
    "typeof",
    "type",
    "find",
  ], "type"),
  QuizQuestion(
    "Which of the following keyword is used to define a function in Python ?",
    ["func", "def", "void", "function"],
    "def",
  ),
  QuizQuestion("Which function finds out the Variable type in Python ?", [
    "typedef",
    "typeof",
    "type",
    "find",
  ], "type"),
  QuizQuestion(
    "Which of the following keyword is used to define a function in Python ?",
    ["func", "def", "void", "function"],
    "def",
  ),
];


class Subject{
  final String img;
  final String subjectName;
  final String subjectDesc;
  Subject({required this.img,required this.subjectDesc,required this.subjectName});
}

List<Subject> subjectList = [
  Subject(img: "assets/images/python.jpg", subjectDesc: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.", subjectName: "Python"),
  Subject(img: "assets/images/flutter.jpg", subjectDesc: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.", subjectName: "Flutter"),
  Subject(img: "assets/images/c++.avif", subjectDesc: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.", subjectName: "C++"),
 ];