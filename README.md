# Student App

A beginner-friendly Flask web application, containerized with Docker and ready for deployment on AWS EC2.

This project demonstrates the full journey of building a simple Python web app, packaging it into a Docker image, running it as a container, and preparing it for cloud deployment — a hands-on exercise in combining web development with DevOps fundamentals.

## Features

- Multi-page Flask application with the following routes:
  - `/` — Home page
  - `/about` — About page
  - `/students` — Students page
  - `/contact` — Contact page
- Server-rendered HTML using Jinja2 templates
- Custom CSS styling
- Fully containerized with Docker for consistent, portable deployment

## Tech Stack

- **Backend:** Python, Flask
- **Templating:** Jinja2 (Flask's built-in template engine)
- **Frontend:** HTML, CSS
- **Containerization:** Docker
- **Deployment target:** AWS EC2

## Project Structure

```
student-app/
├── app.py                  # Main Flask application and routes
├── requirements.txt        # Python dependencies
├── Dockerfile              # Docker build instructions
├── static/
│   └── css/
│       └── style.css       # Stylesheet
└── templates/
    ├── index.html           # Home page
    ├── about.html           # About page
    ├── students.html        # Students page
    └── contact.html         # Contact page
```

## Getting Started

### Prerequisites
- Python 3.9+ installed locally (for running without Docker)
- Docker installed (for running as a container)

### Option 1: Run Locally with Python

```bash
# Clone the repository
git clone https://github.com/MadhuGorja/student-app.git
cd student-app

# Install dependencies
pip install -r requirements.txt

# Run the app
python app.py
```

The app will be available at `http://localhost:5000`.

### Option 2: Run with Docker

```bash
# Build the Docker image
docker build -t student-app .

# Run the container
docker run -d -p 5000:5000 student-app
```

The app will be available at `http://localhost:5000`.

### Deploying on AWS EC2

1. Launch an EC2 instance (Ubuntu recommended) and connect via SSH.
2. Install Docker on the instance.
3. Clone this repository onto the instance.
4. Build and run the container as shown above, mapping the container's port to the desired host port (e.g., `-p 80:5000`).
5. Ensure the EC2 instance's Security Group allows inbound traffic on the port you're using.
6. Access the app using the instance's public IP.

## Dockerfile Overview

The Dockerfile uses a lightweight `python:3.12-slim` base image, installs dependencies from `requirements.txt`, copies the project files into the container, exposes port `5000`, and runs the Flask app on container startup.

## Dependencies

- Flask 3.1.3
- Jinja2 3.1.6
- Werkzeug 3.1.8
- click, blinker, itsdangerous, MarkupSafe (Flask's underlying dependencies)

## What This Project Demonstrates

- Building a simple, multi-route Flask web application
- Structuring templates and static files the Flask way
- Writing a clean, minimal Dockerfile
- Packaging a Python web app into a portable Docker image
- Preparing an application for real-world cloud deployment on AWS EC2

## Author

**Madhu Gorja**
Learning DevOps and Cloud Computing — one hands-on project at a time.

## License

This project is open for learning purposes. Feel free to fork and build on it.
