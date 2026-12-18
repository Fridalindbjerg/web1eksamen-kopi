import { useEffect, useState } from "react";
import { useParams, useNavigate, NavLink } from "react-router";
import FormMovie from "../../components/formMovie";
import AddCast from "../../components/addCast";
import RemoveCast from "../../components/removeCast";

export default function MovieDetail() {
  const { id } = useParams();
  const navigate = useNavigate();
  const [movie, setMovie] = useState(null);
  const [error, setError] = useState(""); // fejl ved hentning: hele siden kan ikke vises
  const [isEditing, setIsEditing] = useState(false);
  const [deleteError, setDeleteError] = useState("");
  const [isDeleting, setIsDeleting] = useState(false);

  function handleSaved(savedMovie) {
    setMovie({ ...movie, ...savedMovie });
    setIsEditing(false);
  }

  // Ligger uden for useEffect, så useEffect, AddCast og RemoveCast osv. alle kan bruge den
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

  async function handleDeleteMovie() {
    if (!window.confirm(`Are you sure you want to delete ${movie.title}? This cannot be undone.`)) return;

    setDeleteError("");
    setIsDeleting(true);

    try {
      const response = await fetch(`http://localhost:3000/movies/${id}`, {
        method: "DELETE",
      });

      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message);
      }

      navigate("/movies");
    } catch (error) {
      setDeleteError("Could not delete movie. Please try again.");
      console.error("Error occurred while deleting movie:", error.message);
    } finally {
      setIsDeleting(false);
    }
  }

  useEffect(() => {
    fetchMovie();
  }, [id]);

  if (error) return <p>{error}</p>;
  if (!movie) return <p>Loading...</p>;

  const year = movie.release_date?.slice(0, 4);
  const director = movie.persons.find((p) => p.role?.toLowerCase() === "director");
  const actors = movie.persons.filter((p) => p.role?.toLowerCase() === "actor");
  const crew = movie.persons.filter((p) => p.role?.toLowerCase() !== "actor");

  // OBS ÆNDR DETTE
  const editButton = "shrink-0 font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white";
  const editLink = "shrink-0 font-mono text-xs uppercase tracking-wide hover:underline";

  return (
    <>
      {/* ------------EDIT MOVIE WINDOW ------------------ */}
      {isEditing && (
        <div className="fixed inset-0 z-50 bg-ink/60 flex items-center justify-center p-4 md:p-8">
          <div className="bg-white w-full max-w-2xl max-h-full overflow-y-auto border border-ink">
            {/* Top: titel og luk */}
            <div className="sticky top-0 bg-white flex items-baseline justify-between gap-6 border-b border-ink px-6 py-4 font-mono text-xs uppercase tracking-wide">
              <p>Edit: {movie.title}</p>
              <button onClick={() => setIsEditing(false)} className="uppercase hover:underline">
                Close ×
              </button>
              <button onClick={() => setIsEditing(false)} className="uppercase hover:underline">
                Close ×
              </button>
            </div>

            {/* 01 Details / formMovie */}
            <section className="px-6 py-8 border-b border-ink/30">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">01 / Details</h2>
              <FormMovie movie={movie} onSaved={handleSaved} />
            </section>

            {/* 02 Add / addCast */}
            <section className="px-6 py-8 border-b border-ink/30">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">02 / Add cast &amp; crew</h2>
              <AddCast movieId={movie.id} onAdded={fetchMovie} />
            </section>

            {/* 03 Remove: vælg i dropdown og tryk Remove / removeCast */}
            <section className="px-6 py-8">
              <h2 className="font-mono text-xs uppercase tracking-wide mb-6">03 / Remove cast &amp; crew</h2>
              <RemoveCast movie={movie} onRemoved={fetchMovie} />
            </section>
          </div>
        </div>
      )}

      {/* ------------EDIT MOVIE WINDOW SLUT ------------------ */}

      {/* ------------ FILM OVERVIEW------------------ */}

      <div className="flex flex-col gap-16 md:gap-24">
        {/* Sektion 1: film til venstre, top cast til højre */}
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-x-12 gap-y-16">
          {/* Film: plakat og info. Fylder 2 af 3 kolonner */}
          <section className="lg:col-span-2 flex flex-col sm:flex-row gap-8">
            <div className="w-40 md:w-64 shrink-0 self-start aspect-2/3 bg-mist overflow-hidden">
              <img src={movie.image || "/default-movie.jpg"} alt={movie.title} className="w-full h-full object-cover" />
            </div>

            <div className="flex-1 min-w-0 flex flex-col gap-6">
              <div className="flex items-start justify-between gap-6">
                <h1 className="mb-0">{movie.title}</h1>
                <div className="flex shrink-0 flex-col items-end gap-2">
                  <button onClick={() => setIsEditing(true)} className={editButton}>
                    Edit
                  </button>
                  <button
                    onClick={handleDeleteMovie}
                    disabled={isDeleting}
                    className="font-mono text-xs uppercase tracking-wide border border-red-700 px-4 py-2 text-red-700 hover:bg-red-700 hover:text-white disabled:opacity-50"
                  >
                    {isDeleting ? "Deleting…" : "Delete movie"}
                  </button>
                  {deleteError && <p className="max-w-40 text-right font-mono text-xs text-red-700">{deleteError}</p>}
                </div>
              </div>

              <p className="font-mono text-xs uppercase tracking-wide">
                {year} · {movie.runtime} min · {movie.genre}
              </p>

              {director && (
                <p className="font-mono text-xs uppercase tracking-wide">
                  Film director:{" "}
                  <NavLink to={`/persons/${director.person_id}`} className="hover:underline">
                    {director.name}
                  </NavLink>
                </p>
              )}

              {movie.description && <p className="text-base leading-relaxed max-w-prose">{movie.description}</p>}
            </div>
          </section>

          {/* ------------ FILM OVERVIEW SLUT------------------ */}

          {/* Top cast: kun skuespillere, med billede. Maks 6 pers */}
          <section className="flex flex-col gap-6">
            <div className="flex items-baseline justify-between gap-6 border-b border-ink pb-4">
              <h2 className="text-3xl mb-0">Top cast</h2>
              <button onClick={() => setIsEditing(true)} className={editLink}>
                Edit
              </button>
            </div>
            <ul className="flex flex-col">
              {actors.slice(0, 6).map((person) => (
                <li key={`${person.person_id}-${person.role_id}`} className=" py-3">
                  <NavLink to={`/persons/${person.person_id}`} className="group flex items-center gap-4">
                    <img src={person.image || "/default-person.jpg"} alt={person.name} className="w-12 h-12 rounded-full object-cover" />
                    <span className="text-base group-hover:underline">{person.name}</span>
                  </NavLink>
                </li>
              ))}
            </ul>
          </section>
        </div>

        {/* Sektion 2: Cast & Crew delt i to lister. Kun til visning. Sletning ligger i Edit-modalen */}
        <section className="flex flex-col gap-6">
          <div className="flex items-baseline justify-between gap-6 border-b border-ink pb-4">
            <h2 className="text-3xl mb-0">Cast &amp; Crew</h2>
            <button onClick={() => setIsEditing(true)} className={editLink}>
              Edit
            </button>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-3 gap-x-12 gap-y-10">
            {/* Cast: kun skuespillere, med rundt billede som i Top cast */}
            <div className="flex flex-col gap-2">
              <h3 className="font-mono text-xs uppercase tracking-wide">Cast</h3>
              <ul className="flex flex-col">
                {actors.map((person) => (
                  <li key={`${person.person_id}-${person.role_id}`} className="py-2">
                    <NavLink to={`/persons/${person.person_id}`} className="group flex items-center gap-4">
                      <img src={person.image || "/default-person.jpg"} alt={person.name} className="w-10 h-10 rounded-full object-cover" />
                      <span className="text-base group-hover:underline">{person.name}</span>
                    </NavLink>
                  </li>
                ))}
              </ul>
            </div>

            {/* Crew: alle andre roller, med rollen foran navnet */}
            <div className="md:col-span-2 flex flex-col gap-2">
              <h3 className="font-mono text-xs uppercase tracking-wide">Crew</h3>
              <ul className="sm:columns-2 gap-x-12 space-y-2">
                {crew.map((person) => (
                  <li key={`${person.person_id}-${person.role_id}`}>
                    <span className="text-xs uppercase text-ink/60">{person.role}:</span>{" "}
                    <NavLink to={`/persons/${person.person_id}`} className="hover:underline">
                      {person.name}
                    </NavLink>
                  </li>
                ))}
              </ul>
            </div>
          </div>
        </section>
      </div>
    </>
  );
}
