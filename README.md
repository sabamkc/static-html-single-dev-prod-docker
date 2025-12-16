# static html single dev prod docker

# dev mode (live reload)
`docker-compose --profile dev up --build`

- Opens at http://localhost:3000
- Live reload when you edit files in src/
- Volume mounts ensure instant updates

# prod mode (nginx)
`docker-compose --profile prod up --build`

- Opens at http://localhost (port 80)
- Serves static files via Nginx
- No live reload, optimized production server