import 'package:flutter/material.dart';

void main(){
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int sayi=0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     home: Scaffold(
      appBar: AppBar(
        title: Text("SAYAÇ UYGULAMASI"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 217, 242, 140),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Sayaç Değeri: ",style: TextStyle(fontSize: 25),),
            Text(sayi.toString(),style: TextStyle(fontSize: 50),),

            SizedBox(height: 20,),
            Row(
              mainAxisAlignment:MainAxisAlignment.center ,
              children: [
                  ElevatedButton(onPressed: (){
                    setState(() {
                      sayi++;
                    });
                  }, child: Text("+1")),
                  SizedBox(width: 20,),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      sayi--;
                    });
                  }, child: Text("-1"))
              ],
            )
          ],
        ),
      ),
    ),
    );
  }
}