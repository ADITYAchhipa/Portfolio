ó2import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../core/constants/api_constants.dart';

enum UserRole { seeker, owner }

enum AuthStatus { 
  initial, 
  unauthenticated, 
  authenticated, 
  loading 
}

class User {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final UserRole role;
  final String? profileImageUrl;
  final bool isKycVerified;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    required this.role,
    this.profileImageUrl,
    this.isKycVerified = false,
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    UserRole? role,
    String? profileImageUrl,
    bool? isKycVerified,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isKycVerified: isKycVerified ?? this.isKycVerified,
    );
  }
}

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? error;

  const AuthState({
    required this.status,
    this.user,
    this.error,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

// Auth State Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState(status: AuthStatus.initial));

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // Call backend API
      final url = Uri.parse('${ApiConstants.authBaseUrl}/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);
      
      if (data['success'] == true && data['user'] != null) {
        // Create user from backend response
        final user = User(
          id: data['user']['email'],
          email: data['user']['email'],
          name: data['user']['name'] ?? 'User',
          phone: null,
          role: UserRole.seeker, // Default role, can be determined from backend
        );
        
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          error: null,
        );
      } else {
        throw Exception(data['message'] ?? 'Invalid email or password');
      }
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: 'Login failed: ${e.toString()}',
      );
    }
  }

  Future<void> signUp(String name, String email, String password, UserRole role, {String? phone}) async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // Call backend API
      final url = Uri.parse('${ApiConstants.authBaseUrl}/register');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'phone': phone ?? '0000000000', // Use provided phone or default
        }),
      );

      final data = jsonDecode(response.body);
      
      if (data['success'] == true && data['user'] != null) {
        // Create user from backend response
        final user = User(
          id: data['user']['email'],
          email: data['user']['email'],
          name: data['user']['name'] ?? name,
          phone: phone,
          role: role,
        );
        
        state = state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          error: null,
        );
      } else {
        // Preserve the exact error message from backend
        final errorMsg = data['message'] ?? 'Registration failed';
        throw Exception(errorMsg);
      }
    } catch (e) {
      // Extract the actual error message without "Exception:" prefix
      String errorMessage = e.toString();
      if (errorMessage.startsWith('Exception: ')) {
        errorMessage = errorMessage.substring(11);
      }
      
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        error: errorMessage,
      );
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // Call backend API
      final url = Uri.parse('${ApiConstants.authBaseUrl}/logout');
      await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
      );
      
      state = const AuthState(status: AuthStatus.unauthenticated);
    } catch (e) {
      state = state.copyWith(
        error: 'Logout failed: ${e.toString()}',
      );
    }
  }

  Future<void> updateProfile(User updatedUser) async {
    if (state.user == null) return;
    
    state = state.copyWith(status: AuthStatus.loading);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: updatedUser,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        error: 'Profile update failed: ${e.toString()}',
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void switchRole(UserRole newRole) {
    if (state.user != null) {
      final updatedUser = state.user!.copyWith(role: newRole);
      state = state.copyWith(user: updatedUser);
    }
  }
}

// Providers
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

final roleProvider = StateProvider<UserRole>((ref) => UserRole.seeker);
final countryProvider = StateProvider<String?>((ref) => null);
final onboardingCompleteProvider = StateProvider<bool>((ref) => false);

