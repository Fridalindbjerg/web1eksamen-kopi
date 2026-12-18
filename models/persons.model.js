export default class Person {
  id;
  name;
  birth_date;
  death_date;
  description;
  gender;
  nationality;
  image;
  movies = [];

  constructor(rows) {
    console.log("model kører");
    this.id = rows[0].id;
    this.name = rows[0].name;
    this.age = rows[0].age;
    this.birth_date = rows[0].birth_date;
    this.death_date = rows[0].death_date;
    this.description = rows[0].description;
    this.gender = rows[0].gender;
    this.nationality = rows[0].nationality;
    this.image = rows[0].image;
    this.movies = rows
      .filter((row) => row.movie_id !== null)

      .map((row) => ({
        movie_id: row.movie_id,
        title: row.title,
        role_id: row.role_id,
        role: row.role,
      }));
  }
}
