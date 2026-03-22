# CheatSheet - Diary

Builds on the multi-page CheatSheet by adding a "Log Book" tab for keeping a technical journal.

The Log Book features a form with a text field and a "Write" button. Submitted entries are saved to `entry_log.txt` at the project root with a timestamp. Entries are displayed newest first.

Content is scraped from the original page using `nokogiri` and `open-uri`.

## Setup

```bash
bundle install
rails db:seed    # Scrapes the cheatsheet page and generates db/seeds/cheat_sheet.json
rails server -b 0.0.0.0
```

## Log format

```
21/03/2026 14:30:00 : Your log entry text here.
```

## Key files

- `app/views/application/log_book.html.erb` - Form and entry display
- `app/controllers/application_controller.rb` - `write_log` / `log_book` actions
- `entry_log.txt` - Log file (created at project root on first write)
- Allowed functions: bootstrap, rubycritic, jquery
