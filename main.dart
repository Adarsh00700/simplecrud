import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CrudPage());
  }
}

class CrudPage extends StatefulWidget {
  const CrudPage({super.key});

  @override
  _CrudPageState createState() => _CrudPageState();
}

class _CrudPageState extends State<CrudPage> {
  List<String> items = [];
  TextEditingController controller = TextEditingController();

  int? editingIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple CRUD")),
      body: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "Enter name",
              suffixIcon: IconButton(
                icon: Icon(Icons.save),
                onPressed: () {
                  if (editingIndex == null) {
                    // CREATE
                    setState(() {
                      items.add(controller.text);
                    });
                  } else {
                    // UPDATE
                    setState(() {
                      items[editingIndex!] = controller.text;
                      editingIndex = null;
                    });
                  }
                  controller.clear();
                },
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(items[index]),

                  // UPDATE (edit button)
                  leading: IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      controller.text = items[index];
                      editingIndex = index;
                    },
                  ),

                  // DELETE
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        items.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
