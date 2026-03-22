# CheatSheet

A single-page Rails application that replicates the [Rails Beginner Cheat Sheet](https://www.pragtob.info/rails-beginner-cheatsheet/).

Content is scraped from the original page using `nokogiri` and `open-uri`, then stored as JSON. The app renders it using a composite model pattern (Sheet, Section, Content types).

## Setup

```bash
bundle install
rails db:seed    # Scrapes the cheatsheet page and generates db/seeds/cheat_sheet.json
rails server -b 0.0.0.0
```

## Key files

- `app/models/cheat_sheet/scraper.rb` - Scraper using nokogiri + open-uri
- `db/seeds.rb` - Runs the scraper
- `db/seeds/cheat_sheet.json` - Generated content
- `app/models/cheat_sheet/registry.rb` - Loads JSON into model objects
- `app/models/cheat_sheet/` - Content model classes (Sheet, Section, Title, Subtitle, Paragraph, Table, List)
