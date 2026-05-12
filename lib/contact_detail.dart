import 'package:flutter/material.dart';

class Detail extends StatefulWidget {
  const Detail({super.key});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              child: Center(
                child: CircleAvatar(
                  radius: 60.0,
                  backgroundImage: AssetImage('images/profile.jpg'),
                ),
              ),
            ),
            const Text(
              "+62 896-0844-6726",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF192652),
              ),
            ),
            const Text(
              "Scammer",
              style: TextStyle(fontSize: 12, color: Colors.orange),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.sim_card, size: 16, color: Colors.grey,),
                SizedBox(width: 5,),
                Text('Indonesia')
              ],
            ),
            SizedBox(height: 20),
            Container(
              child: ListTile(
                title: Text('+62 896-0844-6726', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                  'Phone',
                  style: TextStyle(color: Colors.grey),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.phone),
                    SizedBox(width: 12,),
                    Icon(Icons.message_rounded),
                    SizedBox(width: 12,),
                    Icon(Icons.videocam),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  title: Text('WhatsApp', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Icon(Icons.navigate_next)
                )
              ),
            ),
            Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  title: Text('Meet', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Icon(Icons.navigate_next)
                )
              ),
            ),
            SizedBox(height: 20),
            Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  title: Text('Call Recordings', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Icon(Icons.navigate_next)
                )
              ),
            ),
            SizedBox(height: 20),
            Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  title: Text('Create New Contact', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Icon(Icons.navigate_next)
                )
              ),
            ),
            Container(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  title: Text('Add to Existing Contact', style: TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Icon(Icons.navigate_next)
                )
              ),
            ),
          ]
        ),
      )
    );
  }
}
