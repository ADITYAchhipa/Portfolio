ç import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../app/app_state.dart';
import '../core/constants/api_constants.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String? profileImageUrl;
  final String role; // 'seeker' or 'owner'

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImageUrl,
    required this.role,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImageUrl,
    String? role,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      role: role ?? this.role,
    );
  }
}

class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;

  AuthState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    User? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  bool get isAuthenticated => user != null;
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState());

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Make API call to backend
      final url = Uri.parse('${ApiConstants.authBaseUrl}/login');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      
      if (data['success'] == true && data['user'] != null) {
        // Create user from backend response
        final user = User(
          id: data['user']['email'], // Use email as ID if no ID returned
          name: data['user']['name'] ?? 'User',
          email: data['user']['email'],
          role: 'seeker',
          profileImageUrl: null,
        );
        
        state = state.copyWith(user: user, isLoading: false);
      } else {
        // Login failed
        throw Exception(data['message'] ?? 'Login failed');
      }
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
      rethrow;
    }
  }

  Future<void> signUp(String name, String email, String password, String role) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        role: role,
      );
      
      state = state.copyWith(user: user, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      state = AuthState();
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> updateProfile(User updatedUser) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      state = state.copyWith(user: updatedUser, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  void switchRole(UserRole newRole) {
    if (state.user != null) {
      final updatedUser = state.user!.copyWith(role: newRole.name);
      state = state.copyWith(user: updatedUser);
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
È *cascade08ÈÍ*cascade08ÍÎ *cascade08ÎÏ*cascade08Ïˆ *cascade08ˆÅ*cascade08Åà *cascade08àã*cascade08ãå *cascade08åô*cascade08ôö *cascade08ö£*cascade08£§ *cascade08§®*cascade08®© *cascade08©Ø*cascade08Ø± *cascade08±∑*cascade08∑∏ *cascade08∏ª*cascade08ªº *cascade08ºÕ*cascade08ÕŒ *cascade08Œ—*cascade08—“ *cascade08“‘*cascade08‘◊ *cascade08◊ﬂ*cascade08ﬂ· *cascade08·Ù*cascade08Ùˆ *cascade08ˆ≠*cascade08≠≤ *cascade08≤¥*cascade08¥∑ *cascade08∑œ*cascade08œ– *cascade08–‘*cascade08‘’ *cascade08’Ò*cascade08ÒÛ *cascade08Û£*cascade08£§ *cascade08§¨*cascade08¨Æ *cascade08ÆØ*cascade08Ø∂ *cascade08∂›*cascade08›‰ *cascade08‰Ì*cascade08ÌÓ *cascade08Ó˜*cascade08˜¯ *cascade08¯â*cascade08âä *cascade08äê*cascade08êî *cascade08îñ*cascade08ñó *cascade08ó∞*cascade08∞≤ *cascade08≤ø*cascade08ø¿ *cascade08¿Œ*cascade08Œœ *cascade08œ—*cascade08—Ú *cascade08ÚÙ*cascade08Ù¯ *cascade08¯˝*cascade08˝˛ *cascade08˛Ç*cascade08ÇÉ *cascade08Éç*cascade08çé *cascade08é≥*cascade08≥¥ *cascade08¥µ*cascade08µΩ *cascade08Ωæ*cascade08æƒ *cascade08ƒ…*cascade08…  *cascade08 “*cascade08“” *cascade08”ÿ*cascade08ÿŸ *cascade08Ÿﬂ*cascade08ﬂ‡ *cascade08‡·*cascade08·‰ *cascade08‰Ê*cascade08Êı *cascade08ıÉ*cascade08Éà *cascade08àä*cascade08äå *cascade08åé*cascade08éÆ *cascade08Æ∞*cascade08∞¡ *cascade08¡¬*cascade08¬√ *cascade08√ƒ*cascade08ƒ« *cascade08«…*cascade08…ÿ *cascade08ÿ⁄*cascade08⁄€ *cascade08€›*cascade08›ù *cascade08ùà*cascade08àŸ *cascade08ŸË*cascade08Ëç  *cascade08"(724cbb97494cd6708ff0ee991c38b88f250d758b2hfile:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/rentally/lib/services/auth_service.dart:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly