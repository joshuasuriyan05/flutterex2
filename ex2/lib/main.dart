import 'package:flutter/material.dart'; 
 
void main() {   runApp(const MyApp()); 
} 
 
class MyApp extends StatelessWidget { 
  const MyApp({super.key}); 
 
  @override 
  Widget build(BuildContext context) {     return MaterialApp(       title: 'Daily Planner App',       home: Scaffold(         backgroundColor: const Color.fromARGB(255, 210, 226, 255),         appBar: AppBar(           title: const Text(             'Daily Planner App',             style: TextStyle(letterSpacing: 4), 
          ), 
          backgroundColor: const Color.fromARGB(255, 240, 189, 206), 
          centerTitle: true, 
        ), 
        body: ListView(           padding: const EdgeInsets.all(12),           children: const [             MyListItem(                 taskName: 'Morning Run', icon: Icons.directions_run, time: '06:00 AM'),             MyListItem(                 taskName: 'Team Meeting', icon: Icons.group, time: '09:30 AM'), 
            MyListItem(taskName: 'Work Session', icon: Icons.work, time: '11:00 AM'), 
            MyListItem(taskName: 'Lunch Break', icon: Icons.restaurant, time: '01:00 PM'), 
            MyListItem(taskName: 'Grocery Shopping', icon: Icons.local_grocery_store, time: '05:00 PM'),           ], 
        ), 
      ), 
    ); 
  } 
} 
 
class MyListItem extends StatelessWidget {   final String taskName;   final IconData icon;   final String time; 
 
  const MyListItem({     super.key,     required this.taskName,     required this.icon,     required this.time, 
  }); 
 
  void _markDone(BuildContext context) { 
    ScaffoldMessenger.of(context).showSnackBar( 
      SnackBar(content: Text('Marked "$taskName" as done')), 
    ); 
  } 
 
  @override 
  Widget build(BuildContext context) {     return Card(       margin: const EdgeInsets.symmetric(vertical: 8),       shape: RoundedRectangleBorder(         borderRadius: BorderRadius.circular(12),         side: const BorderSide(color: Colors.grey, width: 0.5), 
      ), 
      elevation: 1,       color: Colors.white,       child: Row(         children: [           Container(             padding: const EdgeInsets.all(16),             color: Colors.grey[200],             width: 120,             height: 120,             child: Icon(icon, size: 56, color: Colors.deepPurple), 
          ), 
          const SizedBox(width: 12),           Expanded(             child: Padding(               padding: const EdgeInsets.symmetric(vertical: 12),               child: Column(                 crossAxisAlignment: CrossAxisAlignment.start, 
                children: [                   Text(                     taskName,                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600), 
                  ), 
                  const SizedBox(height: 12),                   Text(                     time, 
                    style: const TextStyle(fontSize: 16, color: Colors.black54), 
                  ), 
                  const SizedBox(height: 12),                   Align(                     alignment: Alignment.centerLeft,                     child: ElevatedButton(                       onPressed: () => _markDone(context),                       style: ElevatedButton.styleFrom(                         backgroundColor: Colors.deepPurple,                         foregroundColor: Colors.white, 
                      ), 
                      child: const Text('Mark Done'), 
                    ), 
                  ), 
                ], 
              ), 
            ), 
          ), 
        ], 
      ), 
    ); 
  } 
} 
