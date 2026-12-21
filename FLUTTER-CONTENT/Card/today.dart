import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: ApiStateDemo()),
  );
}

class ApiStateDemo extends StatefulWidget {
  const ApiStateDemo({super.key});

  @override
  State<ApiStateDemo> createState() => _ApiStateDemoState();
}

class _ApiStateDemoState extends State<ApiStateDemo> {
  // Keep the request in state so FutureBuilder can show its current result.
  late Future<Post> _post;

  // This is local UI state; it is not saved to the server.
  bool _isPostSaved = false;

  @override
  void initState() {
    super.initState();
    // Load the first post once when this screen is created.
    _post = fetchPost();
  }

  void _reloadPost() {
    setState(() {
      // Replacing the Future starts a fresh request and rebuilds FutureBuilder.
      _post = fetchPost();
    });
  }

  void _toggleSaved() {
    setState(() {
      // setState tells Flutter to redraw with the updated bookmark state.
      _isPostSaved = !_isPostSaved;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter API & State'),
        actions: [
          IconButton(
            onPressed: _reloadPost,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reload post',
          ),
        ],
      ),
      // FutureBuilder displays loading, error, or success UI for this request.
      body: FutureBuilder<Post>(
        future: _post,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Could not load post: ${snapshot.error}'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _reloadPost,
                    child: const Text('Try again'),
                  ),
                ],
              ),
            );
          }

          final post = snapshot.data!;
          return Center(
            child: Card(
              margin: const EdgeInsets.all(24),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Text(post.body),
                    const SizedBox(height: 12),
                    Text('Post #${post.id}'),
                    const SizedBox(height: 16),
                    // The icon and label reflect the current local state.
                    OutlinedButton.icon(
                      onPressed: _toggleSaved,
                      icon: Icon(
                        _isPostSaved ? Icons.bookmark : Icons.bookmark_border,
                      ),
                      label: Text(_isPostSaved ? 'Saved' : 'Save post'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class Post {
  const Post({required this.id, required this.title, required this.body});

  final int id;
  final String title;
  final String body;

  // Convert the API's JSON fields into a typed Post object.
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}

// Fetch one post; thrown errors are handled by FutureBuilder's error state.
Future<Post> fetchPost() async {
  final response = await http.get(
    Uri.https('jsonplaceholder.typicode.com', '/posts/1'),
  );

  if (response.statusCode != 200) {
    throw Exception('Request failed with status ${response.statusCode}');
  }

  final json = jsonDecode(response.body) as Map<String, dynamic>;
  return Post.fromJson(json);
}
