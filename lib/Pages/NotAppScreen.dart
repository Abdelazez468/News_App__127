import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pages/ProfilePage.dart';
import 'package:flutter_application_1/Provider/NotApp.dart';
import 'package:flutter_application_1/Provider/ProfileProvider.dart';
import 'package:provider/provider.dart';

class Notappscreen extends StatelessWidget {
  Notappscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Profileprovider profileprovider = Provider.of<Profileprovider>(context);
    NotappProvider notappProvider = Provider.of<NotappProvider>(context);
    TextEditingController titleController = TextEditingController();
    TextEditingController descriptionController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: Text(
          'Notes',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        color: Colors.black,
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            Container(
              width: 500,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.note, color: Colors.white, size: 30),

                      SizedBox(width: 10),
                      Text(
                        "Notes",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  IconButton(
                    onPressed: () async {
                      await profileprovider.getProfile();
                      if (profileprovider.profilemodel != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Profilepage(
                              email:
                                  profileprovider.profilemodel!.data["email"],
                              name: profileprovider.profilemodel!.data["name"],
                              phone:
                                  profileprovider.profilemodel!.data["phone"],
                            ),
                          ),
                        );
                      }
                    },
                    icon: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                height: 700,
                width: 700,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: EdgeInsets.all(20),

                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Your Notes",
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    Expanded(
                      child: Consumer<NotappProvider>(
                        builder: (context, value, child) {
                          if (value.notappModel == null) {
                            value.getAllNotapp();
                            return Center(child: CircularProgressIndicator());
                          }
                          return ListView.builder(
                            itemCount: value.notappModel!.notapp.length,
                            itemBuilder: (context, index) {
                              final note = value.notappModel!.notapp[index];
                              return Container(
                                margin: EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white70,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black,
                                      blurRadius: 7,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ListTile(
                                  title: Text(
                                    note['title'],
                                    maxLines: 1,
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        note["description"],
                                        maxLines: 1,
                                        style: TextStyle(color: Colors.black),
                                      ),
                                      SizedBox(height: 5),

                                      Row(
                                        children: [
                                          Icon(
                                            Icons.date_range,
                                            color: Colors.black,
                                            size: 20,
                                          ),

                                          SizedBox(width: 10),
                                          Text(
                                            note["date"],
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  trailing: IconButton(
                                    icon: Icon(Icons.delete, color: Colors.red),
                                    onPressed: () async {
                                      await notappProvider.deleteNote(
                                        note["id"],
                                      );
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                            SnackBar(
                                              content: Text("Note deleted"),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Add Note",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: titleController,
                        decoration: InputDecoration(
                          labelText: "Title",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: descriptionController,
                        decoration: InputDecoration(
                          labelText: "Description",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    ElevatedButton(
                      onPressed: () async {
                        if (titleController.text.isEmpty ||
                            descriptionController.text.isEmpty) {
                          Navigator.pop(context);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.redAccent,
                              content: Text(
                                "Title & Description is required",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        } else {
                          await notappProvider.addNote(
                            titleController.text,
                            descriptionController.text,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.green,
                              content: Text(
                                "Add",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );

                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        fixedSize: Size(150, 50),
                      ),
                      child: Text(
                        "Add Note",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
