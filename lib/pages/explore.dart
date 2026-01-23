import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suzune/Provider/theme_provider.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  static const platform = MethodChannel("com.example.suzune/python");

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  var data;

  @override
  void initState() {
    super.initState();
    loadData();
    // fetchFromPython();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString("exprole");

    if (cached != null) {
      setState(() {
        data = jsonDecode(cached);
      });
    } else {
      await fetchFromPython();
    }
  }

  Future<void> fetchFromPython() async {
    final prefs = await SharedPreferences.getInstance();

    final result = await Explore.platform.invokeMethod("exprole");

    // Save RAW JSON STRING
    await prefs.setString("exprole", result);

    setState(() {
      data = jsonDecode(result);
    });
    print(data[0]);
  }

  Widget _quickPicksSection(String title, List items) {
    const int itemsPerColumn = 4;

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            height: itemsPerColumn * 64.0, // row height * rows
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 14),
              itemCount: (items.length / itemsPerColumn).ceil(),
              itemBuilder: (context, columnIndex) {
                final start = columnIndex * itemsPerColumn;
                final end = (start + itemsPerColumn).clamp(0, items.length);
                final columnItems = items.sublist(start, end);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: columnItems
                      .map((item) => _quickPickRow(item))
                      .toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickPickRow(dynamic item) {
    final thumb = item["thumbnails"]?.isNotEmpty == true
        ? item["thumbnails"].last["url"]
        : null;

    final title = item["title"] ?? "";
    final artist = item["artists"]?.isNotEmpty == true
        ? item["artists"][0]["name"]
        : "";

    return SizedBox(
      width: 360,
      height: 64,
      child: Row(
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: thumb != null
                ? Image.network(thumb, width: 48, height: 48, fit: BoxFit.cover)
                : Container(width: 48, height: 48, color: Colors.grey.shade800),
          ),

          const SizedBox(width: 12),

          // Text
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _horizontalSection(String title, List items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 12),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];

              final thumb = item["thumbnails"]?.isNotEmpty == true
                  ? item["thumbnails"].last["url"]
                  : null;

              final name = item["title"] ?? "Unknown";
              final artist = item["artists"]?.isNotEmpty == true
                  ? item["artists"][0]["name"]
                  : "";

              return Container(
                width: 140,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: thumb != null
                            ? Image.network(thumb, fit: BoxFit.cover)
                            : Container(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      artist,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    if (data == null) return const Center(child: CircularProgressIndicator());
    return Scaffold(
      body: Center(
        child: ListView.builder(
          itemCount: data.length,
          padding: const EdgeInsets.only(bottom: 20),
          itemBuilder: (context, index) {
            final section = data[index];

            final title = section["title"] ?? "";
            final items = section["contents"] ?? [];

            if (items.isEmpty) return const SizedBox();
            if (title == "Quick picks") return _quickPicksSection(title, items);
            return _horizontalSection(title, items);
          },
        ),
      ),
    );
  }
}
