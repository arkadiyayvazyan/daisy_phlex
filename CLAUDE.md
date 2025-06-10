# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Rails 8.0.2 application using Phlex for view components instead of traditional ERB templates. The styling is handled by Tailwind CSS v4 with DaisyUI components. JavaScript bundling is done with Bun instead of Node.js.

## Essential Commands

### Development
```bash
bin/setup          # Initial setup: installs dependencies, prepares DB
bin/dev            # Start all development processes (web, JS, CSS)
bin/rails server   # Start Rails server only
bin/rails console  # Rails console
```

### Testing & Linting
```bash
bin/rails test            # Run unit/integration tests
bin/rails test:system     # Run system tests
bin/rails test test/path  # Run specific test file
bin/rubocop              # Ruby linting (Rails Omakase style)
bin/brakeman             # Security scanning
```

### Database
```bash
bin/rails db:prepare     # Create and migrate database
bin/rails db:migrate     # Run pending migrations
bin/rails db:seed        # Load seed data
```

### Assets
```bash
bun install              # Install JavaScript dependencies
bun run build           # Build JavaScript for production
bun run build:css       # Build CSS with Tailwind
```

## Architecture & Patterns

### Phlex View Components
- Views are Ruby classes in `app/views/` inheriting from `Views::Base`
- Components are in `app/components/` inheriting from `Components::Base`
- HTML is generated using Ruby DSL methods (e.g., `div`, `h1`, `p`)
- Example view structure:
```ruby
class Views::Home::Index < Views::Base
  def view_template
    h1 { "Title" }
    div(class: "container") { "Content" }
  end
end
```

### File Organization
- `app/views/base.rb` - Base view class with layout
- `app/views/home/` - Views for HomeController
- `app/components/base.rb` - Base component class
- `app/components/` - Reusable UI components

### Styling
- Tailwind CSS v4 with new `@source` directives
- DaisyUI v5 for pre-built components
- CSS classes used directly in Ruby files
- Main CSS file: `app/assets/stylesheets/application.tailwind.css`

### JavaScript
- Stimulus controllers in `app/javascript/controllers/`
- Turbo for navigation without full page reloads
- Bundle with Bun (not Node.js/npm)

### Database Strategy
Production uses multiple SQLite databases:
- Main application database
- Solid Cache database
- Solid Queue database  
- Solid Cable database

### Development Workflow
1. Use `bin/dev` to start all processes (Rails, JS build, CSS build)
2. Phlex views automatically reload on changes
3. Tailwind watches for class changes in Ruby files
4. System tests use Selenium with headless Chrome

### Important Notes
- No ERB templates - all views are Phlex Ruby classes
- Use Bun commands (not npm) for JavaScript operations
- Rubocop follows Rails Omakase style guide
- Production deployment uses Docker with Kamal