
import 'package:flutter/material.dart';

void main() {
  runApp(const GuntakalMedia());
}

class GuntakalMedia extends StatelessWidget {
  const GuntakalMedia({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Guntakal Media',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;
  bool telugu = true;

  final List<String> posts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GUNTAKAL MEDIA',
          style: TextStyle(
            color: Color(0xFFD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => telugu = !telugu);
            },
            child: Text(telugu ? 'EN' : 'తెలుగు'),
          ),
        ],
      ),
      body: selected == 0
          ? home()
          : selected == 1
              ? studio()
              : profile(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF171717),
        selectedIndex: selected,
        onDestinationSelected: (i) {
          setState(() => selected = i);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home),
            label: telugu ? 'హోమ్' : 'Home',
          ),
          NavigationDestination(
            icon: const Icon(Icons.palette),
            label: telugu ? 'స్టూడియో' : 'Studio',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person),
            label: telugu ? 'ప్రొఫైల్' : 'Profile',
          ),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFD4AF37)),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF382900),
                Color(0xFF15110A),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GUNTAKAL COMMUNITY',
                style: TextStyle(color: Color(0xFFD4AF37)),
              ),
              const SizedBox(height: 15),
              Text(
                telugu
                    ? 'మన గుంతకల్. మన మీడియా.'
                    : 'Our Guntakal. Our Media.',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: createPost,
                child: Text(telugu ? 'కొత్త పోస్ట్' : 'Create Post'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        Text(
          telugu ? 'కమ్యూనిటీ ఫీడ్' : 'Community Feed',
          style: const TextStyle(
            fontSize: 21,
            color: Color(0xFFD4AF37),
          ),
        ),
        const SizedBox(height: 12),
        if (posts.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.forum),
              title: Text('Welcome to Guntakal Media'),
              subtitle: Text('Your community starts here!'),
            ),
          ),
        ...posts.map(
          (post) => Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(post),
            ),
          ),
        ),
      ],
    );
  }

  Widget studio() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'CREATIVE STUDIO',
          style: TextStyle(
            fontSize: 23,
            color: Color(0xFFD4AF37),
          ),
        ),
        studioItem(Icons.photo, 'Photo Editor'),
        studioItem(Icons.hd, 'HD Photo Enhancer'),
        studioItem(Icons.palette, 'Poster Designer'),
        studioItem(Icons.auto_awesome, 'AI Image Generator'),
      ],
    );
  }

  Widget studioItem(IconData icon, String name) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFD4AF37)),
        title: Text(name),
        subtitle: const Text('Coming soon'),
      ),
    );
  }

  Widget profile() {
    return const Center(
      child: Text(
        'GUNTAKAL MEDIA PROFILE',
        style: TextStyle(color: Color(0xFFD4AF37)),
      ),
    );
  }

  void createPost() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create Post'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Write your post...',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() => posts.add(controller.text.trim()));
              }
              Navigator.pop(context);
            },
            child: const Text('Publish'),
          ),
        ],
      ),
    );
  }
}
