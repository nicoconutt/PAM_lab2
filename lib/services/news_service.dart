import 'dart:convert';
import '../model/news_article.dart';

class NewsService {

  Future<Map<String, dynamic>> loadNewsData() async {
    try {
      // Simulăm un delay ca și cum am încărca de la API
      await Future.delayed(Duration(seconds: 2));

      // Date hardcodate direct în cod (fără JSON file)
      final Map<String, dynamic> jsonData = {
        "userName": "Tyler",
        "sections": [
          {
            "tag": "trending",
            "title": "Trending news",
            "rightButtonTitle": "See all"
          },
          {
            "tag": "recommendation",
            "title": "Recommendation",
            "rightButtonTitle": ""
          }
        ],
        "articles": [
          {
            "title": "Global Summit on Climate Change: Historic Agreement Reached",
            "source": "BBC News",
            "date": "Jun 9, 2023",
            "imageUrl": "assets/images/img1.jpg",
            "logoUrl": "assets/images/BBC.png",
            "category": "Environment",
            "isVerified": true,
            "isLocalImage": true
          },
          {
            "title": "Tech Giants Unveil AI-powered Solutions",
            "source": "The NY Times",
            "date": "Jun 10, 2023",
            "imageUrl": "assets/images/img.jpg",
            "logoUrl": "assets/images/Elog.png",
            "category": "Technology",
            "isVerified": false,
            "isLocalImage": true
          },
          {
            "title": "Space Exploration: New Mars Mission Announced",
            "source": "Space Daily",
            "date": "Jun 8, 2023",
            "imageUrl": "assets/images/img.jpg",
            "logoUrl": "assets/images/Elog.png",
            "category": "Technology",
            "isVerified": true,
            "isLocalImage": true
          },
          {
            "title": "Tech Startup Secures \$50 Million Funding for Expansion",
            "source": "Forbes",
            "date": "Jun 11, 2023",
            "imageUrl": "assets/images/img2.jpg",
            "logoUrl": "assets/images/Forbes.png",
            "category": "Business",
            "isVerified": true,
            "isLocalImage": true
          }
        ]
      };

      return jsonData;
    } catch (e) {
      print('Error loading news data: $e');
      rethrow;
    }
  }

  List<NewsArticle> parseArticles(List<dynamic> articlesJson) {
    return articlesJson
        .map((articleJson) => NewsArticle.fromJson(articleJson))
        .toList();
  }

  Map<String, dynamic> parseSection(Map<String, dynamic> sectionJson) {
    return {
      'tag': sectionJson['tag'] ?? '',
      'title': sectionJson['title'] ?? '',
      'rightButtonTitle': sectionJson['rightButtonTitle'] ?? '',
    };
  }
}