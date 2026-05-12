import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'contact_detail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Telepon',
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List Contact = [
    "0896-0844-6726",
    "0812-5242-4376",
    "0842-1247-4247",
    "0878-2134-4126",
    "0867-5454-2739",
    "0839-1234-2497",
  ];

  void newContact() {
    setState(() {
      Contact.add("0812-6726-0809");
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          actions: const [
            Icon(Icons.search, color: Colors.black),
            SizedBox(width: 12),
            Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Icon(Icons.settings, color: Colors.black),
            ),
          ],
        ),

        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Recents",
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TabBar(
                    tabs: [
                      Text(
                        "All",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "Missed",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    itemCount: Contact.length,
                    itemBuilder: (context, index) {
                      bool isRejected = index >= 6;
                      return ListTile(
                        leading: Icon(
                          isRejected
                              ? Icons.phone_missed
                              : Icons.phone_callback,
                          color: isRejected ? Colors.red : Colors.black,
                        ),
                        title: Text(
                          Contact[index],
                          style: TextStyle(color: isRejected ? Colors.red : Colors.black),
                        ),
                        subtitle: Row(
                          children: [
                            Icon(
                              Icons.sim_card_alert_outlined,
                              size: 16,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Indonesia",
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "19:10 ",
                              style: TextStyle(
                                color: isRejected ? Colors.red : Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(width: 8),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Detail(),
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.info_outline_rounded,
                                size: 24,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  ListView.builder(
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Icon(Icons.phone_missed, color: Colors.red),
                        title: Text(
                          "0812-6726-0809",
                          style: TextStyle(color: Colors.black),
                        ),
                        subtitle: Row(
                          children: [
                            Icon(
                              Icons.sim_card_alert_outlined,
                              size: 16,
                              color: Colors.red,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              "Indonesia",
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "19:10 ",
                              style: TextStyle(color: Colors.red, fontSize: 12),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Detail(),
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.info_outline_rounded,
                                size: 24,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              newContact();
            });
          },
          backgroundColor: Colors.white,
          child: const Icon(Icons.drag_handle, color: Colors.black),
        ),
      ),
    );
  }
}


//Before pake TabBar dan TabBarView
// Simpen di samping return

// Scaffold(
    //   appBar: AppBar(
    //     backgroundColor: Colors.transparent,
    //     actions: const [
    //       Icon(Icons.search, color: Colors.black),
    //       SizedBox(width: 12),
    //       Padding(
    //         padding: EdgeInsets.only(right: 16.0),
    //         child: Icon(Icons.settings, color: Colors.black),
    //       ),
    //     ],
    //   ),
    //   body: Column(
    //     children: [
    //       Padding(
    //         padding: const EdgeInsets.all(20),
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Text(
    //               "Recents",
    //               style: GoogleFonts.poppins(
    //                 fontSize: 30,
    //                 fontWeight: FontWeight.bold,
    //               ),
    //             ),
    //             const SizedBox(height: 10),
    //             Row(
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: [
    //                 Column(
    //                   mainAxisSize: MainAxisSize.min,
    //                   children: [
    //                     const Text(
    //                       "All",
    //                       style: TextStyle(
    //                         fontSize: 16,
    //                         fontWeight: FontWeight.bold,
    //                         color: Colors.black,
    //                       ),
    //                     ),
    //                     const SizedBox(height: 4),
    //                     Container(
    //                       height: 3,
    //                       width: 30,
    //                       color: Colors.green,
    //                     ),
    //                   ],
    //                 ),
    //                 const SizedBox(width: 40),
    //                 Column(
    //                   mainAxisSize: MainAxisSize.min,
    //                   children: const [
    //                     Text(
    //                       "Missed",
    //                       style: TextStyle(
    //                         fontSize: 16,
    //                         color: Colors.grey,
    //                       ),
    //                     ),
    //                     SizedBox(height: 7),
    //                   ],
    //                 ),
    //               ],
    //             ),
    //           ],
    //         ),
    //       ),
    //       Expanded(
    //         child: ListView.builder(
    //           itemCount: 10,
    //           itemBuilder: (context, index) {
    //             bool isRejected = index >= 8;
    //             return ListTile(
    //               leading: Icon(
    //                 isRejected ? Icons.phone_missed : Icons.phone_callback,
    //                 color: isRejected ? Colors.red : Colors.black,
    //               ),
    //               title: Text(
    //                 "+62 896-0844-6726",
    //                 style: TextStyle(
    //                   color: isRejected ? Colors.red : Colors.black,
    //                 ),
    //               ),
    //               subtitle: Row(
    //                 children: [
    //                   Icon(
    //                     Icons.sim_card_alert_outlined,
    //                     size: 16,
    //                     color: isRejected ? Colors.red : Colors.grey,
    //                   ),
    //                   SizedBox(width: 5),
    //                   Text(
    //                     "Indonesia",
    //                     style: TextStyle(
    //                       color: isRejected ? Colors.red : Colors.black,
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //               trailing: Row(
    //                 mainAxisSize: MainAxisSize.min,
    //                 children: [
    //                   Text(
    //                     "19:10 ",
    //                     style: TextStyle(
    //                       color: isRejected ? Colors.red : Colors.grey,
    //                       fontSize: 12,
    //                     ),
    //                   ),
    //                   SizedBox(width: 8),
    //                   IconButton(
    //                     onPressed: () {
    //                       Navigator.push(
    //                         context,
    //                         MaterialPageRoute(
    //                           builder: (context) => const Detail(),
    //                         ),
    //                       );
    //                     },
    //                     icon: Icon(
    //                       Icons.info_outline_rounded,
    //                       size: 24,
    //                       color: isRejected ? Colors.red : Colors.black,
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             );
    //           },
    //         ),
    //       ),
    //     ],
    //   ),
    //   floatingActionButton: FloatingActionButton(
    //   onPressed: () {},
    //   backgroundColor: Colors.white,
    //   child: const Icon(Icons.drag_handle,
    //       color: Colors.black),
    //   ),
    // );