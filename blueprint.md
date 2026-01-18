# Blueprint: E-book Reader App

## Project Overview

This project is a Flutter application designed for users who want to upload and listen to their e-books. The app will feature text-to-speech functionality, remember the user's listening progress, and support user authentication.

## Feature Design

### 1. User Authentication
- **User Registration**: New users can create an account using their email and password.
- **User Login**: Existing users can log in to access their library and listening history.
- **Session Management**: The app will keep users logged in until they explicitly log out.

### 2. E-book Management
- **Upload E-books**: Users can upload e-books (initially supporting `.txt` files) from their device.
- **E-book Library**: Display a list of all uploaded e-books for the logged-in user.

### 3. Voice Reading
- **Text-to-Speech**: The app will use a TTS engine to read the content of the selected e-book aloud.
- **Playback Controls**: Provide basic controls like play, pause, and stop.

### 4. Reading Progress
- **Automatic Saving**: The app will automatically save the user's last reading position (e.g., chapter and word index).
- **Resume Reading**: When a user reopens a book, the app will offer to resume from the last saved position.

## Technical Selection

- **Frontend**: Flutter
- **Backend**: Firebase (for Authentication and potentially Storage)
- **Database**: Firebase Firestore or a similar persistent storage for user data and reading progress.
- **Key Packages**:
    - `firebase_core`: For Firebase initialization.
    - `firebase_auth`: For user authentication.
    - `file_picker`: For uploading files.
    - `flutter_tts`: For text-to-speech functionality.
    - `audioplayers`: To handle audio playback.
    - `provider`: For state management.

## Development Plan

### Step 1: Basic Project Setup
- [x] Initialize a new Flutter project.
- [x] Add necessary dependencies to `pubspec.yaml`.
- [x] Create a `blueprint.md` file to document the project.

### Step 2: Implement User Authentication
- [ ] Configure Firebase Authentication in the Firebase console.
- [ ] Integrate Firebase into the Flutter app.
- [ ] Implement the UI and logic for the login and registration screens.
- [ ] Create an authentication service to handle user state.

### Step 3: E-book Upload and Display
- [ ] Create a home screen that will display the user's e-book library.
- [ ] Implement the file picker functionality to allow users to select and upload `.txt` files.
- [ ] Store uploaded books (or their content) in a way that they are associated with the user.

### Step 4: Reading and Text-to-Speech
- [ ] Create a "reader" screen to display the text of the e-book.
- [ ] Integrate `flutter_tts` to read the text aloud.
- [ ] Add UI controls for play, pause, and stop.

### Step 5: Reading Progress Persistence
- [ ] Design a data model to store reading progress (e.g., book ID, user ID, last position).
- [ ] Implement the logic to save the progress when the user leaves the reader screen.
- [ ] Implement the logic to retrieve the progress and prompt the user to resume when they open a book.

### Step 6: UI/UX Refinement
- [ ] Apply a consistent and visually appealing theme to the app.
- [ ] Ensure the app is responsive and easy to navigate.
- [ ] Add loading indicators and error messages where appropriate.
