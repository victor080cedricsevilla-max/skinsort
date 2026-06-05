import 'package:flutter/material.dart';
import 'package:bootstrap_icons/bootstrap_icons.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Feed',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(BootstrapIcons.search, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(BootstrapIcons.bell, size: 20),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100, // active
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Center(
                          child: Text(
                            'For You',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Following',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Feed Post
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                children: [
                  _buildPost(
                    name: 'Shona K',
                    time: '10 hours ago',
                    avatarUrl: 'https://i.pravatar.cc/150?img=47',
                    text: 'PM: finally finished weeding & mowing the back yard & have built my daughter\'s trampoline. Took all afternoon (and the help of my brother) but it\'s done!\n\nGot a new antique desk! it\'s so pretty!',
                    feeling: 'Good today.',
                  ),
                  const SizedBox(height: 100), // Padding for bottom nav
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPost({
    required String name,
    required String time,
    required String avatarUrl,
    required String text,
    required String feeling,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // User Info Row
        Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(avatarUrl),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(BootstrapIcons.patch_check_fill, color: Colors.blue, size: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(time, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Diary Entry', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Post Text
        Text(
          text,
          style: const TextStyle(fontSize: 15, height: 1.5),
        ),
        const SizedBox(height: 16),
        
        // Feeling Tag
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFE2F5D6), // Light green
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF7CB342)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(BootstrapIcons.emoji_smile, size: 16, color: Colors.black87),
              const SizedBox(width: 8),
              Text(feeling, style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Routine Card (AM/PM)
        Card(
          color: const Color(0xFFFDFDFD), // Very slight off-white to distinguish
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildProductImage('https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=100'),
                    const Spacer(),
                    const Text('AM', style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildProductImage('https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=100'),
                    const SizedBox(width: 8),
                    _buildProductImage('https://images.unsplash.com/photo-1611078716942-05f32a7620bc?w=100'),
                    const SizedBox(width: 8),
                    _buildProductImage('https://images.unsplash.com/photo-1611077544719-7d88b4d081f2?w=100'),
                    const SizedBox(width: 8),
                    _buildProductImage('https://images.unsplash.com/photo-1629198688000-71f23e745b6e?w=100'),
                    const SizedBox(width: 8),
                    _buildProductImage('https://images.unsplash.com/photo-1611077544719-7d88b4d081f2?w=100'),
                    const Spacer(),
                    const Text('PM', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        
        // Post Images
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=400',
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: _imageErrorBuilder,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  'https://images.unsplash.com/photo-1582282577239-16474fb24503?w=400', // Alternative desk image
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: _imageErrorBuilder,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProductImage(String url) {
    return Container(
      width: 40,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(url, fit: BoxFit.cover, errorBuilder: _imageErrorBuilder),
      ),
    );
  }

  Widget _imageErrorBuilder(
      BuildContext context, Object error, StackTrace? stackTrace) {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(Icons.broken_image_outlined, color: Colors.grey.shade400),
    );
  }
}
