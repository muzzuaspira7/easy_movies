import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_movies/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import '../../../data/service/movie_service.dart';
import '../../../shared/widgets/app_text.dart';
import '../../movie_detail/view/movie_detail_screen.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  final OmdbService omdb = OmdbService();

  final List<String> imdbIds = [
    'tt3896198',
    'tt0111161',
    'tt1375666',
    'tt0133093',
    'tt0468569',
    'tt0816692',
    'tt0109830',
    'tt0120737',
    'tt0137523',
    'tt0080684',
    'tt0099685',
    'tt0120815',
  ];

  late Future<List<Map<String, dynamic>>> moviesFuture;

  @override
  void initState() {
    super.initState();
    moviesFuture = fetchMovies();
  }

  Future<List<Map<String, dynamic>>> fetchMovies() async {
    List<Map<String, dynamic>> movies = [];
    for (var id in imdbIds) {
      final movie = await omdb.fetchMovieById(id);
      if (movie.isNotEmpty) movies.add(movie);
    }
    return movies;
  }

  final List<String> carouselImages = [
    "https://m.media-amazon.com/images/I/81p+xe8cbnL._AC_SL1500_.jpg",
    "https://m.media-amazon.com/images/I/71niXI3lxlL._AC_SL1500_.jpg",
    "https://m.media-amazon.com/images/I/91KkWf50SoL._AC_SL1500_.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppText("Easy Movies", fontWeight: FontWeight.bold),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: moviesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No movies found."));
            }

            final movies = snapshot.data!;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Carousel
                  CarouselSlider.builder(
                    itemCount: carouselImages.length,
                    itemBuilder: (context, index, realIndex) {
                      final carouselImage = carouselImages[index];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10.r),
                        child: Image.network(
                          // carouselImage[index] != 'N/A'
                          // ?
                          carouselImage,
                          // : 'https://via.placeholder.com/300x150',
                          width: double.infinity,
                          height: 150.h,
                          fit: BoxFit.cover,
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: 150.h,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 0.8,
                      autoPlayInterval: const Duration(seconds: 3),
                      scrollDirection: Axis.horizontal,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  AppText(
                    "Favorite Movies",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    height: 220.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        final movie = movies[index];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MovieDetailsScreen(movie: movie),
                            ),
                          ),
                          child: Container(
                            width: 140.w,
                            margin: EdgeInsets.all(8.w),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: Image.network(
                                    movie['Poster'] != 'N/A'
                                        ? movie['Poster']
                                        : 'https://via.placeholder.com/140x200',
                                    width: 140.w,
                                    height: 160.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                AppText(
                                  movie['Title'],
                                  fontSize: 14.sp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  AppText(
                    "Watchlist Movies",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    height: 220.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: movies.length - 5,
                      itemBuilder: (context, index) {
                        final movie = movies[index + 5];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MovieDetailsScreen(movie: movie),
                            ),
                          ),
                          child: Container(
                            width: 140.w,
                            margin: EdgeInsets.all(8.w),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: Image.network(
                                    movie['Poster'] != 'N/A'
                                        ? movie['Poster']
                                        : 'https://via.placeholder.com/140x200',
                                    width: 140.w,
                                    height: 160.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                AppText(
                                  movie['Title'],
                                  fontSize: 14.sp,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
