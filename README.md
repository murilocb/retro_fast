# RetroFast 🚀

**RetroFast** is a real-time retrospective tool built with Ruby on Rails 8, designed for agile teams who need speed and simplicity.

![RetroFast Dashboard](https://via.placeholder.com/1200x600.png?text=RetroFast+Real-time+Dashboard)

## ✨ Key Features

- **Real-time Collaboration**: Instant updates for cards and votes using **Hotwire (Turbo Streams)**. No page refreshes needed.
- **Modern UI/UX**:
  - **Glassmorphism & TailwindCSS**: A premium, responsive interface.
  - **Toast Notifications**: Professional feedback system for actions like "Link Copied".
  - **Custom Confirms**: Tailored modal system replacing browser defaults.
- **Smart Boarding**: Automatic slug generation (friendly URLs) and easy board sharing.
- **Reliability**: Fully tested critical paths using RSpec System Specs.

## 🛠 Tech Stack

- **Framework**: [Ruby on Rails 8.0](https://rubyonrails.org/)
- **Frontend**: Hotwire (Turbo & Stimulus), TailwindCSS.
- **Database**: SQLite3 (optimized with Rails 8 defaults).
- **Testing**: RSpec, Capybara, Selenium.

## 🚀 Getting Started

Ensure you have Ruby 3.2+ installed.

1.  **Clone & Setup**
    ```bash
    git clone https://github.com/yourusername/retro_fast.git
    cd retro_fast
    bin/setup
    ```

2.  **Run Development Server**
    ```bash
    bin/dev
    ```

3.  **Explore**
    Open `http://localhost:3000`. You can also run `bin/rails db:seed` at any time to reset with demo data.

## 🧪 Testing

We value stability. Run the automated suite to verify the core flows:

```bash
bundle exec rspec
```

## 📝 Technical Decisions

- **Hotwire over React**: Chosen to maintain a "Majestic Monolith" structure, reducing complexity while keeping a SPA-like feel.
- **SQLite in Production**: Leveraging the new Rails 8 performance tuning for SQLite, making deployment simpler and cheaper.
- **Custom Toast System**: Built a lean Stimulus-based notification bridge to avoid heavy third-party JS libraries.
