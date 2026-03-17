import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const MyHomePage(title: 'Home'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          PopupMenuButton(
            color: Colors.white,
              shadowColor: Colors.blue,
              position: PopupMenuPosition.under,
              elevation: 11,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(11)
              ),
              itemBuilder: (_){
            return [
              PopupMenuItem(
                onTap: (){},
                child: Row(
                  children: [
                    Icon(Icons.settings,color: Colors.blueAccent,),
                    SizedBox(width: 10,),
                    Text("Setting",style: TextStyle(color: Colors.blueAccent),)
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: (){},
                child: Row(
                  children: [
                    Icon(Icons.menu,color: Colors.blueAccent,),
                    SizedBox(width: 10,),
                    Text("Menu",style: TextStyle(color: Colors.blueAccent),)
                  ],
                ),
              ),
              PopupMenuItem(
                onTap: (){},
                child: Row(
                  children: [
                    Icon(Icons.logout,color: Colors.blueAccent,),
                    SizedBox(width: 10,),
                    Text("Logout",style: TextStyle(color: Colors.blueAccent),)
                  ],
                ),
              ),


            ];
          })
        ],
        leading: Icon(Icons.account_circle),
        foregroundColor: Colors.white,
        elevation: 11,
        shadowColor: Colors.blue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(21))
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