class AppNotifiers {
  static final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);
  // Holds the current app locale. When null, system locale is used.
  static final localeProvider = StateProvider<Locale?>((ref) => null);
}
Ì *cascade08ÌÎ*cascade08ÎÏ *cascade08ÏÒ*cascade08ÒÓ *cascade08ÓÕ*cascade08ÕÖ *cascade08ÖØ*cascade08Øã *cascade08ãä*cascade08äå *cascade08åè*cascade08èì *cascade08ìô*cascade08ôõ *cascade08õ÷*cascade08÷ù *cascade08ù€*cascade08€† *cascade08†*cascade08‘ *cascade08‘—*cascade08—˜ *cascade08˜š*cascade08š› *cascade08›œ*cascade08œ¥ *cascade08¥¦*cascade08¦§ *cascade08§¨*cascade08¨­ *cascade08­°*cascade08°´ *cascade08´º*cascade08º» *cascade08»¿*cascade08¿À *cascade08ÀÃ*cascade08ÃÄ *cascade08ÄÆ*cascade08ÆÍ *cascade08ÍÎ*cascade08ÎÑ *cascade08ÑÓ*cascade08ÓÜ *cascade08Üİ*cascade08İß *cascade08ßà*cascade08àâ *cascade08âê*cascade08êì *cascade08ìí*cascade08íî *cascade08îó*cascade08óô *cascade08ôõ*cascade08õö *cascade08öù*cascade08ùú *cascade08úı*cascade08ış *cascade08ş€*cascade08€ *cascade08„*cascade08„… *cascade08…‡*cascade08‡ˆ *cascade08ˆŠ*cascade08Š“ *cascade08“˜*cascade08˜™ *cascade08™›*cascade08› *cascade08¢*cascade08¢¤ *cascade08¤¥*cascade08¥¶ *cascade08¶·*cascade08·» *cascade08»¾*cascade08¾Ë *cascade08ËÍ*cascade08ÍÏ *cascade08ÏÑ*cascade08ÑÒ *cascade08ÒÓ*cascade08ÓÔ *cascade08ÔÕ*cascade08Õ× *cascade08×Û*cascade08ÛÜ *cascade08ÜŞ*cascade08Şè *cascade08èê*cascade08êõ *cascade08õö*cascade08öş *cascade08ş€*cascade08€‚ *cascade08‚‡*cascade08‡‰ *cascade08‰‹*cascade08‹ *cascade08*cascade08“ *cascade08“”*cascade08”– *cascade08–˜*cascade08˜œ *cascade08œ£*cascade08£² *cascade08²³*cascade08³´ *cascade08´·*cascade08·¸ *cascade08¸»*cascade08»¼ *cascade08¼½*cascade08½¾ *cascade08¾Â*cascade08ÂÃ *cascade08ÃÄ*cascade08ÄÅ *cascade08ÅÇ*cascade08ÇÈ *cascade08ÈÌ*cascade08ÌÍ *cascade08ÍÏ*cascade08ÏĞ *cascade08ĞÑ*cascade08ÑÒ *cascade08ÒÕ*cascade08ÕÖ *cascade08Ö×*cascade08×Û *cascade08ÛÜ*cascade08Üİ *cascade08İß*cascade08ßá *cascade08áå*cascade08åæ *cascade08æç*cascade08çğ *cascade08ğò*cascade08òó *cascade08óô*cascade08ôö *cascade08öø*cascade08øú *cascade08úû*cascade08ûı *cascade08ış*cascade08ş„ *cascade08„…*cascade08…† *cascade08†Š*cascade08ŠŒ *cascade08Œ*cascade08 *cascade08*cascade08‘ *cascade08‘”*cascade08” *cascade08£*cascade08£¿ *cascade08¿Ì*cascade08ÌÎ *cascade08ÎÑ*cascade08ÑÒ *cascade08ÒÓ*cascade08Óæ *cascade08æë*cascade08ëì *cascade08ìî*cascade08îğ *cascade08ğô*cascade08ôõ *cascade08õö*cascade08ö÷ *cascade08÷ø*cascade08øú *cascade08úû*cascade08û *cascade08’*cascade08’“ *cascade08“•*cascade08•– *cascade08–*cascade08 *cascade08¡*cascade08¡¢ *cascade08¢¦*cascade08¦¾ *cascade08¾Â*cascade08Âå *cascade08åç*cascade08çè *cascade08èé*cascade08éê *cascade08êí*cascade08íï *cascade08ïğ*cascade08ğò *cascade08òõ*cascade08õ÷ *cascade08÷û*cascade08ûü *cascade08üÿ*cascade08ÿ€ *cascade08€ƒ*cascade08ƒ… *cascade08…†*cascade08†ˆ *cascade08ˆ‹*cascade08‹ *cascade08*cascade08 *cascade08“*cascade08“› *cascade08›Ÿ*cascade08Ÿ  *cascade08 ¡*cascade08¡§ *cascade08§¨*cascade08¨© *cascade08©«*cascade08«É *cascade08ÉÊ*cascade08ÊÒ *cascade08ÒÓ*cascade08Óı *cascade08ıÿ*cascade08ÿ‹ *cascade08‹Œ*cascade08Œ” *cascade08”•*cascade08•¨ *cascade08¨ª*cascade08ª¬ *cascade08¬Œ*cascade08Œü *cascade08ü*cascade08ç *cascade08çé*cascade08éê *cascade08êí*cascade08íî *cascade08îğ*cascade08ğñ *cascade08ñó*cascade08ó÷ *cascade08÷û*cascade08ûü *cascade08ü*cascade08ƒ *cascade08ƒ†*cascade08†‡ *cascade08‡¼*cascade08¼Ã *cascade08ÃÔ*cascade08ÔÚ *cascade08Úâ*cascade08âã *cascade08ãí*cascade08íï *cascade08ïû*cascade08ûü *cascade08üı*cascade08ıÿ *cascade08ÿ*cascade08 *cascade08*cascade08‘ *cascade08‘³*cascade08³´ *cascade08´½*cascade08½¿ *cascade08¿Ï*cascade08ÏĞ *cascade08Ğƒ*cascade08ƒ„ *cascade08„© *cascade08©²*cascade08²Â *cascade08ÂÃ *cascade08ÃÅ*cascade08ÅÆ *cascade08ÆÈ *cascade08ÈÉ*cascade08ÉÊ *cascade08ÊÍ*cascade08ÍÎ *cascade08ÎÏ*cascade08ÏĞ *cascade08ĞÓ*cascade08Ó× *cascade08×Ø*cascade08ØÙ *cascade08ÙÚ*cascade08ÚÛ *cascade08ÛÜ*cascade08Üİ *cascade08İŞ*cascade08Şß *cascade08ßà*cascade08àş *cascade08şÿ *cascade08ÿŒ*cascade08Œ *cascade08*cascade08“ *cascade08“—*cascade08—˜ *cascade08˜¢*cascade08¢² *cascade08²´*cascade08´µ *cascade08µ¼*cascade08¼Ã *cascade08Ãâ*cascade08âä *cascade08äí*cascade08íî *cascade08îõ*cascade08õ÷ *cascade08÷ø*cascade08øù *cascade08ùş*cascade08şÿ *cascade08ÿ†*cascade08†‡ *cascade08‡‘*cascade08‘“ *cascade08“•*cascade08•– *cascade08–˜*cascade08˜¹ *cascade08¹»*cascade08»¿ *cascade08¿À*cascade08ÀÂ *cascade08ÂÇ*cascade08ÇÈ *cascade08ÈÍ*cascade08ÍÏ *cascade08ÏĞ*cascade08ĞÒ *cascade08ÒÔ*cascade08ÔÖ *cascade08ÖØ*cascade08Øç *cascade08çõ*cascade08õú *cascade08úü*cascade08üş *cascade08ş€*cascade08€ *cascade08¦*cascade08¦© *cascade08©ÁÁÄ *cascade08ÄÆ*cascade08Æà *cascade08àâ*cascade08âå *cascade08åç*cascade08çô *cascade08ôö*cascade08ö *cascade08*cascade08º *cascade08º¼*cascade08¼Ø *cascade08ØÚ*cascade08Úí *cascade08íï*cascade08ïñ *cascade08ñ‰  *cascade08‰ • *cascade08• —  *cascade08— ¡ *cascade08¡ £  *cascade08£ ± *cascade08± ²  *cascade08² ´ *cascade08´ µ  *cascade08µ ¶ *cascade08¶ ·  *cascade08· Ã *cascade08Ã Å  *cascade08Å Ó *cascade08Ó û  *cascade08û !*cascade08!§! *cascade08§!¹! *cascade08¹!Ÿ#*cascade08Ÿ#û# *cascade08û#ü#*cascade08ü#ş# *cascade08ş#ƒ$*cascade08ƒ$„$ *cascade08„$…$*cascade08…$Œ% *cascade08Œ%%*cascade08%% *cascade08%’%*cascade08’%“% *cascade08“%•%*cascade08•%–% *cascade08–%˜%*cascade08˜%œ% *cascade08œ%%*cascade08%Ÿ% *cascade08Ÿ%Î%*cascade08Î%Ï% *cascade08Ï%Ó%*cascade08Ó%Ô% *cascade08Ô%Ö%*cascade08Ö%×% *cascade08×%ß%*cascade08ß%ì% *cascade08ì%î%*cascade08î%ï% *cascade08ï%ÿ%*cascade08ÿ%& *cascade08&&*cascade08&& *cascade08&&*cascade08&‘& *cascade08‘&›&*cascade08›&& *cascade08&¥&*cascade08¥&¦& *cascade08¦&­&*cascade08­&²& *cascade08²&´&*cascade08´&·& *cascade08·&»&*cascade08»&¼& *cascade08¼&Á&*cascade08Á&ó2 *cascade08"(724cbb97494cd6708ff0ee991c38b88f250d758b2`file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/rentally/lib/app/app_state.dart:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly