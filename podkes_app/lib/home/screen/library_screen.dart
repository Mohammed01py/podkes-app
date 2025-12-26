import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  LibraryScreenState createState() => LibraryScreenState();
}

class LibraryScreenState extends State<LibraryScreen> {
  bool isLoading = true;
  
  final List<Map<String, dynamic>> recentPodcasts = [
    {
      'title': 'Podcast Medoan',
      'subtitle': 'Today',
      'image': 'assets/images/recent_1.png',
    },
    {
      'title': 'Podcast Antono',
      'subtitle': 'Yesterday',
      'image': 'assets/images/recent_2.png',
    },
    {
      'title': 'Podcast Medoan',
      'subtitle': 'Yesterday',
      'image': 'assets/images/recent_1.png',
    },
  ];

  final List<Map<String, dynamic>> playlists = [
    {
      'title': 'Kumpulan kocakers',
      'count': '4 Channel',
      'duration': '25 Playlist',
      'image': 'assets/images/playlist_1.jpg',
    },
    {
      'title': 'Membagongkan',
      'count': '3 Channel',
      'duration': '18 Playlist',
      'image': 'assets/images/playlist_2.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Library',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Played recently
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Played recently',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ),
            isLoading
                ? _buildShimmerList(3)
                : Column(
                    children: recentPodcasts.map((podcast) {
                      return _buildPodcastTile(podcast);
                    }).toList(),
                  ),
            
            // Your playlist
            Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your playlist',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade600),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ],
              ),
            ),
            
            // Create Playlist Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () {
                  _showCreatePlaylistDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Create Playlist',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Playlists
            isLoading
                ? _buildShimmerList(2)
                : Column(
                    children: playlists.map((playlist) {
                      return _buildPlaylistTile(playlist);
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerList(int count) {
    return Column(
      children: List.generate(count, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Shimmer.fromColors(
            baseColor: Color(0xFF2A2A3E),
            highlightColor: Color(0xFF3A3A4E),
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPodcastTile(Map<String, dynamic> podcast) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(podcast['image']),
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(
        podcast['title'],
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        podcast['subtitle'],
        style: TextStyle(color: Colors.grey, fontSize: 12),
      ),
      trailing: Icon(Icons.more_vert, color: Colors.grey),
    );
  }

  Widget _buildPlaylistTile(Map<String, dynamic> playlist) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue.shade600,
          image: DecorationImage(
            image: AssetImage(playlist['image']),
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(
        playlist['title'],
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        '${playlist['count']} • ${playlist['duration']}',
        style: TextStyle(color: Colors.grey, fontSize: 12),
      ),
      trailing: Icon(Icons.chevron_right, color: Colors.grey),
    );
  }

  void _showCreatePlaylistDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Color(0xFF2A2A3E),
          title: Text(
            'Create New Playlist',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Playlist name',
              hintStyle: TextStyle(color: Colors.grey),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.purple),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.purple),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Playlist created!'),
                    backgroundColor: Colors.purple,
                  ),
                );
              },
              child: Text('Create', style: TextStyle(color: Colors.purple)),
            ),
          ],
        );
      },
    );
  }
}