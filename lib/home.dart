import 'package:flutter/material.dart';
import 'package:sqflite_app/db.dart';
import 'package:sqflite_app/model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final taskController = TextEditingController();
  final descriptionController = TextEditingController();
  @override
  void dispose() {
    taskController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("My Tasks")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan,
        onPressed: () async {
          showModalBottomSheet(
            context: context,
            builder: (ctx) {
              return Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: taskController,
                        decoration: InputDecoration(
                          label: Text("Task number"),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        controller: descriptionController,
                        decoration: InputDecoration(
                          label: Text("description"),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          await DatabaseHelper.instance.insertTask(
                            Model(
                              description: descriptionController.text,
                              task: taskController.text,
                            ),
                          );
                          setState(() {});
                        },
                        child: Text("Add"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: DatabaseHelper.instance.getTask(),
        builder: (context, snapShot) {
          if (snapShot.connectionState == ConnectionState.done) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: snapShot.data?.length ?? 0,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(15),
                  height: 100,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        blurStyle: BlurStyle.solid,
                        blurRadius: 7,
                        offset: Offset(4, 6),
                        color: Colors.blueGrey,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "${snapShot.data![index].task} ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () async {
                                await DatabaseHelper.instance.deleteTask(
                                  snapShot.data![index].id!,
                                );

                                setState(() {});
                              },
                              icon: Icon(Icons.delete),
                            ),
                          ],
                        ),

                        Text("${snapShot.data![index].description} "),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
