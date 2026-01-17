import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uas_dailynotes/models/note_model.dart';

class StorageService {
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _notesKey = 'notes';
  static const String _usersKey = 'users';

  static const String _currentUsernameKey = 'currentUsername';

  // Login State Management
  Future<void> saveLoginState(bool isLoggedIn, {String? username}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, isLoggedIn);
    if (username != null) {
      await prefs.setString(_currentUsernameKey, username);
    } else {
      await prefs.remove(_currentUsernameKey);
    }
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_currentUsernameKey); // Clear the username on logout
    // Optionally clear all notes on logout
    // await prefs.remove(_notesKey);
  }

  // User Credentials Management
  Future<bool> registerUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    List<dynamic> users = usersJson != null ? json.decode(usersJson) : [];

    // Check if username already exists
    if (users.any((user) => user['username'] == username)) {
      return false; // Username already taken
    }

    users.add({'username': username, 'password': password});
    await prefs.setString(_usersKey, json.encode(users));
    return true;
  }

  Future<bool> validateUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    if (usersJson == null) {
      // For the very first run, allow a default user
      if (username == 'user' && password == 'password') {
        await saveLoginState(true, username: username); // Save username on successful default login
        return true;
      }
      return false;
    }
    List<dynamic> users = json.decode(usersJson);
    final user = users.firstWhere(
      (user) => user['username'] == username && user['password'] == password,
      orElse: () => null,
    );
    if (user != null) {
      await saveLoginState(true, username: username); // Save username on successful login
      return true;
    }
    return false;
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_currentUsernameKey);
  }

  // Notes CRUD Operations
  Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final String? username = await getUsername();
    if (username == null) {
      // Should not happen if user is logged in, but handle defensively
      return;
    }
    final String userNotesKey = '${_notesKey}_$username';
    final List<String> notesJson = notes.map((note) => note.toJson()).toList();
    await prefs.setStringList(userNotesKey, notesJson);
  }

  Future<List<Note>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? username = await getUsername();
    if (username == null) {
      return []; // No user logged in, return empty notes
    }
    final String userNotesKey = '${_notesKey}_$username';
    final List<String>? notesJson = prefs.getStringList(userNotesKey);
    if (notesJson == null) {
      return [];
    }
    return notesJson.map((json) => Note.fromJson(json)).toList();
  }
}