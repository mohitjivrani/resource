# Unified Dockerfile for Backend and Frontend
FROM python:3.10-slim AS backend-build
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/ ./

FROM node:18-alpine AS frontend-build
WORKDIR /frontend
COPY frontend/package.json frontend/package-lock.json ./
RUN npm install
COPY frontend/ ./
RUN npm run build

FROM python:3.10-slim AS final
WORKDIR /app
COPY --from=backend-build /app .
COPY --from=frontend-build /frontend/dist ./frontend_dist
EXPOSE 5000
ENV FLASK_ENV=production
CMD ["python", "app.py"]
