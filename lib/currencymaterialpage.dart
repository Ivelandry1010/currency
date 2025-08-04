import 'package:flutter/material.dart';

//new page to write scafold to make code shorter
//helps many programmers work in one code
class Currencymaterialpage extends StatefulWidget {
  const Currencymaterialpage({super.key});
  @override
  State<Currencymaterialpage> createState() => Currencymaterialpagestate();
}

class Currencymaterialpagestate extends State<Currencymaterialpage> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();
  void convert() {
    result = double.parse(textEditingController.text) * 100;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderSide: BorderSide(style: BorderStyle.solid),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    );
    /* return const Scaffold(
      body: center gives the widget access to the center of the screen
     body: Center( ?---> body column provides a column for multiple widgets for the convertor app
        child: Text("hey sicss"),  --> child gives only one widget, children can generate many widgets
      ),
    );
  }   */
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(13, 20, 19, 0.973),
        elevation: 0,
        title: const Text("Currency Converter"),
        centerTitle: true,
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 25),
        actions: const [
          Icon(Icons.exit_to_app),
        ],
      ),
      backgroundColor: const Color.fromRGBO(13, 20, 19, 0.973),
      //column returns an array of children of type widget
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            /*we need to set an axis. since we used a column themain axis is the vertical y axis
          and the cross axis is the x axis. then we can assign values on how centered our column can be */
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                // intvalue.toString() to convert int to string
                "${result != 0 ? result.toStringAsFixed(3) : result.toStringAsFixed(0)} CFA FRS",
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                    color: Color.fromRGBO(255, 255, 255, 1)),
              ),
              //padding
              //textfield wrapped in container, could also be wrapped in padding
              TextField(
                  controller: textEditingController,
                  style: const TextStyle(
                      color: Color.fromARGB(255, 68, 66, 66), fontSize: 25),
                  decoration: const InputDecoration(
                    hintText: "Enter curency in yuan",
                    hintStyle: TextStyle(
                        color: Color.fromARGB(255, 68, 66, 66), fontSize: 20),
                    prefixIcon: Icon(Icons.money),
                    prefixIconColor: Color.fromARGB(255, 68, 66, 66),
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: border,
                    enabledBorder: border,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                      signed: true, decimal: true)),
              const SizedBox(
                height: 15,
              ),
              TextButton(
                //two types of buttons , elevated, raised and textbutton, flat
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 18, 146, 44),
                  foregroundColor: const Color.fromARGB(255, 218, 203, 203),
                  minimumSize: const Size(double.infinity, 60),
                  textStyle: const TextStyle(fontSize: 25),
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular((10)))),
                ),
                /*there are 3modes in flutter: debug(testing and building), profile(how the app loos like in production), profile(both)
                  dont invoke print error shows because you can only use it in debug mode not to expose sensitive info
                  check the mode by using if(kdebugmode) to fix the no print error then pass the print statement in the code or use debugPrint
                    you can run in release or profile mode by typing flutter run --release in the terminalf
                  */
                onPressed: convert,
                child: const Text("Convert"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
