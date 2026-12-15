import { useState } from "react";

export default function RemoveCast({ movie, onRemoved }) {
  const [selectedKey, setSelectedKey] = useState(""); // valgt i dropdown, fx "12-34" (person_id-role_id)
  const [deleteError, setDeleteError] = useState(""); 

  async function handleDelete(person) {
    // warning besked ved remove person, så man ikke sletter ved et uheld
    if (!confirm(`Are you sure you want to remove ${person.name} (${person.role}) from ${movie.title}?`)) return;

    setDeleteError(""); // nulstil fejlbesked, så den ik bliver vist hvis man nu prøver igen
    try {
      const response = await fetch(
        `http://localhost:3000/movies/${movie.id}/persons/${person.person_id}/roles/${person.role_id}`,
        { method: "DELETE" },
      );
      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message);
      }
      onRemoved(); // samme som onAdded i addCast.jsx
    } catch (error) {
      setDeleteError(`Could not remove ${person.name}.`);
      console.error("Error occurred while deleting cast member:", error.message);
    }
  }

  // Finder den klikkede person ud fra dropdown og sender den videre til handleDelete
  function handleRemove() {
    const person = movie.persons.find((p) => `${p.person_id}-${p.role_id}` === selectedKey);
    if (!person) return;
    handleDelete(person);
    setSelectedKey("");
  }

  return (
    <div className="flex flex-col gap-4">
      {deleteError && <p className="font-mono text-xs text-red-600">{deleteError}</p>}
      <div className="flex flex-col sm:flex-row sm:items-end gap-4">
        <label className="flex-1 min-w-0 flex flex-col gap-1 font-mono text-xs uppercase tracking-wide">
          Person
          <select
            value={selectedKey}
            onChange={(e) => setSelectedKey(e.target.value)}
            className="bg-transparent border-b border-ink/30 py-2 font-sans text-sm normal-case tracking-normal focus:outline-none focus:border-ink"
          >
            <option value="">Choose person</option>
            {movie.persons.map((person) => (
              <option key={`${person.person_id}-${person.role_id}`} value={`${person.person_id}-${person.role_id}`}>
                {person.name} ({person.role})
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
