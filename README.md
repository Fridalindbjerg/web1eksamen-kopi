# Movies Database API

## Endpoints – For movies, persons, genres, cast_crew, roles

### movies

- **GET** /movies
- **GET** /movies/:id
- **POST** /movies
- **PUT** /movies/:id
- **DELETE** /movies/:id

### persons

- **GET** /persons
- **GET** /persons/:id
- **POST** /persons
- **PUT** /persons/:id

### genres

- **GET** /genres
- **GET** /genres/:id
- **POST** /genres
- **PUT** /genres/:id

### roles

- **GET** /roles
- **GET** /roles/:id
- **POST** /roles
- **PUT** /roles/:id

### cast_crew

...

## How the endpoints are used

- Start server with `npm start` (runs on http://localhost:3000).
- Switch `:id` in URL with an actual id, from the database.
- In POST add body in JSON with at least `id`, `title`, `genre_id`
- `runtime` and `release_date` are prefered, but not obligated.
