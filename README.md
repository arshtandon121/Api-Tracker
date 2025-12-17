# Api-Tracker

A Ruby on Rails application for tracking and analyzing shipping rates from Easyship locally.

## Prerequisites

Before you begin, ensure you have the following installed on your system:

*   **Ruby** (Version 3.2.0 or higher recommended)
*   **Rails** (Version 7.0 or higher)
*   **SQLite3**
*   **Git**

### 1. Install Ruby

**macOS (using Homebrew):**
```bash
brew install ruby
```
Or using rbenv (recommended):
```bash
brew install rbenv ruby-build
rbenv install 3.2.2
rbenv global 3.2.2
```

**Ubuntu/Linux:**
```bash
sudo apt-get update
sudo apt-get install ruby-full
```

### 2. Install Rails

Once Ruby is installed, install the Rails gem:

```bash
gem install rails
```

## Installation

1.  **Clone the repository**
    ```bash
    git clone https://github.com/arshtandon121/Api-Tracker.git
    cd Api-Tracker
    ```

2.  **Install Dependencies**
    ```bash
    bundle install
    ```

3.  **Setup Database**
    Initialize the database, run migrations, and seed default data:
    ```bash
    bin/rails db:create db:migrate db:seed
    ```

## Usage

1.  **Start the Server**
    ```bash
    bin/rails server
    ```
    OR
    ```bash
    ./bin/dev
    ```

2.  **Access the Application**
    Open your browser and navigate to:
    [http://localhost:3000](http://localhost:3000)

## Features

*   **Rate Comparison**: Fetch and compare shipping rates for custom scenarios.
*   **Analytics Matrix**: View day-wise price changes (Up/Down/New) for shipping services.
*   **Settings Manager**: Manage API Tokens, Addresses, and Shipping Scenarios locally.
*   **Live Payload Preview**: See the exact JSON payload being sent to the API.

## Troubleshooting

*   **Address Not Found**: Ensure you have run `bin/rails db:seed` to populate default addresses.
*   **API Token**: You need a valid Easyship API token to fetch real rates. Add it in the Settings page or directly in the rate form.
