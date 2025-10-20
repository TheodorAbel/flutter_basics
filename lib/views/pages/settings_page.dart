import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key,
  required this.title,
  });

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}


class _SettingsPageState extends State<SettingsPage> {
  TextEditingController controller = TextEditingController();
  bool? isChecked = false;
  bool isSwitch = false;
  double sliderValue = 50.0; // between 0.0 and 100.0
  String? menuItem;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        //automaticallyImplyLeading: false,
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              DropdownButton(
                value: menuItem,
                items: [
                  DropdownMenuItem(value: "e1", child: Text('Element 1')),
                  DropdownMenuItem(value: "e2", child: Text('Element 2')),
                  DropdownMenuItem(value: "e3", child: Text('Element 3')),
                ],
                onChanged: (String? value) {
                  setState(() {
                    menuItem = value;
                  });
                },
              ),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  labelText: "Username",
                  hintText: "Enter your name",
                  prefixIcon: Icon(Icons.person),
                  suffixIcon: Icon(Icons.clear),
                  border: OutlineInputBorder(),
                ),
                onEditingComplete: () {
                  setState(() {});
                },
              ),
              Text(controller.text),
              Checkbox(
                tristate: true,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              CheckboxListTile(
                title: Text("Click me"),
                tristate: true,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              Switch(
                value: isSwitch,
                onChanged: (bool value) {
                  setState(() {
                    isSwitch = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                title: Text("Switch me"),
                value: isSwitch,
                onChanged: (bool value) {
                  setState(() {
                    isSwitch = value;
                  });
                },
              ),
              /* Slider(
              value: sliderValue,
              min: 0.0, // minimum value
              max: 100.0, // maximum value
              divisions: 10, // optional - adds tick marks
              label: sliderValue
                  .round()
                  .toString(), // optional - shows value label
              onChanged: (double value) {
                setState(() {
                  sliderValue = value;
                });
              },
            ), */
              /*  GestureDetector(
              onTap: () {
                print("image selected");
              },
              child: Image.asset("assets/images/chess.jpg"),
            ), */
              InkWell(
                splashColor: Colors.amber,
                onTap: () {
                  print("image selected");
                },
                child: Container(
                  height: 20,
                  width: double.infinity,
                  color: Colors.white12,
                ),
              ),
              ElevatedButton(onPressed: () {}, child: Text("Click me")),
              TextButton(onPressed: () {}, child: Text("Click me")),
              FilledButton(onPressed: () {}, child: Text("Click me")),
              OutlinedButton(onPressed: () {}, child: Text("Click me")),
              CloseButton(onPressed: () {}),
              BackButton(onPressed: () {}),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.black,
                ),
                child: Text("Click me"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
