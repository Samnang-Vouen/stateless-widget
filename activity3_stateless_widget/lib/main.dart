import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              GradientButton(
                'HELLO 1',
                start: Colors.blue,
                end: Colors.red,
              ),

              GradientButton(
                'HELLO 2',
                start: Colors.blue,
                end: Colors.red,
              ),

              GradientButton(
                'HELLO 3',
                start: Colors.blue,
                end: Colors.red,
              )
              ]
            )
          ),
      ),
    ),
  );
}

class GradientButton extends StatelessWidget {
  final String text;
  final Color? start;
  final Color? end;

  const GradientButton(
    this.text, 
    {
      super.key,
      this.start,
      this.end,
    }
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(40),
      margin: EdgeInsets.all(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [
            start ?? Color(0xFF4E7DF5),
            end ?? Color(0xFF0B3CBD)
          ],
        ),
      ),
      child: Text(
        text, 
        style: const TextStyle(
          fontSize: 35,
          color: Colors.white,
          fontWeight: FontWeight.bold
          )
      ),
    );
  }
}
