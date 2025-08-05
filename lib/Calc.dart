import 'package:flutter/material.dart';

class calc extends StatefulWidget {
  calc({super.key});

  @override
  State<calc> createState() => _calcState();
}

class _calcState extends State<calc> {
  double size = 0;
  String inputval = "0";
  String calcVal = "0";
  String optr = "";
  String dispText = "";

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(253, 0, 0, 0),
        appBar: AppBar(title: Text("KAnnAK",style: TextStyle(fontSize: 40,color: const Color.fromARGB(255, 240, 93, 24)),)),

        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Container(
              alignment: Alignment.bottomRight,
              child: Text(
                dispText,
                style: TextStyle(fontSize: 100, color: Colors.white),
              ),
            ),

            Column(
              children: [
                Row(
                  children: [
                    buttons('0', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('1', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('2', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('+', const Color.fromARGB(255, 241, 163, 17)),
                  ],
                ),
                Row(
                  children: [
                    buttons('3', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('4', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('5', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('-', const Color.fromARGB(255, 241, 163, 17)),
                  ],
                ),
                Row(
                  children: [
                    buttons('6', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('7', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('8', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('*', const Color.fromARGB(255, 241, 163, 17)),
                  ],
                ),
                Row(
                  children: [
                    buttons('9', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('.', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('=', const Color.fromARGB(137, 128, 128, 128)),
                    buttons('/', const Color.fromARGB(255, 241, 163, 17)),
                  ],
                ),
              ],
            ),
            buttons("Clear", Colors.black),
          ],
        ),
      ),
    );
  }

  Widget buttons(String name, Color bgcolor) {
    return InkWell(
      onTap: () {
        setState(() {
          if (name == "Clear") {
            setState(() {
              inputval = "0";
              optr = "";
              calcVal = "0";
              dispText = "";
            });
          } else if (name == '+' || name == '-' || name == '*' || name == '/') {
            setState(() {
              dispText = dispText + name;
              calcVal = inputval;
              inputval = "";
              optr = name;
            });
          } else if (name == '=') {
            setState(() {
              double a = double.parse(calcVal);
              double b = double.parse(inputval);

              if (optr == '+') {
                calcVal = (a + b).toString();
                inputval = calcVal;
                dispText = inputval;
              } else if (optr == '-') {
                calcVal = (a - b).toString();
                inputval = calcVal;
                dispText = inputval;
              } else if (optr == '*') {
                calcVal = (a * b).toString();
                inputval = calcVal;
                dispText = inputval;
              } else if (optr == '/') {
                calcVal = (a / b).toString();
                inputval = calcVal;
                dispText = inputval;
              }
            });
          } else {
            dispText = dispText + name;
            inputval = inputval + name;
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(100),
        ),
        height: size,
        width: size,
        alignment: Alignment.center,
        margin: EdgeInsets.all(10),
        child: Text(name, style: TextStyle(fontSize: 40, color: Colors.white)),
      ),
    );
  }
}
