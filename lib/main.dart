import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(const Counter());
}

class Counter extends StatelessWidget{
  const Counter({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget{
  const CounterPage({super.key});

  @override
  State<CounterPage> createState(){
    return _CounterPageState();}

}

class _CounterPageState extends State<CounterPage>{
  Color button1_Color = Colors.blue;
  Color button2_Color = Colors.white;
  Color button3_Color = Colors.orange;

  Color brd1_color = Colors.black;
  Color brd2_color = Colors.black;
  Color brd3_color = Colors.black;

  
  int count = 30;
  String statusMsg = "Click to know";


void _btn1Change() {
  setState(() {
    // 1-liner: generates any random RGB color with full opacity
    button1_Color = Color(0xFF000000 + Random().nextInt(0xFFFFFF));
  });
}
void _brd1Change() {
  setState(() {
    // 1-liner: generates any random RGB color with full opacity
    brd1_color = Color(0xFF000000 + Random().nextInt(0xFFFFFF));
  });
}
void _btn2Change() {
  setState(() {
    // 1-liner: generates any random RGB color with full opacity
    button2_Color = Color(0xFF000000 + Random().nextInt(0xFFFFFF));
  });
}
void _brd2Change() {
  setState(() {
    // 1-liner: generates any random RGB color with full opacity
    brd2_color = Color(0xFF000000 + Random().nextInt(0xFFFFFF));
  });
}
void _btn3Change() {
  setState(() {
    // 1-liner: generates any random RGB color with full opacity
    button3_Color = Color(0xFF000000 + Random().nextInt(0xFFFFFF));
  });
}
void _brd3Change() {
  setState(() {
    // 1-liner: generates any random RGB color with full opacity
    brd3_color = Color(0xFF000000 + Random().nextInt(0xFFFFFF));
  });
}
  void increment(){
    setState((){
       count++;
    });
  }

  void decrement(){
    setState((){
      count--;
    });

  }

  void incrementBy5(){
    setState((){
      count += 5;
    });
  }

  void reset(){
    setState(()
    {
      count = 0;
    }
    );
  }


  
@override
Widget build(BuildContext context) {
  return Scaffold(
  
    appBar: AppBar(
      title: const Text("Counter App"),
      centerTitle: true,
    ),
    body: Align(
      alignment: Alignment.center,
    child: Container(
      width: 600,
      height: 600,
      color : Colors.blue,
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
             Container(
        width: 150,
        height: 50,
        color: Colors.purple,
          child: Text(
            "count: $count",
            style: const TextStyle(fontSize : 30),
            textAlign: TextAlign.center,
          ),
      ),
      

    const SizedBox(height:30),


    Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      mainAxisSize: MainAxisSize.min,
        children: [  ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: button1_Color,
              foregroundColor: Colors.red,
              padding: const EdgeInsets.all(20),
              shape: CircleBorder(
                eccentricity: 0.0,
              
                side: BorderSide(
                  color: brd1_color,
                  width: 2,
                )

              ),
            ),

          onPressed: (){
            increment();
            _btn1Change();
            _brd1Change();
          },
          child: Text("+"),
          ),


          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding : const EdgeInsets.all(20),
              backgroundColor: button2_Color,
              shape:  CircleBorder(
                eccentricity: 0.0,

                side: BorderSide(
                  color: brd2_color,
                  width: 2,
                )
              ),
            ),
          onPressed:() async{ 
            decrement();
            _btn2Change();
            _brd2Change();

            if(count == 0){
              final reset = await Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const TimeUpPage(),
                ),
              );

              if(reset == true){
                setState((){
                 count = 30;
                });
              }
            }
          },
           child: Text("-"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(
                side: BorderSide(
                  color: brd3_color,
                  width: 2,
                )
              ),
              
              // backgroundColor: button3_Color,
            ),
            onPressed:(){
              incrementBy5();
              _btn3Change();
              _brd3Change();
            },
            child: Text("Incresed by 5"),
          ),
        ],


      ),
      const SizedBox(height: 30),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: Colors.black,
              width: 2,
            ),
          ),
        ),
          onPressed: reset,
          child: Text("Reset"),
      )
        ],
    ),
    ),
    ),
    
  );



}
}


class TimeUpPage extends StatelessWidget{
  const TimeUpPage({super.key});

  @override

  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text("Timeup Page")),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("count reached 0",style: TextStyle(fontSize: 28)),
        const SizedBox(height: 20,),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: Colors.black,
                width: 2,
              ),
            ),
          ),
          onPressed: (){}, child: Text("Time up")),

        ElevatedButton(
         style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: Colors.red,
              width: 2,
            )
          )
          
          ),
          onPressed: (){
            Navigator.of(context).pop(true);
          }, child: Text("reset to 30"))

      ],
      ),
      )
    );
  }
}