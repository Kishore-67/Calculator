import 'package:flutter/material.dart';



class toDoApp extends StatefulWidget {
  @override
  State<toDoApp> createState() => _toDoAppState();
}

class _toDoAppState extends State<toDoApp> {
  String x = "hell0";
  TextEditingController tcontroller = TextEditingController();
  List<String> ls = [];
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(164, 0, 174, 255),
          title: Text("Todo"),
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child: TextField(
                      controller: tcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("Enter Your Task"),
                      ),
                    ),
                  ),
                ),

                MaterialButton(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  height: 50,
                  color: Colors.blue,
                  onPressed: () {
                    setState(() {
                      x = tcontroller.text;
                      tcontroller.clear();
                      ls.add(x);
                    });
                  },
                  child: Text("Submit"),
                ),
              ],
            ),

            Flexible(
              child: ListView.builder(
                itemCount: ls.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Text(ls[index]),
                        ),
                      ),

                      MaterialButton(
                        child: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                              ls.removeAt(index);
                          });
                          
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
