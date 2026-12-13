# ReadMedia

A Flutter-based book discovery and personal library app that allows users to search for books, view book details, and save their favorite titles for offline access.

## API Used

Open Library API – [https://openlibrary.org/developers/api](https://openlibrary.org/developers/api) (free, no API key required)

## Features

- Search and browse books using the Open Library API
- View book details, including title, author, publication year, and description
- Retrieve and display alternative book titles when available
- Save favorite books to My Library using Hive
- Cache search results for offline access
- Display previously cached results when offline
- Offline indicator when showing saved search results

## Members and Contributions

| Member | Contribution |
|---|---|
| Anjelo M. Valmonte | Flutter project setup, Open Library API integration, book search and browsing, main application interface and screen layouts |
| Jonaly P. Deaño | Book details improvements, alternative title retrieval, favorites and My Library, Hive local storage and offline caching |

## How to Run

1. `flutter pub get`
2. `flutter run`

To build the APK:

```bash
flutter build apk --release
```

## Screenshots

<table>
  <tr>
    <td align="center">
      <b>Explore Books</b><br>
      <img src="screenshots/explore.png" width="150">
    </td>
    <td align="center">
      <b>Book Details</b><br>
      <img src="screenshots/details.png" width="150">
    </td>
    <td align="center">
      <b>My Library</b><br>
      <img src="screenshots/library.png" width="150">
    </td>
  </tr>
  <tr>
    <td align="center">
      <b>Offline Mode</b><br>
      <img src="screenshots/offline.png" width="150">
    </td>
    <td align="center">
      <b>Loading State</b><br>
      <img src="screenshots/loading.png" width="150">
    </td>
    <td align="center">
      <b>Error State</b><br>
      <img src="screenshots/error.png" width="150">
    </td>
  </tr>
</table>
