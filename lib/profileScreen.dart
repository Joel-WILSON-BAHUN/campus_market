import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8F8),
      appBar: AppBar(
        title: const Text('MON PROFIL'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header profil
            _buildProfileHeader(),
            
            // Options
            _buildProfileOptions(),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context, 4),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Color(0xFFFDB912),
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'Emmanuel APEDO',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'emmaapedo@email.com',
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFFDB912),
              side: const BorderSide(color: Color(0xFFFDB912)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Modifier le profil'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOptions() {
    final options = [
      {'icon': Icons.history, 'label': 'Historique des commandes'},
      {'icon': Icons.favorite_border, 'label': 'Mes favoris'},
      {'icon': Icons.location_on_outlined, 'label': 'Adresses'},
      {'icon': Icons.payment_outlined, 'label': 'Moyens de paiement'},
      {'icon': Icons.settings_outlined, 'label': 'Paramètres'},
      {'icon': Icons.help_outline, 'label': 'Aide'},
      {'icon': Icons.logout, 'label': 'Déconnexion'},
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: List.generate(options.length, (index) {
          return Column(
            children: [
              ListTile(
                leading: Icon(options[index]['icon'] as IconData),
                title: Text(options[index]['label'] as String),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              if (index < options.length - 1)
                const Divider(height: 1, indent: 16),
            ],
          );
        }),
      ),
    );
  }

  BottomNavigationBar _buildBottomNavigationBar(BuildContext context, int currentIndex) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        switch (index) {
          case 0: Navigator.pushNamed(context, '/home'); break;
          case 1: Navigator.pushNamed(context, '/shop'); break;
          case 2: Navigator.pushNamed(context, '/cart'); break;
          case 3: Navigator.pushNamed(context, '/wishlist'); break;
          case 4: break; // Déjà sur le profil
        }
      },
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Accueil'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Boutique'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Panier'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Favoris'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outlined), label: 'Profil'),
      ],
    );
  }
}