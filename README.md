# Daily Notes App

![App Screenshot](docs/screenshot.png) <!-- Placeholder for a screenshot of your application -->

## 📝 Project Description
Daily Notes is a simple yet effective mobile application designed to help users quickly jot down their thoughts, ideas, and important information. It provides a straightforward interface for creating, viewing, editing, and deleting notes, ensuring that your valuable data is always accessible and organized. This application prioritizes ease of use and local data storage for privacy and efficiency.

## ✨ Features
*   **User Authentication**: Secure registration and login system.
*   **Personalized Greeting**: Displays a personalized "Halo, [Username]!" greeting on the home screen.
*   **Note Management**:
    *   **Create Notes**: Easily add new notes with a title and content.
    *   **View Notes**: Browse all your notes in a clean, scrollable list.
    *   **Edit Notes**: Modify existing notes to update information.
    *   **Delete Notes**: Remove unwanted notes with a confirmation dialog.
*   **Local Storage**: All user data (notes and credentials) are stored locally using `SharedPreferences`, ensuring privacy and offline access.
*   **Profile Page**: View logged-in username, navigate to notes, and log out.
*   **Intuitive UI**: A clean and user-friendly interface for a seamless note-taking experience.

## 🚀 Installation

To get a local copy up and running, follow these simple steps.

### Prerequisites
*   [Flutter SDK](https://flutter.dev/docs/get-started/install) installed on your machine.
*   A code editor like [VS Code](https://code.visualstudio.com/) or Android Studio.

### Steps
1.  **Clone the repository:**
    ```bash
    git clone https://github.com/your-username/uas_dailynotes.git
    cd uas_dailynotes
    ```
    *(Replace `https://github.com/your-username/uas_dailynotes.git` with your actual repository URL)*

2.  **Get Flutter packages:**
    ```bash
    flutter pub get
    ```

3.  **Run the application:**
    ```bash
    flutter run
    ```
    (Ensure you have an emulator running or a physical device connected)

## 💡 Usage

### Registering a New Account
1.  On the login page, tap "Don't have an account? Register".
2.  Enter your desired username and password.
3.  Tap "Register". You will be automatically logged in and redirected to the Home Page.

### Logging In
1.  On the login page, enter your registered username and password.
2.  Tap "Login".

### Managing Notes
*   **Add a Note**: Tap the floating action button (`+`) on the Home Page.
*   **View/Edit a Note**: Tap on any note in the list to open it for viewing or editing.
*   **Delete a Note**: Swipe left on a note or tap the trash can icon next to it (if implemented that way, otherwise tap the note and find a delete option within the editor). A confirmation dialog will appear before deletion.

### Profile Page
*   Tap the person icon in the AppBar on the Home Page.
*   You can view your username, navigate back to your notes, or log out from here.

## 🛠️ Tech Stack
*   **Flutter**: UI Toolkit
*   **Dart**: Programming Language
*   **shared_preferences**: For local data storage (user login state, username, notes)
*   **intl**: For date formatting

## 📂 Project Structure

```
uas_dailynotes/
├── lib/
│   ├── main.dart             # Application entry point and initial routing
│   ├── models/
│   │   └── note_model.dart   # Data model for notes
│   ├── screens/
│   │   ├── home_page.dart    # Main screen displaying notes and user greeting
│   │   ├── login_page.dart   # User login interface
│   │   ├── note_editor_page.dart # Screen for creating and editing notes
│   │   ├── profile_page.dart # User profile screen
│   │   └── register_page.dart# User registration interface
│   └── services/
│       └── storage_service.dart# Handles local data storage (SharedPreferences)
├── pubspec.yaml              # Project dependencies and metadata
├── README.md                 # Project documentation (this file)
└── ...                       # Other Flutter generated files
```

## 🤝 Contributing
Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".
Don't forget to give the project a star! ⭐

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

## 📄 License
Distributed under the MIT License. See `LICENSE` for more information.

---

Made with ❤️ by [Your Name] <!-- Replace [Your Name] with your actual name -->