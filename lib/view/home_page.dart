import 'package:flutter/material.dart';
import 'package:task1/ressourse/data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          setState(() {
            name.add('new student');
            id.add(name.length + 1);
            image.add('assets/images/boy4.jpg');
          });
        },
        child: Center(child: Icon(Icons.add, color: Colors.white)),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios, color: Colors.blue),
        centerTitle: true,
        title: Text(
          "Class 10-A Students",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: (name.isNotEmpty)
          ? ListView.builder(
              itemCount: name.length,
              itemBuilder: (context, indx) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white,
                    ),
                    child: Dismissible(
                      key: Key(name[indx]),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) {
                        setState(() {
                          name.removeAt(indx);
                        });
                      },
                      child: Center(
                        child: ListTile(
                          leading: Image.asset(
                            image[indx],
                            fit: BoxFit.fill,
                          ),
                          title: Text(name[indx]),
                          subtitle: Text(
                            id[indx].toString(),
                            style: TextStyle(color: Colors.grey),
                          ),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                      ),
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Text(
                "there isn't any student",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
    );
  }
}
