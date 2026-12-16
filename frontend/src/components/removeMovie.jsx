import { useState } from "react";

export default function RemoveMovie({ person, onRemoved }) {
  const [selectedKey, setSelectedKey] = useState(""); // valgt i dropdown
  const [deleteError, setDeleteError] = useState(""); // fejl ved sletning: vises over dropdown'en

  async function handleDelete(movie) {
    // warning ved remove movie, så man ikke sletter ved et uheld
    if (!confirm(`Are you sure you want to remove ${person.name} (${movie.role}) from ${movie.title}?`)) return;

    // nulstil fejlbesked, så den ikke hænger ved, hvis man prøver igen
    setDeleteError(""); 
   
    try {
      // Samme endpoint som RemoveCast: vi sletter én række i cast_crew, bare set fra personens side
      const response = await fetch(
        `http://localhost:3000/movies/${movie.movie_id}/persons/${person.id}/roles/${movie.role_id}`,
        { method: "DELETE" },
      );
      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message);
      }
      onRemoved(); // fetchPerson fra PersonDetail, henter personen igen
    } catch (error) {
      setDeleteError(`Could not remove ${movie.title}.`);
      console.error("Error occurred while removing movie from person:", error.message);
    }
  }

  // Finder den valgte film ud fra dropdownens værdi og sender den videre til handleDelete
  function handleRemove() {
    const movie = person.movies.find((m) => `${m.movie_id}-${m.role_id}` === selectedKey);
    if (!movie) return;
    handleDelete(movie);
    setSelectedKey("");
  }

  return (
    <div className="flex flex-col gap-4">
      {deleteError && <p className="font-mono text-xs text-red-600">{deleteError}</p>}
      <div className="flex flex-col sm:flex-row sm:items-end gap-4">
        <label className="flex-1 min-w-0 flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Movie
          <select
            value={selectedKey}
            onChange={(e) => setSelectedKey(e.target.value)}
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          >
            <option value="">Choose movie</option>
            {person.movies.map((movie) => (
              <option key={`${movie.movie_id}-${movie.role_id}`} value={`${movie.movie_id}-${movie.role_id}`}>
                {movie.title} ({movie.role})
              </option>
            ))}
          </select>
        </label>
        <button
          onClick={handleRemove}
          disabled={!selectedKey}
          className="font-mono text-xs uppercase tracking-wide border border-ink px-4 py-2 hover:bg-ink hover:text-white disabled:opacity-30 disabled:pointer-events-none"
        >
          Remove
        </button>
      </div>
    </div>
  );
}
