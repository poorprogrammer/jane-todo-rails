# Jane Todo Rails

A modern, beautiful Todo application built with Ruby on Rails 8.1 and Hotwire.

![Ruby](https://img.shields.io/badge/Ruby-3.x-red?logo=ruby)
![Rails](https://img.shields.io/badge/Rails-8.1-red?logo=rubyonrails)
![Tailwind CSS](https://img.shields.io/badge/Tailwind-3.x-38B2AC?logo=tailwindcss)
![SQLite](https://img.shields.io/badge/SQLite-3-003B57?logo=sqlite)
![Hotwire](https://img.shields.io/badge/Hotwire-Turbo%20%2B%20Stimulus-yellow)
![Coverage](https://img.shields.io/badge/Coverage-93.98%25-brightgreen)

## Features

- **CRUD Todos** - Create, read, update, and delete todos
- **Toggle Complete** - Mark todos as complete/incomplete with one click
- **Priority Levels** - Assign Low, Medium, or High priority to todos
- **Due Dates** - Set due dates with automatic overdue detection
- **Categories** - Organize todos with color-coded categories
- **Smart Filters** - Filter by status (All, Pending, Completed, Overdue, Due Today)
- **Category Filter** - Filter todos by category
- **Sorting** - Sort by Recent, Priority, or Due Date
- **Real-time Search** - Search todos instantly
- **Turbo Stream Updates** - Smooth, SPA-like experience without page reloads

## Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Rails 8.1.1 |
| Frontend | Hotwire (Turbo + Stimulus) |
| Styling | Tailwind CSS |
| Database | SQLite3 |
| Asset Pipeline | Propshaft, Import Maps |
| Testing | Minitest, Capybara, SimpleCov, Factory Bot |
| Deployment | Docker, Kamal |

## Architecture

### Database Schema

```mermaid
erDiagram
    CATEGORY ||--o{ TODO : has_many
    CATEGORY {
        integer id PK
        string name
        string color
        datetime created_at
        datetime updated_at
    }
    TODO {
        integer id PK
        string title
        text description
        boolean completed
        date due_date
        integer priority
        integer category_id FK
        datetime created_at
        datetime updated_at
    }
```

### Application Flow

```mermaid
flowchart LR
    subgraph client [Client]
        Browser[Browser]
    end
    
    subgraph rails [Rails Application]
        Controller[Controllers]
        Views[Views + Turbo]
        Models[Models]
    end
    
    subgraph db [Database]
        SQLite[(SQLite3)]
    end
    
    Browser --> Controller
    Controller --> Models
    Models --> SQLite
    Controller --> Views
    Views --> Browser
```

## Prerequisites

- Ruby 3.x
- Bundler
- Node.js (for Tailwind CSS)

## Installation

1. **Clone the repository**

```bash
git clone <repository-url>
cd jane-todo-rails
```

2. **Install dependencies**

```bash
bundle install
```

3. **Setup database**

```bash
bin/rails db:create db:migrate
```

4. **Start the server**

```bash
bin/dev
```

The application will be available at `http://localhost:3000`

## API Endpoints

### Todos

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/todos` | List all todos |
| GET | `/todos/new` | New todo form |
| POST | `/todos` | Create new todo |
| GET | `/todos/:id` | Show todo details |
| GET | `/todos/:id/edit` | Edit todo form |
| PATCH | `/todos/:id` | Update todo |
| DELETE | `/todos/:id` | Delete todo |
| PATCH | `/todos/:id/toggle` | Toggle completion status |

### Categories

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/categories` | List all categories |
| GET | `/categories/new` | New category form |
| POST | `/categories` | Create new category |
| GET | `/categories/:id/edit` | Edit category form |
| PATCH | `/categories/:id` | Update category |
| DELETE | `/categories/:id` | Delete category |

### Query Parameters (for `/todos`)

| Parameter | Values | Description |
|-----------|--------|-------------|
| `filter` | `pending`, `completed`, `overdue`, `due_today`, `upcoming` | Filter by status |
| `category_id` | Category ID | Filter by category |
| `sort` | `priority`, `due_date` | Sort order (default: recent) |

## Testing

Run all tests:

```bash
bin/rails test
```

Run system tests:

```bash
bin/rails test:system
```

Run tests with coverage:

```bash
COVERAGE=true bin/rails test
```

## Project Structure

```
app/
├── controllers/
│   ├── todos_controller.rb      # Todo CRUD + toggle
│   └── categories_controller.rb # Category CRUD
├── models/
│   ├── todo.rb                  # Todo model with scopes & validations
│   └── category.rb              # Category model with color validation
├── views/
│   ├── todos/                   # Todo views + Turbo Stream
│   ├── categories/              # Category views
│   └── layouts/                 # Application layout
└── javascript/
    └── controllers/             # Stimulus controllers
        ├── filter_controller.js # Real-time search
        ├── flash_controller.js  # Flash message handling
        └── todo_controller.js   # Todo interactions
```

## Development

### Running with Docker

```bash
docker build -t jane-todo-rails .
docker run -p 3000:3000 jane-todo-rails
```

### Code Quality

```bash
bin/rubocop          # Ruby linting
bin/brakeman         # Security analysis
bin/bundler-audit    # Dependency audit
```

### CI

```bash
bin/ci               # Run full CI suite
```

## License

This project is open source and available under the [MIT License](LICENSE).
