import 'package:flutter/material.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatefulWidget {
   MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {


  List<String> ad = [];
  TextEditingController tc =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("To-Do-List",style: TextStyle(color: Colors.red)),backgroundColor: const Color.fromARGB(255, 5, 7, 9),),
        
        body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  
                          padding: EdgeInsets.all(10),
                          child: TextField(
                               controller: tc,

                            decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Enter a To-Do List....",style: TextStyle(color: const Color.fromARGB(255, 10, 7, 7)))
                            ),
                          ),
                         ),
              ),
              Container(
                padding: EdgeInsets.only(right: 10),
                 child: MaterialButton(
          
          height: 50,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          onPressed: (){
            setState(() {
              ad.add(tc.text);
              tc.clear();
            }); 
          },
         child: Text("add"),)
              )
        
            ] 
          ),
         
         Flexible(
           child: ListView.builder(
           
            itemCount: ad.length,
            itemBuilder: (context,index)
            
           {
            return Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child:  Text(ad[index])
                  ),
                ),
                
                MaterialButton(onPressed: (){
                  setState(() {
                    ad.removeAt(index);
                  });
                },child: Icon(Icons.delete,color: Colors.red,),)
              ],
           );
           }),
         )
        
        ],
        ),
      ),
    );
  }
}
