# Sample Blog with FastAPI and SQLite

This is a simple blog application built with FastAPI and SQLite. It demonstrates how to create a web application with a backend API and a frontend UI.

## Features

- Create, read, update, and delete blog posts
- SQLite database for data persistence
- Responsive UI with Bootstrap
- Jinja2 templates for server-side rendering
- Modal confirmation for delete operations
- Automatic database creation on first run

## Installation

1. Clone or download this repository
2. Create a virtual environment and install the required dependencies:
   ```bash
   uv venv
   source .venv/bin/activate
   uv pip install -r requirements.txt
   ```

## Running the Application

### Option 1: Using the startup script
```bash
./start.sh
```

### Option 2: Manual start
```bash
source .venv/bin/activate
uvicorn main:app --reload
```

## Accessing the Application

Once the application is running, open your browser and navigate to:
- http://localhost:20000 - Main page
- http://localhost:20000/docs - API documentation

## Project Structure

- `main.py` - Main FastAPI application with routes and database setup
- `templates/` - HTML templates using Jinja2
  - `base.html` - Base template with navigation and footer
  - `index.html` - Home page showing all blog posts
  - `create.html` - Form for creating new blog posts
  - `post.html` - Page for viewing individual blog posts
  - `edit.html` - Form for editing existing blog posts
- `static/` - Static files (CSS, JavaScript)
  - `style.css` - Custom CSS styling
  - `script.js` - JavaScript enhancements
- `requirements.txt` - Python dependencies
- `start.sh` - Startup script
- `blog.db` - SQLite database (created automatically on first run)

## Recent Changes

- Fixed deprecated `declarative_base()` import
- Improved error handling for database operations
- Enhanced UI with modal confirmation for delete operations
- Added custom CSS styling for a better user experience
- Improved README with detailed instructions