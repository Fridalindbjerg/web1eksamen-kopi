import { useEffect, useState } from "react";
import { NavLink } from "react-router";
import ReactHookForm from "../../components/reactHookForms.jsx";

export default function MoviesList() {
  const [movies, setMovies] = useState([]);
  const [error, setError] = useState("");

  function handleMovieAdded(newMovie) {
    setMovies([newMovie, ...movies]);
  }

  useEffect(() => {
    async function fetchMovies() {
      try {
        const response = await fetch("http://localhost:3000/movies");
        if (!response.ok) {
          const errorData = await response.json();
          throw new Error(errorData.message);
        }
        const data = await response.json();
        setMovies(data);
      } catch (error) {
        setError("Could not fetch movies.");
        console.error("Error occurred while fetching movies:", error.message);
      }
    }

    fetchMovies();
  }, []);

  if (error) return <p>{error}</p>;

  return (
    <>
      <div className="border border-red-500 rounded-lg p-4 mb-8">
        <ReactHookForm onSaved={handleMovieAdded} />
      </div>
      <h1 className="text-3xl font-bold mb-4">All movies</h1>
      <ul>
        {movies.map((movie) => (
          <li key={movie.id}>
            <NavLink to={`/movies/${movie.id}`}>
              <img src={movie.image} alt={movie.title} width="150" />
              <p>{movie.title}</p>
            </NavLink>
          </li>
        ))}
      </ul>
    </>
  );
}
