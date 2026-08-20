import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Roboto',
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('My Student Profile'),
        backgroundColor: Colors.grey[900],
      ),
      // put everything inside scroll view so it doesn't overflow on small screens
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // header part with profile picture and name
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              color: Colors.red[900],
              child: Column(
                children: [
                  // profile pic, replace with your actual image later
                  const CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.black,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Nathaniel E. Gana', // full name
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    '"Nate"', // nickname
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // personal info section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Colors.grey[900],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          'Personal Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ),
                      const Divider(color: Colors.red),

                      // Age
                      ListTile(
                        leading: const Icon(Icons.cake, color: Colors.red),
                        title: const Text('Age', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('20', style: TextStyle(color: Colors.white)),
                      ),

                      // Birthday
                      ListTile(
                        leading: const Icon(Icons.calendar_today, color: Colors.red),
                        title: const Text('Birthday', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('June 19, 2006', style: TextStyle(color: Colors.white)),
                      ),

                      // Address
                      ListTile(
                        leading: const Icon(Icons.home, color: Colors.red),
                        title: const Text('Address', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('Cabuyao, Laguna', style: TextStyle(color: Colors.white)),
                      ),

                      // Hobby
                      ListTile(
                        leading: const Icon(Icons.favorite, color: Colors.red),
                        title: const Text('Hobby', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('Editing', style: TextStyle(color: Colors.white)),
                      ),

                      // Motto
                      ListTile(
                        leading: const Icon(Icons.format_quote, color: Colors.red),
                        title: const Text('Motto', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text(
                          'Collect happy moments, not anxious thoughts.',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      // Course/Program
                      ListTile(
                        leading: const Icon(Icons.school, color: Colors.red),
                        title: const Text('Course/Program', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('BSIT', style: TextStyle(color: Colors.white)),
                      ),

                      // Year Level
                      ListTile(
                        leading: const Icon(Icons.stairs, color: Colors.red),
                        title: const Text('Year Level', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('3rd Year', style: TextStyle(color: Colors.white)),
                      ),

                      // Section
                      ListTile(
                        leading: const Icon(Icons.groups, color: Colors.red),
                        title: const Text('Section', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('3IT-A', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // academic info section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                color: Colors.grey[900],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          'Academic Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ),
                      const Divider(color: Colors.red),

                      // Favorite Subject
                      ListTile(
                        leading: const Icon(Icons.book, color: Colors.red),
                        title: const Text('Favorite Subject', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('Web Design', style: TextStyle(color: Colors.white)),
                      ),

                      // Programming Language
                      ListTile(
                        leading: const Icon(Icons.code, color: Colors.red),
                        title: const Text('Programming Language', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('HTML and Java', style: TextStyle(color: Colors.white)),
                      ),

                      // Technical Skill
                      ListTile(
                        leading: const Icon(Icons.build, color: Colors.red),
                        title: const Text('Technical Skill', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text('Photo and Video Editing', style: TextStyle(color: Colors.white)),
                      ),

                      // Career Goal
                      ListTile(
                        leading: const Icon(Icons.flag, color: Colors.red),
                        title: const Text('Career Goal', style: TextStyle(color: Colors.grey)),
                        subtitle: const Text(
                          'To become a successful businessman and land a tech related job',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // buttons at the bottom for interaction
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    onPressed: () {
                      // shows a small popup when button is tapped
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: Colors.grey[900],
                          title: const Text('Contact', style: TextStyle(color: Colors.white)),
                          content: const Text(
                            'You can reach me via email or GitHub!',
                            style: TextStyle(color: Colors.white70),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.email),
                    label: const Text('Contact Me'),
                  ),
                  const SizedBox(width: 12),
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: Colors.grey[900],
                          title: const Text('About', style: TextStyle(color: Colors.white)),
                          content: const Text(
                            'This app was built using Flutter for ITP107 Midterm Lab 2.',
                            style: TextStyle(color: Colors.white70),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.info_outline),
                    label: const Text('About'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}