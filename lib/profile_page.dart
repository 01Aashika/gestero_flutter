import 'package:flutter/material.dart';
import 'edit_profile_page.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8EFFE),
      appBar: AppBar(
        title: const Text("My Profile",
            style: TextStyle(color: Colors.deepPurple)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.deepPurple),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// Profile Image + Name
            CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage("assets/profile.jpg"), // change later
            ),

            const SizedBox(height: 10),

            const Text(
              "User Name",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 5),
            const Text(
              "@username123",
              style: TextStyle(color: Colors.deepPurple),
            ),

            const SizedBox(height: 15),

            /// EDIT PROFILE BUTTON
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfilePage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Edit Profile",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            /// MENU ITEMS
            buildMenuItem(Icons.favorite_border, "Favourites"),
            buildMenuItem(Icons.language, "Language"),
            buildMenuItem(Icons.location_on_outlined, "Location"),
            buildMenuItem(Icons.subscriptions_outlined, "Subscription"),
            buildMenuItem(Icons.download_outlined, "Downloads"),
            buildMenuItem(Icons.delete_outline, "Clear Cache"),
            buildMenuItem(Icons.history, "Clear History"),

            const SizedBox(height: 15),

            /// LOGOUT
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Log out",
                  style: TextStyle(color: Colors.red, fontSize: 16)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  /// MENU ITEM WIDGET
  Widget buildMenuItem(IconData icon, String title) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.deepPurple),
          title: Text(title,
              style: const TextStyle(
                  fontSize: 16, color: Colors.deepPurple)),
          trailing: const Icon(Icons.arrow_forward_ios,
              size: 18, color: Colors.deepPurple),
          onTap: () {},
        ),
        Divider(color: Colors.purple.shade100),
      ],
    );
  }
}
