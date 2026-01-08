import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.blue,
          title: Text('widget_use'),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 250,
                      color: Colors.orange,
                      child: Center(child: Text('container 0')),
                    ),
                  ),

                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 250,
                      color: Colors.yellow,
                      child: Center(child: Text('container 1')),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 250,
                      color: Colors.green,
                      child: Center(child: Text('container 2')),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              Expanded(
                flex: 0,
                child: Container(
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://images.pexels.com/photos/326055/pexels-photo-326055.jpeg',
                      ),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [BoxShadow(color: Colors.blue, blurRadius: 20)],
                  ),
                  child: Center(
                    child: Text(
                      'Container 3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
