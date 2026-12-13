# Feeder

[![codecov](https://codecov.io/gh/dreikanter/f2/graph/badge.svg?token=8OTZNI2092)](https://codecov.io/gh/dreikanter/f2)

Web application for scheduling and publishing content feeds to FreeFeed.

## Stack

- Rails (edge), PostgreSQL
- SolidQueue for background jobs
- Turbo, Stimulus, Tailwind CSS + DaisyUI
- Kamal deployment

## Development

```bash
bin/setup
bin/rails server
bin/rails test
yarn test:javascript
bin/rubocop -f github
```

Ruby version: see `.ruby-version`

Solargraph uses a separate bundle because it requires a different version of Prism
from Ruby LSP. To use Solargraph in an editor, run these commands from the project root.

```bash
BUNDLE_GEMFILE=tools/solargraph/Gemfile bundle install
BUNDLE_GEMFILE=tools/solargraph/Gemfile bundle exec solargraph stdio
```

## Architecture

- **Feed refresh workflow**: Load → Process → Filter → Persist → Normalize → Publish
- **Normalizers**: Transform feed entries to FreeFeed posts (RSS, XKCD)
- **Validation**: Reject posts with missing content/URLs, track metrics
- **Sparse metrics**: Only record daily stats when there's activity

## Testing

```bash
bin/rails test
yarn test:javascript
```

JavaScript tests require bundled gems and `yarn install --frozen-lockfile`.
They use the same Stimulus asset as the browser, provided by `stimulus-rails`.
