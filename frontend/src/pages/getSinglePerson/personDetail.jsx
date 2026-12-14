import { useEffect, useState } from "react";
import { useParams, NavLink } from "react-router";

export default function PersonDetail() {
  const { id } = useParams();
  const [person, setPerson] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => {
    async function fetchPerson() {
      try {
        const response = await fetch(`http://localhost:3000/persons/${id}`);
        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setPerson(data);
      } catch (error) {
        setError("Could not fetch person.");
        console.error("Error occurred while fetching person:", error.message);
      }
    }

    fetchPerson();
  }, [id]);

  if (error) return <p>{error}</p>;
  if (!person) return <p>Loading...</p>;

  return (
    <main>
      <h1 className="text-3xl font-bold">{person.name}</h1>
      <img src={person.image} alt={person.name} width="300" />
      <p>
        {person.birth_date} · {person.nationality} · {person.gender}
      </p>
      {person.death_date && <p>Died: {person.death_date}</p>}
      <p>{person.description}</p>

      <h2>Movies</h2>
      <ul>
        {person.movies.map((movie) => (
          <li key={`${movie.movie_id}-${movie.role_id}`}>
            <NavLink className="hover:underline font-bold" to={`/movies/${movie.movie_id}`}>
              {movie.title}
            </NavLink>{" "}
            ({movie.role})
          </li>
        ))}
      </ul>
    </main>
  );
}
