import { useEffect, useState } from "react";
import ListCard from "../../components/listCard.jsx";
import Card from "../../components/card.jsx";
import FormMovie from "../../components/formMovie";
import { useNavigate } from "react-router";

// øverst i komponenten, sammen med dine useState'er

// et sted i din kode:

export default function MoviesList() {
  const navigate = useNavigate();
  const [movies, setMovies] = useState([]);
  const [error, setError] = useState("");
  const [view, setView] = useState("list"); // "list" eller "grid"
  const [isEditing, setIsEditing] = useState(false); // "list" eller "grid"
  const [search, setSearch] = useState("");

  function handleMovieAdded(newMovie) {
    // setMovies([newMovie, ...movies]);
    //udkommenteret, fordi man alligevel ikke ser det, fordi vi navigere nedenunder
    navigate(`/movies/${newMovie.id}`);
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

  // Filtrerer listen ud fra søgefeltet. Søger i titlen, uanset store/små bogstaver
  const filteredMovies = movies.filter((movie) =>
    movie.title.toLowerCase().includes(search.toLowerCase()),
  );

  return (
    // Overskrift, værktøjer og liste samlet i en div, så de hænger sammen
    <div className="flex flex-col gap-12">
      {/* Overskrift + værktøjslinje i 2 kolonner */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-x-12 gap-y-6 items-end">
        <h1 className="mb-0">All movies</h1>

        <div className="flex flex-wrap items-baseline justify-between gap-6 font-mono text-xs uppercase">
          <div className="flex w-full sm:w-auto items-baseline gap-8">
            <input
              type="search"
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder="Search movies"
              className="flex-1 sm:flex-none sm:w-48 min-w-0 border-b border-ink/30 bg-transparent pb-1 uppercase placeholder:text-ink/40 focus:border-ink focus:outline-none"
            />
            <button className="uppercase hover:underline underline-offset-4">
              Filter +
            </button>
          </div>

          <div className="flex gap-2">
            <span className="text-ink/40">View:</span>
            <button
              onClick={() => setView("list")}
              className={
                view === "list"
                  ? "uppercase underline underline-offset-4"
                  : "uppercase text-ink/40 hover:text-ink"
              }
            >
              List
            </button>
            <span className="text-ink/40">/</span>
            <button
              onClick={() => setView("grid")}
              className={
                view === "grid"
                  ? "uppercase underline underline-offset-4"
                  : "uppercase text-ink/40 hover:text-ink"
              }
            >
              Grid
            </button>
          </div>

          <button
            onClick={() => setIsEditing(true)}
            className="uppercase hover:underline underline-offset-4"
          >
            + Add movie
          </button>
        </div>
      </div>

      {isEditing && (
        <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
          <div className="bg-white w-full max-w-2xl max-h-full overflow-y-auto border border-ink">
            {/* Top: titel og luk */}
            <div className="sticky top-0 bg-white flex items-baseline justify-between gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
              <p>Add a movie</p>
              <button
                onClick={() => setIsEditing(false)}
                className="uppercase hover:underline"
              >
                Close ×
              </button>
            </div>

            {/* 01 Details / formMovie */}
            <section className="px-6 py-8 border-b border-ink/30">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">
                01 / Details
              </h2>
              <FormMovie onSaved={handleMovieAdded} />
            </section>
          </div>
        </div>
      )}

      {/* her bruger vi conditonal rendering med komponenterne Card og ListCard, så brugeren selv kan vælge visning. Afhængigt af hvad der er kilkket i "view" i værktøjslisten */}
      {view === "list" ? (
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-x-12">
          {filteredMovies.map((movie) => (
            <ListCard
              key={movie.id}
              to={`/movies/${movie.id}`}
              image={movie.image}
              fallback="/default-movie.jpg"
              title={movie.title}
              details={[
                new Date(movie.release_date).getFullYear(),
                movie.director,
                movie.genre,
              ]}
              description={movie.description}
            />
          ))}
        </div>
      ) : (
        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-x-6 gap-y-10">
          {filteredMovies.map((movie) => (
            <Card
              key={movie.id}
              to={`/movies/${movie.id}`}
              image={movie.image}
              fallback="/default-movie.jpg"
              title={movie.title}
              subtitle={new Date(movie.release_date).getFullYear()}
              tag={movie.genre}
            />
          ))}
        </div>
      )}
    </div>
  );
}
