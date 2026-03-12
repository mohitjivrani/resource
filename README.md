# Employee Resource Allocation Dashboard

## Overview
A dashboard for managing employee resource allocation, built with Flask (backend) and React/Vite (frontend).

## Features
- Employee list and filtering
- File upload
- Excel export
- Bench status management

## Setup
1. Build and run with Docker:
   ```bash
   docker build -t employee-dashboard .
   docker run -p 5000:5000 employee-dashboard
   ```
2. Or use docker-compose (if needed):
   ```bash
   docker-compose up --build
   ```

## Project Structure
- backend/: Flask app and SQL
- frontend/: React/Vite app

## Notes
- Resume feature removed
- Excel files and uploads are ignored by git

## Contributing
Pull requests welcome!
