# ReadMedia

**A Flutter-Based Book Discovery and Personal Library Application**

ReadMedia is a mobile application that allows users to discover books, view book information, search for titles, and save books to a personal library. It uses the Open Library API to retrieve book information and Hive to store saved books and cached search results for offline access.

## Project Overview

ReadMedia was developed as a Flutter application for readers who want a simple way to explore books and organize titles they are interested in.

The application retrieves book information from an online source and stores selected data locally. This allows users to access previously loaded book results and saved books even when an internet connection is unavailable.

## Features

- **Explore Books** – Search and browse books using the Open Library API.
- **Book Details** – View available book information, including title, author, publication year, and description.
- **Alternative Titles** – Display alternative book titles when available from the API.
- **My Library** – Save and manage favorite books.
- **Offline Access** – Retrieve previously cached search results and saved books when offline.
- **Local Storage** – Use Hive to store favorites and cached book data.
- **Offline Indicator** – Inform users when cached results are being displayed.

## Application Screens

### 1. Explore Books
Browse and search for books retrieved from the Open Library API.

### 2. Book Details
View additional information about a selected book, including its available description and alternative titles.

### 3. My Library
View the books saved by the user for quick access.

### 4. Offline Mode
Display previously cached search results and locally saved books when an internet connection is unavailable.

## Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Main programming language |
| Open Library API | Source of book information |
| HTTP | API requests |
| Hive | Local database and offline storage |

## API Used

**Open Library API**

ReadMedia uses the Open Library API to retrieve book information and support book discovery.

API documentation: https://openlibrary.org/developers/api

Website: https://openlibrary.org/

## Local Storage and Offline Support

ReadMedia uses Hive for local data storage.

The application stores:
- Saved or favorite books.
- Previously retrieved book search results.

When the application cannot retrieve new information from the API, it can use previously cached search results when available. Saved books remain accessible through the local library.

## Project Members and Contributions

### Anjelo M. Valmonte
**GitHub:** [@JeloMV](https://github.com/JeloMV)

- Set up the Flutter project structure and initial application configuration.
- Worked on integrating the Open Library API to retrieve book information.
- Developed the book browsing and search functionality.
- Worked on the main application interface and screen layouts.
- Contributed to connecting book data with the application screens.

### Jonaly P. Deaño
**GitHub:** [@scp-108](https://github.com/scp-108)

- Contributed to improving the book details interface and displayed information.
- Worked on retrieving and displaying alternative book titles.
- Contributed to the favorites and personal library functionality.
- Worked on local data storage and offline caching using Hive.
- Assisted in improving the application's offline experience and overall usability.

*Note: The contribution descriptions summarize the team's division of project work based on the implemented features and changes reflected in the repository. The existing Git commit history currently attributes the inspected commits to JeloMV; individual commit attribution should reflect the actual author of each contribution.*

## Installation and Setup

### Requirements
- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Internet connection for online book searches

### Steps

1. Clone the repository:

   ```bash
   git clone https://github.com/JeloMV/Flutter.git
   ```

2. Open the project directory:

   ```bash
   cd Flutter
   ```

3. Install the dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

### Build APK

To generate a release APK, run:

```bash
flutter build apk --release
```

The generated APK can be found at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Offline Testing

To test the offline functionality:

1. Open ReadMedia while connected to the internet.
2. Search for books to allow the application to retrieve and cache results.
3. Save one or more books to My Library.
4. Turn off Wi-Fi and mobile data or enable Airplane Mode.
5. Close and reopen the application.
6. Check whether previously cached results and saved books remain accessible.
7. Verify that the application displays its offline indicator when cached search results are used.

**Note:** Offline behavior should be tested on the installed application before presenting the final demonstration.

## Screenshots

Add screenshots of the application's main features to the `screenshots` folder.

Suggested files:

| Screenshot | Filename |
|---|---|
| Explore Books | `explore.png` |
| Book Details | `details.png` |
| My Library | `library.png` |
| Offline Mode | `offline.png` |
| Loading State | `loading.png` |
| Error State | `error.png` |

Example Markdown:

```markdown
![Explore Books](screenshots/explore.png)

![Book Details](screenshots/details.png)

![My Library](screenshots/library.png)

![Offline Mode](screenshots/offline.png)

![Loading State](screenshots/loading.png)

![Error State](screenshots/error.png)
```

## Project Information

**Project Name:** ReadMedia  
**Course:** Applications Development and Emerging Technologies 2  
**Program/Section:** BSCS 3A  
**Institution:** Dr. Yanga's Colleges, Inc.  
**College:** College of Computer Studies

---

Developed as a final requirement for Applications Development and Emerging Technologies 2.
