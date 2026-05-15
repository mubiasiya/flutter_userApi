import 'package:flutter/material.dart';
import 'package:user_list/models/user.dart';
import 'package:user_list/service/apiService.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MyHomePage(title: 'USER LISTS'),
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
  final Apiservice apiservice = Apiservice();
  late Future<List<User>> users;

  @override
  void initState() {
    super.initState();
    users = apiservice.fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,

        title: Text(widget.title),
      ),
      body: Center(
        child: FutureBuilder(
          future: users,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error,${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('No user found'));
            }

            List<User> users=snapshot.data!;
            
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context,index){
                final user=users[index];
                return Center(
                  child: Card(
                    color: const Color.fromARGB(255, 240, 238, 236),
                    child: ListTile(
                      title: Text(user.name,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                      ),),
                      subtitle: Column(
                        children: [
                          Text(user.email,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            fontStyle: FontStyle.italic

                          ),),
                          Text(user.comp.name,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            fontStyle: FontStyle.italic

                          ),),




                        ],
                      ),
                      trailing: Text(user.phone),
                    ),
                    
                  ),
                );

              });

          },
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
