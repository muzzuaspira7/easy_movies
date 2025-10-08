import 'package:easy_movies/core/utils/screen_utils.dart';
import 'package:easy_movies/shared/widgets/app_text.dart';
import 'package:easy_movies/shared/widgets/gradient_button.dart';
import 'package:flutter/material.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> movie;

  const MovieDetailsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final actors =
        (movie['Actors'] ??
                'data:image/jpeg;base64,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')
            .split(', ');

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.black,
        title: AppText(movie['Title'] ?? ''),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              movie['Poster'] != 'N/A'
                  ? movie['Poster']
                  : 'https://via.placeholder.com/200',
              width: double.infinity,
              height: 350.h,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                movie['Title'] ?? '',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 4),
                  AppText("${movie['imdbRating']} / 10", fontSize: 15),
                  const SizedBox(width: 16),
                  AppText("Year: ${movie['Year']}", fontSize: 15),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText("Runtime: ${movie['Runtime']}", fontSize: 15),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText("Genre: ${movie['Genre']}", fontSize: 15),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(movie['Plot'] ?? '', fontSize: 15),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: const AppText("Actors:", fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 100.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: actors.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 100.w,
                    margin: const EdgeInsets.all(4),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(
                            'https://cdn.pixabay.com/photo/2023/02/18/11/00/icon-7797704_640.png',
                          ),
                        ),
                        const SizedBox(height: 4),
                        AppText(
                          actors[index],
                          fontSize: 12,
                          maxLines: 1,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: GradientButton(
                      onTap: () {},

                      title: "Add to Favorites",
                    ),
                  ),
                  const SizedBox(width: 15),

                  Expanded(
                    child: GradientButton(
                      onTap: () {},
                      title: "Add to Watchlist",
                    ),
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
