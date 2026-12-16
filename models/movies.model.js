export default class Movie {
  id;
  title;
  genre_id;
  genre;
  runtime;
  release_date;
  image;
  description;
  persons = [];

  constructor(rows) {
    this.id = rows[0].id;
    this.title = rows[0].title;
    this.genre_id = rows[0].genre_id;
    this.genre = rows[0].genre;
    this.runtime = rows[0].runtime;
    this.release_date = rows[0].release_date;
    this.image = rows[0].image;
    this.description = rows[0].description;
    this.persons = rows
      .filter((row) => row.person_id !== null)

      .map((row) => ({
        person_id: row.person_id,
        name: row.name,
        role_id: row.role_id,
        role: row.role,
        image: row.person_image,
      }));
  }
}
