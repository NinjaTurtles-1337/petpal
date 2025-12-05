import 'package:flutter/material.dart';

void main() {
  runApp(PetPalApp());
}

class PetPalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

//
// 🌸 Sample Pets (will stay + user can add more)
//
List<Map<String, String>> pets = [
  {
    "name": "Bruno",
    "type": "Dog",
    "age": "3",
    "image":
        "https://images.unsplash.com/photo-1517849845537-4d257902454a?fit=crop&w=200&q=80"
  },
  {
    "name": "snowy",
    "type": "dog",
    "age": "2",
    "image":
        "https://images.unsplash.com/photo-1517423440428-a5a00ad493e8?fit=crop&w=200&q=80"
  },
  {
    "name": "Kiwi",
    "type": "Bird",
    "age": "1",
    "image":
        "https://images.unsplash.com/photo-1507149833265-60c372daea22?fit=crop&w=200&q=80"
  },
  {
    "name": "Bella",
    "type": "cat",
    "age": "4",
    "image":
        "https://images.unsplash.com/photo-1518791841217-8f162f1e1131?fit=crop&w=200&q=80"
  },
];

// 🏡 Home Screen
//
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text(
          "PetPal",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(15),
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: pets.length,
        itemBuilder: (context, index) {
          var pet = pets[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => PetProfileScreen(pet: pet)));
            },
            child: Card(
              color: Colors.pink.shade100,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(pet["image"]!),
                    backgroundColor: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    pet["name"]!,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple),
                  ),
                  Text("${pet["type"]!}, ${pet["age"]} yrs"),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purpleAccent,
        child: Icon(Icons.add),
        onPressed: () async {
          // Navigate to AddPetScreen and wait for result
          final newPet = await Navigator.push(
              context, MaterialPageRoute(builder: (_) => AddPetScreen()));

          // If user added a pet, update the list
          if (newPet != null) {
            setState(() {
              pets.add(newPet);
            });
          }
        },
      ),
    );
  }
}

//
// ➕ Add Pet Screen
//
class AddPetScreen extends StatefulWidget {
  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController ageCtrl = TextEditingController();
  TextEditingController imageCtrl = TextEditingController();
  String type = "Dog";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text("Add Pet"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Icon(Icons.pets, size: 80, color: Colors.purple),
              SizedBox(height: 20),

              // Name
              TextField(
                controller: nameCtrl,
                decoration: _input("Pet Name"),
              ),
              SizedBox(height: 15),

              // Type
              DropdownButtonFormField(
                value: type,
                decoration: _input("Pet Type"),
                items: ["Dog", "Cat", "Bird"]
                    .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                    .toList(),
                onChanged: (v) => setState(() => type = v.toString()),
              ),
              SizedBox(height: 15),

              // Age
              TextField(
                controller: ageCtrl,
                keyboardType: TextInputType.number,
                decoration: _input("Age"),
              ),
              SizedBox(height: 15),

              // Image URL
              TextField(
                controller: imageCtrl,
                decoration: _input("Image URL (optional)"),
              ),

              SizedBox(height: 25),
              ElevatedButton(
                style: _btn(),
                onPressed: () {
                  String imageUrl = imageCtrl.text.isNotEmpty
                      ? imageCtrl.text
                      : "https://images.unsplash.com/photo-1517849845537-4d257902454a?fit=crop&w=200&q=80";

                  // Return new pet to previous screen
                  Navigator.pop(context, {
                    "name": nameCtrl.text,
                    "type": type,
                    "age": ageCtrl.text,
                    "image": imageUrl
                  });
                },
                child: Text("Save Pet"),
              )
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _input(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  ButtonStyle _btn() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.purpleAccent,
      padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}

//
// 🐾 Pet Profile Screen
//
class PetProfileScreen extends StatelessWidget {
  final Map<String, String> pet;
  PetProfileScreen({required this.pet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text("${pet["name"]}'s Profile"),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          CircleAvatar(
            radius: 65,
            backgroundImage: NetworkImage(pet["image"]!),
            backgroundColor: Colors.white,
          ),
          SizedBox(height: 15),
          Text(
            pet["name"]!,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text("${pet["type"]!} • ${pet["age"]} yrs"),
          SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purpleAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
            child: Text("Add Reminder"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SetReminderScreen(petName: pet["name"]!),
                ),
              );
            },
          ),
          TextButton(
            child: Text("View Reminders"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ReminderListScreen()),
              );
            },
          )
        ],
      ),
    );
  }
}

//
// ⏰ Set Reminder Screen
//
class SetReminderScreen extends StatefulWidget {
  final String petName;
  SetReminderScreen({required this.petName});

  @override
  State<SetReminderScreen> createState() => _SetReminderScreenState();
}

class _SetReminderScreenState extends State<SetReminderScreen> {
  String type = "Feeding";
  String selectedTime = "";

  TextEditingController noteCtrl = TextEditingController();

  List<String> times = ["Morning", "Afternoon", "Evening", "Night"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text("Set Reminder"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type
            DropdownButtonFormField(
              value: type,
              decoration: _input("Reminder Type"),
              items: [
                "Feeding",
                "Grooming",
                "Vaccination",
                "Medication",
                "Vet Visit"
              ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => type = v.toString()),
            ),
            SizedBox(height: 15),

            Text("Select Time:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),

            Wrap(
              spacing: 10,
              children: times.map((t) {
                bool active = selectedTime == t;

                return ChoiceChip(
                  label: Text(t),
                  selected: active,
                  selectedColor: Colors.purpleAccent,
                  backgroundColor: Colors.white,
                  labelStyle:
                      TextStyle(color: active ? Colors.white : Colors.black),
                  onSelected: (_) {
                    setState(() => selectedTime = t);
                  },
                );
              }).toList(),
            ),

            SizedBox(height: 20),

            TextField(
              controller: noteCtrl,
              decoration: _input("Notes"),
            ),

            SizedBox(height: 25),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              child: Text("Save"),
              onPressed: () {
                if (selectedTime.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please select a time")),
                  );
                  return;
                }

                reminders.add({
                  "type": type,
                  "time": selectedTime,
                });

                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }

  InputDecoration _input(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}

//
// 🕒 Reminder List Screen
//
List<Map<String, String>> reminders = [
  {"type": "Feeding", "time": "Morning"},
  {"type": "Grooming", "time": "Evening"},
];

class ReminderListScreen extends StatefulWidget {
  @override
  State<ReminderListScreen> createState() => _ReminderListScreenState();
}

class _ReminderListScreenState extends State<ReminderListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text("Reminders"),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          var r = reminders[index];

          return Card(
            color: Colors.purple.shade100,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.notifications_active, color: Colors.white),
              title: Text(
                r["type"]!,
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              subtitle: Text(
                r["time"]!,
                style: TextStyle(color: Colors.white70),
              ),
              trailing: Icon(Icons.delete, color: Colors.white),
              onTap: () {
                setState(() {
                  reminders.removeAt(index);
                });
              },
            ),
          );
        },
      ),
    );
  }
}
