// // import 'package:flutter/material.dart';
// // import 'package:onboarding/loginpage.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// // void main() {
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(home: const StartPage());
// //   }
// // }

// // class StartPage extends StatefulWidget {
// //   const StartPage({super.key});

// //   @override
// //   State<StartPage> createState() => _StartPageState();
// // }

// // class _StartPageState extends State<StartPage> {
// //   bool showLogin = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     check();
// //   }

// //   void check() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     setState(() {
// //       showLogin = prefs.getBool('onboarding8Done') ?? false;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     // if (showLogin) {
// //     //   return Loginpage();
// //     // } else {
// //     //   return OnboardingPage();
// //     // }

// //     return showLogin ? Loginpage() : OnboardingPage();
// //   }
// // }

// // class OnboardingPage extends StatefulWidget {
// //   const OnboardingPage({super.key});

// //   @override
// //   State<OnboardingPage> createState() => _OnboardingPageState();
// // }

// // class _OnboardingPageState extends State<OnboardingPage> {
// //   final PageController controller = PageController();
// //   int index = 0;

// //  final List<Color> pageColors = [
// //     Colors.brown,
// //     Colors.green,
// //     Colors.blue,
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: AnimatedContainer(
// //          duration: const Duration(milliseconds: 100),
// //          curve: Curves.elasticOut,
// //         color: pageColors[index],

// //         child: Stack(
// //           children: [
// //             PageView(
// //               controller: controller,
// //               onPageChanged: (i) => setState(() => index = i),
// //               children: [
// //                 pageItem(
// //                   bgColor: Colors.brown.shade200,
// //                   title: "Find Best Collections", descr: 'dhdddddddddd',
// //                   // image: Image.asset('assets/heathicon.jpg'),
// //                 ),

// //                 pageItem(
// //                   bgColor: Colors.green.shade300,
// //                   title: "Women’s Trend", descr: 'wwwwwwwwwwwwww',
// //                   //  image: Image.asset('assets/heathicon.jpg'),
// //                 ),

// //                 lastPage(),
// //               ],
// //             ),

// //             Positioned(
// //               bottom: 260,
// //               left: 0,
// //               right: 0,
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Dot(active: index == 0),
// //                   Dot(active: index == 1),
// //                   Dot(active: index == 2),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // Widget pageItem({required Color bgColor, required String title, required Image image}) {
// //   Widget pageItem({required Color bgColor, required String title, required String descr}) {
// //     return Padding(
// //       padding: const EdgeInsets.all(24),
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Container(
// //             height: 260,
// //             width: double.infinity,
// //             decoration: BoxDecoration(
// //               color: bgColor,
// //               borderRadius: BorderRadius.circular(40),
// //             ),
// //             child: const Icon(Icons.shopping_bag, size: 140),
// //             // child: Padding(
// //             //   padding: const EdgeInsets.all(10.0),
// //             //   child: image,
// //             // ),
// //           ),

// //           const SizedBox(height: 30),

// //           Text(
// //             title,
// //             style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
// //             textAlign: TextAlign.center,
// //           ),

// //           const SizedBox(height: 30),

// //           Text(
// //             descr,
// //             style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
// //             textAlign: TextAlign.center,
// //           ),
// //           // Row(
// //           //   mainAxisAlignment: MainAxisAlignment.center,
// //           //   children: [
// //           //     Dot(active: index == 0),
// //           //     Dot(active: index == 1),
// //           //     Dot(active: index == 2),
// //           //   ],
// //           // ),
// //           const SizedBox(height: 100),

// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               TextButton(
// //                 onPressed: () {
// //                   controller.jumpToPage(2);
// //                 },
// //                 child: const Text("Skip"),
// //               ),
// //               AnimatedContainer(
// //                  duration: const Duration(milliseconds: 400),
// //                 child: CircleAvatar(
// //                   radius: 28,
// //                   backgroundColor: bgColor,
// //                   child: IconButton(
// //                     icon: const Icon(Icons.arrow_forward),
// //                     color: Colors.white,
// //                     onPressed: () {
// //                       controller.nextPage(
// //                         duration: const Duration(milliseconds: 300),
// //                         curve: Curves.ease,
// //                       );
// //                     },
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget lastPage() {
// //     return Padding(
// //       padding: const EdgeInsets.all(24),
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Container(
// //             height: 260,
// //             width: double.infinity,
// //             decoration: BoxDecoration(
// //               color: Colors.blue.shade200,
// //               borderRadius: BorderRadius.circular(40),
// //             ),
// //             child: const Icon(Icons.shopping_bag, size: 140),
// //           ),

// //           const SizedBox(height: 30),

// //           const Text(
// //             "Take Everything With You",
// //             style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
// //             textAlign: TextAlign.center,
// //           ),

// //           // const SizedBox(height: 50),

// //           // Row(
// //           //   mainAxisAlignment: MainAxisAlignment.center,
// //           //   children: [
// //           //     Dot(active: index == 0),
// //           //     Dot(active: index == 1),
// //           //     Dot(active: index == 2),
// //           //   ],
// //           // ),
// //           const SizedBox(height: 130),

// //           Align(
// //             alignment: Alignment.bottomRight,
// //             child: FloatingActionButton(
// //               elevation: 0,
// //               shape: RoundedRectangleBorder(
// //     borderRadius: BorderRadius.circular(15),
// //   ),
// //               backgroundColor: Colors.blue.shade300,
// //               child: const Icon(Icons.arrow_forward, color: Colors.white),
// //               onPressed: () async {
// //                 final prefs = await SharedPreferences.getInstance();
// //                 await prefs.setBool('onboardingDone', true);

// //                 Navigator.push(
// //                   context,
// //                   MaterialPageRoute(builder: (_) => const Loginpage()),
// //                 );
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class Dot extends StatelessWidget {
// //   final bool active;

// //   const Dot({super.key, required this.active});

// //   @override
// //   Widget build(BuildContext context) {
// //     return AnimatedContainer(
// //       duration: const Duration(milliseconds: 300),
// //       margin: const EdgeInsets.all(4),
// //       height: 8,
// //       width: active ? 25 : 8,
// //       decoration: BoxDecoration(
// //         color: active ? Colors.black : Colors.grey,
// //         borderRadius: BorderRadius.circular(10),
// //       ),
// //     );
// //   }
// // }

import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() {
  runApp(const MaterialApp(home: HomePage()));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Database? data_base;

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final percentageController = TextEditingController();

  List<Map<String, dynamic>> users = [];

  
 
  int? editingId;

  //--------------------------------------------------
  /// CREATE DB
  //--------------------------------------------------
  Future<void> createDB() async {

    data_base = await openDatabase(
      join(await getDatabasesPath(), "users.db"),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          age TEXT,
          percentage TEXT
        )
        ''');
      },
    );

    loadUsers();
  }

  //--------------------------------------------------
  /// INSERT
  //--------------------------------------------------
  Future<void> insertUser() async {

    await data_base!.insert("users", {
      "name": nameController.text,
      "age": ageController.text,
      "percentage": percentageController.text,
    });

    clearFields();
    loadUsers();
  }

  //--------------------------------------------------
  /// UPDATE
  //--------------------------------------------------
  Future<void> updateUser() async {

    await data_base!.update(
      "users",
      {
        "name": nameController.text,
        "age": ageController.text,
        "percentage": percentageController.text,
      },
      where: "id=?",
      whereArgs: [editingId],
    );

    editingId = null;

    clearFields();
    loadUsers();
  }

  //--------------------------------------------------
  /// LOAD DATA OR READ DATA
  //--------------------------------------------------
  Future<void> loadUsers() async {

    final data = await data_base!.query("users");

    setState(() {
      users = data;
    });
  }

  //--------------------------------------------------
  /// DELETE
  //--------------------------------------------------
  Future<void> deleteUser(int id) async {

    await data_base!.delete(
      "users",
      where: "id=?",
      whereArgs: [id],
    );

    loadUsers();
  }

  //--------------------------------------------------
  void clearFields() {
    nameController.clear();
    ageController.clear();
    percentageController.clear();
  }

  //--------------------------------------------------
  @override
  void initState() {
    super.initState();
    createDB();
  }

  //--------------------------------------------------
  /// UI
  //--------------------------------------------------
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("CRUD Example")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// TEXTFIELDS
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),

            TextField(
              controller: ageController,
              decoration: InputDecoration(labelText: "Age"),
            ),

            TextField(
              controller: percentageController,
              decoration: InputDecoration(labelText: "Percentage"),
            ),

            SizedBox(height: 10),

            /// ⭐ SAME BUTTON
            ElevatedButton(
              onPressed: () {
                if (editingId == null) {
                  insertUser();
                } else {
                  updateUser();
                }
              },
              child: Text(
                  editingId == null ? "Save User" : "Update User"),
            ),

            Divider(),

            /// LIST
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {

                  return Card(
                    child: ListTile(
                      title: Text(users[index]["name"]),

                      subtitle: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text("Age: ${users[index]["age"]}"),
                          Text(
                              "Percentage: ${users[index]["percentage"]}%"),
                        ],
                      ),

                      /// EDIT BUTTON
                      leading: IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {

                          /// Auto fill fields
                          setState(() {
                            
                         
                          nameController.text =
                              users[index]["name"];

                          ageController.text =
                              users[index]["age"];

                          percentageController.text =
                              users[index]["percentage"];

                          editingId = users[index]["id"];
                           });
                        },
                      ),

                      /// DELETE
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () =>
                            deleteUser(users[index]["id"]),
                      ),
                    ),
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

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: const StartPage());
//   }
// }

// class StartPage extends StatefulWidget {
//   const StartPage({super.key});

//   @override
//   State<StartPage> createState() => _StartPageState();
// }

// class _StartPageState extends State<StartPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold( 

//       appBar: AppBar(title: Text("row")),
//       body: Container(
//         height: 500,
//         width: 500,
        
//         decoration: BoxDecoration(borderRadius: BorderRadius.circular(800),color: Colors.amber,),
//         child: Center(
//           child: Container(
//             margin: EdgeInsets.all(10),
//             height: 400,
//             width: 400,
//             color: Colors.red,
//             child: Center(child: Container(height: 300, width: 300, color: Colors.orange,
//             child: Center(child: Container(height: 200, width: 200, color: Colors.blue),),
            
//             ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
