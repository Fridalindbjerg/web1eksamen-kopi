import { useEffect, useState } from "react";
import { useParams, NavLink } from "react-router";

export default function MovieDetail() {
  const { id } = useParams();
  const [movie, setMovie] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => {
    async function fetchMovie() {
      try {
        const response = await fetch(`http://localhost:3000/movies/${id}`);
        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setMovie(data);
      } catch (error) {
        setError("Could not fetch movie.");
        console.error("Error occurred while fetching movie:", error.message);
      }
    }

    fetchMovie();
  }, [id]);

  if (error) return <p>{error}</p>;
  if (!movie) return <p>Loading...</p>;

  const year = movie.release_date?.slice(0, 4);
  const director = movie.persons.find((p) => p.role?.toLowerCase() === "director");
  const cast = movie.persons.filter((p) => p.role?.toLowerCase() !== "director");

  return (
    <main>
      <section>
        <h1 className="text-3xl font-bold">{movie.title}</h1>
        <img src={movie.image} alt={movie.title} width="300" />
        <button>Edit</button>

        <p>
          {year} · {movie.runtime} min · {movie.genre}
        </p>

        {director && (
          <p>
            Film director:{" "}
            <NavLink to={`/persons/${director.person_id}`} className="hover:underline font-bold">
              {director.name}
            </NavLink>
          </p>
        )}

        {movie.description && <p>Description: {movie.description}</p>}
      </section>

      <section>
        <h2>Top cast</h2>
        <button>Edit</button>

        <ul>
          {cast.map((person) => (
            <li key={`${person.person_id}-${person.role_id}`}>
              <NavLink to={`/persons/${person.person_id}`} className="hover:underline font-bold">
                {person.name}
              </NavLink>{" "}
              ({person.role})
            </li>
          ))}
        </ul>
      </section>
    </main>
  );
}
