import { useEffect, useState } from "react";
import { useParams, NavLink } from "react-router";
import ReactHookForms from "../../components/reactHookForms";

export default function MovieDetail() {
  const { id } = useParams();
  const [movie, setMovie] = useState(null);
  const [error, setError] = useState("");
  const [isEditing, setIsEditing] = useState(false);

  function handleSaved(savedMovie) {
    setMovie({ ...movie, ...savedMovie });
    setIsEditing(false);
  }

  useEffect(() => {
    async function fetchMovie() {
      try {
        const response = await fetch(`http://localhost:3000/movies/${id}`);
        const data = await response.json();
        if (!response.ok) {
          throw new Error(data.message);
        }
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
  const director = movie.persons.find(
    (p) => p.role?.toLowerCase() === "director",
  );
  const cast = movie.persons.filter(
    (p) => p.role?.toLowerCase() !== "director",
  );

  return (
    <main>
      {isEditing && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center">
          <div className="bg-white p-6 rounded-lg">
            <ReactHookForms movie={movie} onSaved={handleSaved} />
            <button
              className="flex justify-end"
              onClick={() => setIsEditing(false)}
            >
              Cancel
            </button>
          </div>
        </div>
      )}
      <section>
        <h1 className="text-3xl font-bold">{movie.title}</h1>
        <img src={movie.image} alt={movie.title} width="300" />
        <button
          onClick={() => setIsEditing(true)}
          className="border border-green-500"
        >
          {isEditing ? "Cancel" : "Edit"}
        </button>
        <p>
          {year} · {movie.runtime} min · {movie.genre}
        </p>

        {director && (
          <p>
            Film director:
            <NavLink
              to={`/persons/${director.person_id}`}
              className="hover:underline font-bold"
            >
              {director.name}
            </NavLink>
          </p>
        )}

        {movie.description && <p>Description: {movie.description}</p>}
      </section>

      <section>
        <h2>Top cast</h2>
        <button className="border border-red-500 ">Edit</button>

        <ul>
          {cast.map((person) => (
            <li key={`${person.person_id}-${person.role_id}`}>
              <div>
                <NavLink
                  to={`/persons/${person.person_id}`}
                  className="hover:underline font-bold"
                >
                  {person.name}
                </NavLink>
              </div>
              ({person.role})
            </li>
          ))}
        </ul>
      </section>
    </main>
  );
}
