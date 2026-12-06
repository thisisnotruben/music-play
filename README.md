# README

## Links

- [Frontend](https://music-play-frontend-demo.rarlog.me)
- [Database](https://music-play-backend-demo.rarlog.me/h2-console)
    - ```jdbc:h2:file:/var/backend_data```
    - `admin`
    - `!3&$0H17!Q#kf&vYMG4%`
- [Storage](https://music-play-storage-demo.rarlog.me)
    - `uhXZ+bmWgBNZFLdH1VFywlsgmbNpeb6ujCC/DAHdgaY=`
- [Search](https://music-play-search-demo.rarlog.me)

### Open API
- [Ui](https://music-play-backend-demo.rarlog.me/swagger-ui/index.html)
- [Json](https://music-play-backend-demo.rarlog.me/v3/api-docs)

## Volumes
To delete docker volumes:
```bash
docker volume rm music-play_search-data
docker volume rm music-play_storage-data
docker volume rm music-play_backend-data
```

## App user
```sql
INSERT INTO APP_USER (id, email, first_name, last_name, user_id) values (0, 'user@mail.com', 'John', 'Doe', 'c4772c5d-f103-4ed8-9ee0-ca5074dfd2cc');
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