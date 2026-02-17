import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/image_feed_provider.dart';
import '../widgets/fixed_feed_card.dart';
import '../widgets/dynamic_feed_card.dart';
import 'upload_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isFixed = true;

  @override
  Widget build(BuildContext context) {
    final images = context.watch<ImageFeedProvider>().images;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Image Feed"),
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_vert),
            onPressed: () => setState(() => isFixed = !isFixed),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UploadScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (_, index) {
          final image = images[index];
          return isFixed
              ? FixedFeedCard(image: image)
              : DynamicFeedCard(image: image);
        },
      ),
    );
  }
}
