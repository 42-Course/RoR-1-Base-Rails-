# CheatSheet - Quick Search

Builds on the multi-page CheatSheet by adding a "Quick search" tab that aggregates ALL tables from every page into a single searchable/sortable table.

Uses jQuery and datatables.net-bs4 for interactive table filtering. No JavaScript is present in any html.erb file.

Content is scraped from the original page using `nokogiri` and `open-uri`.

## Setup

```bash
bundle install
rails db:seed    # Scrapes the cheatsheet page and generates db/seeds/cheat_sheet.json
rails server -b 0.0.0.0
```

## Key files

- `app/views/application/quick_search.html.erb` - Summary table view
- `app/javascript/application.js` - DataTable initialization (no JS in views)
- `app/models/cheat_sheet/registry.rb` - `all_tables` method collects every table
- Allowed functions: jquery, bootstrap, datatables.net-bs4
