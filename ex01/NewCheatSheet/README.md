# NewCheatSheet

A multi-page Rails application that replicates the [Rails Beginner Cheat Sheet](https://www.pragtob.info/rails-beginner-cheatsheet/) with a navigation bar.

Each section of the original cheatsheet is split into its own page (13 pages total). A red nav-bar (written once in the layout) links to all pages. The first page is "Convention" and serves as the root.

Content is scraped from the original page using `nokogiri` and `open-uri`.

## Setup

```bash
bundle install
rails db:seed    # Scrapes the cheatsheet page and generates db/seeds/cheat_sheet.json
rails server -b 0.0.0.0
```

## Pages

convention, console, ruby, ruby-concepts, ruby-numbers, ruby-strings, ruby-arrays, ruby-hashes, rails-folder-structure, rails-commands, rails-erb, editor, help

## Key files

- `app/models/cheat_sheet/scraper.rb` - Scraper using nokogiri + open-uri
- `app/models/cheat_sheet/registry.rb` - Splits scraped content into individual pages
- `app/views/layouts/application.html.erb` - Layout with nav-bar (written once)
- `config/routes.rb` - Dynamic routing for all pages
