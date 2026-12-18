
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lake View App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lake View'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=1000',
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Beautiful Lake View',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Rwanda • Nature and Tourism'),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange),
                      Text(' 4.8 (250 reviews)'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Enjoy the beautiful scenery, fresh air and '
                    'peaceful environment around this wonderful lake.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      actionButton(
                        context,
                        Icons.call,
                        'Call',
                        const CallPage(),
                      ),
                      actionButton(
                        context,
                        Icons.directions,
                        'Route',
                        const RoutePage(),
                      ),
                      actionButton(
                        context,
                        Icons.share,
                        'Share',
                        const SharePage(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget actionButton(
  BuildContext context,
  IconData icon,
  String label,
  Widget page,
) {
  return Column(
    children: [
      IconButton(
        icon: Icon(icon, color: Colors.teal),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
      Text(label),
    ],
  );
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
   
final contacts = [
  {'name': 'Reception', 'phone': '+250788123456'},
  {'name': 'Tour Guide', 'phone': '+250788234567'},
  {'name': 'Customer Service', 'phone': '+250788345678'},
  {'name': 'Information Desk', 'phone': '+250788456789'},
  {'name': 'Management', 'phone': '+250788567890'},
  {'name': 'Booking Office', 'phone': '+250788123457'},
  {'name': 'Security', 'phone': '+250788123458'},
  {'name': 'Restaurant', 'phone': '+250788123459'},
  {'name': 'Transport', 'phone': '+250788123460'},
  {'name': 'Hotel Manager', 'phone': '+250788123461'},
  {'name': 'Tourist Support', 'phone': '+250788123462'},
  {'name': 'Emergency Desk', 'phone': '+250788123463'},
  {'name': 'Ticket Office', 'phone': '+250788123464'},
  {'name': 'Visitor Centre', 'phone': '+250788123465'},
  {'name': 'Administration', 'phone': '+250788123466'},
];

    return Scaffold(
      appBar: AppBar(title: const Text('Call Contacts')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.teal),
              title: Text(contacts[index]['name']!),
              subtitle: Text(contacts[index]['phone']!),
              trailing: const Icon(Icons.phone),
            ),
          );
        },
      ),
    );
  }
}

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Route')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=800',
              height: 250,
              fit: BoxFit.cover,
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Explore the beautiful lake and enjoy the journey.',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Share')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=800',
              height: 250,
              fit: BoxFit.cover,
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Share this beautiful destination with your friends.',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
