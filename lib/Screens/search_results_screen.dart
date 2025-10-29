// lib/Screens/search_results_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mytravaly_flutter_task/Models/hotel_model.dart';
import 'package:mytravaly_flutter_task/Services/api_service.dart';
import 'package:mytravaly_flutter_task/consts/appcolors.dart';

class SearchResultsScreen extends StatefulWidget {
  final String searchQuery;

  const SearchResultsScreen({super.key, required this.searchQuery});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final ApiService _apiService = ApiService();
  final List<Hotel> _hotels = [];
  int _page = 1;
  bool _isLoading = false;
  bool _hasMore = true;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_scrollListener);
    _fetchResults();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchResults() async {
    if (_isLoading || !_hasMore) return;

    setState(() => _isLoading = true);

    try {
      final results = await _apiService.searchHotels(
        query: widget.searchQuery,
        page: _page,
      );

      setState(() {
        _hotels.addAll(results);
        _isLoading = false;
        _hasMore = results.isNotEmpty;
        if (results.isNotEmpty) _page++;
      });
    } catch (error) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching results: $error")),
      );
    }
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _fetchResults();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text(
          "Search Results",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: _hotels.isEmpty && !_isLoading
          ? Center(
              child: Text(
                "No results found for \"${widget.searchQuery}\"",
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
            )
          : ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(size.width * 0.04),
              itemCount: _hotels.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _hotels.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primaryColor),
                    ),
                  );
                }

                final hotel = _hotels[index];
                return Card(
                  elevation: 3,
                  margin: EdgeInsets.symmetric(vertical: size.height * 0.01),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading:
                        const Icon(Icons.hotel, color: AppColors.primaryColor),
                    title: Text(
                      hotel.name,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "${hotel.city}, ${hotel.state}, ${hotel.country}",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
