# Members Only

An exclusive clubhouse application built with Ruby on Rails,
where registered members can publish secret posts.

Visitors can read posts but cannot see who wrote them.
Only authenticated members can create posts and reveal
the identities of their authors.

## Features

- User registration, login and logout
- Authentication with Devise
- Member-only post creation
- Anonymous posts for unauthenticated visitors
- User and post associations
- Form validation and flash messages
- Automated integration tests

## Technologies

- Ruby 3.4.6
- Ruby on Rails 8.1.4
- PostgreSQL
- Devise
- HTML, ERB and CSS
- Minitest

## Getting Started

```bash
git clone https://github.com/Ikristarr/members-only.git
cd members-only
bundle install
bin/rails db:prepare
bin/rails server
```

Visit http://localhost:3000.

## Running Tests

```bash
bin/rails test
```

## What I Learned

- Authentication and authorization
- Sessions and cookies
- Controller callbacks
- Active Record associations
- Strong parameters
- Automated integration testing

## Acknowledgements

Built as part of The Odin Project's Ruby on Rails curriculum.