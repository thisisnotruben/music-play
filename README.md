# README

## Run locally

Once downloaded rename `.env.example` -> `.env`

Go to this [**link**](http://localhost:8082) after running the command below, a **caveat** is to [delete local storage](#volumes) before running this command if ran prior.
```bash
docker compose -f compose-local.yaml up -d
```
To remove
```bash
docker compose -f compose-local.yaml down
```

## Caveats
- Bucket max size is 50MB.
- Only pulled from 50 artists & not all artists have albums not tracks?
    - After pulling set `JAMENDO_SEEDED` to `false` in the `.env`.

## Links

- [Frontend](https://music-play-frontend-demo.rarlog.me)
    - [Local link](http://localhost:8082)
- [Database](https://music-play-backend-demo.rarlog.me/h2-console)
    - [Local link](http://localhost:8083/h2-console)
    - ```jdbc:h2:file:/var/backend_data```
    - `admin`
    - `!3&$0H17!Q#kf&vYMG4%`
- [Storage](https://music-play-storage-demo.rarlog.me)
    - [Local link](http://localhost:3903)
    - `uhXZ+bmWgBNZFLdH1VFywlsgmbNpeb6ujCC/DAHdgaY=`
- [Search](https://music-play-search-demo.rarlog.me)
    - [Local link](http://localhost:8983)
- [Auth local link](http://localhost:8081)

### Open API
- [Ui](https://music-play-backend-demo.rarlog.me/swagger-ui/index.html)
    - [Local link](http://localhost:8083/swagger-ui/index.html)
- [Json](https://music-play-backend-demo.rarlog.me/v3/api-docs)
    - [Local link](http://localhost:8083/v3/api-docs)

## Volumes
To delete docker volumes:
```bash
docker volume rm music-play_search-data
docker volume rm music-play_storage-data
docker volume rm music-play_backend-data
```

## Database
User from keycloak.
```sql
INSERT INTO APP_USER (id, email, first_name, last_name, user_id) values (0, 'user@mail.com', 'John', 'Doe', 'c4772c5d-f103-4ed8-9ee0-ca5074dfd2cc');
```

Creating an H2 database dump.
```sql
SCRIPT TO '/tmp/dump.sql';
```

## Keycloak
Get an access token
```bash
curl -X POST "https://auth.rarlog.me/realms/demo/protocol/openid-connect/token" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "grant_type=password" \
  -d "client_id=music-play-frontend" \
  -d "username=user" \
  -d "password=user123" | jq '.access_token'
```

## Build & push
```bash
docker login https://git.rarlog.me
docker build -t git.rarlog.me/root/music-play_backend .
docker push git.rarlog.me/root/music-play_backend
```