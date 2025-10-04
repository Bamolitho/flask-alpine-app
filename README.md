# Flask Alpine App

Une application Flask ultra-légère basée sur **Alpine Linux**.

## 🐳 Construction et exécution

### Construire l’image
```bash
docker build -t flask-alpine-app:1.0 .

Lancer le conteneur
docker run -d -p 8084:8084 flask-alpine-app:1.0

Tester dans le navigateur

Ouvre http://localhost:8084

Publication sur Docker Hub
docker tag flask-alpine-app:1.0 tonusername/flask-alpine-app:1.0
docker push tonusername/flask-alpine-app:1.0
