import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Use environment variable or fallback to localhost
  static const String baseUrl = String.fromEnvironment('API_URL', defaultValue: 'http://localhost:3000/api');
  
  static const Duration _timeout = Duration(seconds: 30);
  
  Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };
  
  void setToken(String token) {
    _headers['Authorization'] = 'Bearer $token';
  }
  
  void clearToken() {
    _headers.remove('Authorization');
  }
  
  // Auth
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  Future<Map<String, dynamic>> register(String email, String password, String name) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password, 'name': name}),
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  // Catalog
  Future<Map<String, dynamic>> getTrending() async {
    final response = await http.get(
      Uri.parse('$baseUrl/catalog/trending'),
      headers: _headers,
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  Future<Map<String, dynamic>> getPopularMovies({int page = 1}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/catalog/movies/popular?page=$page'),
      headers: _headers,
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  Future<Map<String, dynamic>> getPopularTVShows({int page = 1}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/catalog/tv/popular?page=$page'),
      headers: _headers,
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  Future<Map<String, dynamic>> search(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl/catalog/search?q=$query'),
      headers: _headers,
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  // Streams
  Future<Map<String, dynamic>> getStreams() async {
    final response = await http.get(
      Uri.parse('$baseUrl/streams'),
      headers: _headers,
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  // Categories
  Future<List<dynamic>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories'),
      headers: _headers,
    ).timeout(_timeout);
    return _handleResponse(response);
  }
  
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception('API Error: ${response.statusCode} - ${response.body}');
    }
  }
}
