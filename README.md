# Flutter Exchange App

## Overview
The Flutter Exchange App is a mobile application designed to provide users with a comprehensive list of cryptocurrency exchanges and their respective currencies. The app fetches data from the CoinMarketCap API and presents it in a user-friendly interface.

## Features
- **Exchange List Screen**: Displays a list of exchanges with the following details:
  - Logo
  - Name
  - Spot Volume (in USD)
  - Date Launched
- **Exchange Detail Screen**: Provides detailed information about a selected exchange, including:
  - Logo
  - Name
  - ID
  - Description
  - Website URL
  - Maker Fee
  - Taker Fee
  - Date Launched
  - List of currencies with their names and prices in USD

## Architecture
The application follows the Flutter_Bloc architecture with a Clean architecture approach, ensuring separation of concerns and maintainability.

## Setup Instructions
1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd flutter_exchange_app
   ```

2. **Install Dependencies**
   Make sure you have Flutter installed on your machine. Run the following command to install the necessary dependencies:
   ```bash
   flutter pub get
   ```

3. **API Key**
   Obtain an API key from CoinMarketCap and add it to the `api_constants.dart` file located in `lib/core/constants/`.

4. **Run the Application**
   Use the following command to run the application on an emulator or physical device:
   ```bash
   flutter run
   ```

## Testing
The application includes unit tests and UI tests to ensure functionality and reliability. To run the tests, use:
```bash
flutter test
```

## Contributing
Contributions are welcome! Please feel free to submit a pull request or open an issue for any suggestions or improvements.

## License
This project is licensed under the MIT License. See the LICENSE file for more details.



c1e4ed6f-6550-46ba-891c-712da18697c3