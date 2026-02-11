import 'package:flutter/material.dart';
import 'http_helper.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  List users = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red[100],
        centerTitle: true,
        title: Text(
          'Users',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.red[800],
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index){
                        final userName = users[index]['firstName'];

                        return Card(
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5),
                          ),
                          color: Colors.red[100],
                          shadowColor: Colors.red[800],
                          child: ListTile(
                            tileColor: Colors.red[100],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(5),
                            ),
                            leading: Icon(
                              Icons.person,
                              size: 28,
                              color: Colors.red[800],
                            ),
                            title: Text(
                              userName,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.red[800],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                SizedBox(
                  height: 20,
                ),

                ElevatedButton(
                  onPressed: () async {
                    List usersNames = await HttpHelper.fetchData();
                    setState(() {
                      users = usersNames;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[100],
                      animationDuration: Duration(seconds: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      )
                  ),
                  child: Text(
                    'Fetch Users Names',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.red[800],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
